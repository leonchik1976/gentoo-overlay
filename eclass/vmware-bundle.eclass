# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: vmware-bundle.eclass
# @MAINTAINER:
# Leonid Kopylov <leonchik1976@gmail.com>
# @SUPPORTED_EAPIS: 8
# @BLURB: Read Linux Workstation bundle components without invoking VMIS

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: unsupported EAPI ${EAPI}" ;;
esac

EXPORT_FUNCTIONS pkg_nofetch

# @FUNCTION: vmware-bundle_pkg_nofetch
# @DESCRIPTION:
# Both packages consume the same portal download.
vmware-bundle_pkg_nofetch() {
	einfo "Sign in at https://support.broadcom.com/ and open Free Software Downloads."
	einfo "Select VMware Workstation Pro for Linux, release 26H2."
	einfo "Place ${A} in your configured DISTDIR without running it."
}

# @FUNCTION: vmware-bundle_unpack
# @USAGE: <modules|application>
# @DESCRIPTION:
# Read the bundle directory and per-component XML file tables. Each member
# is independently gzip compressed. Never execute the installer or its hooks.
vmware-bundle_unpack() {
	"${PYTHON}" - "${DISTDIR}/${A}" "$1" "${PV%_p*}" "${PV##*_p}" <<'PY' || die
import gzip
import struct
import sys
from pathlib import Path
from xml.etree import ElementTree as ET

filename, mode, version, build = sys.argv[1:]
with open(filename, "rb") as bundle:
    bundle.seek(-52, 2)
    _, _, length, base = struct.unpack("<QIII", bundle.read(20))
    bundle.seek(-4, 2)
    if struct.unpack("<I", bundle.read(4))[0] != 907380241:
        raise ValueError("Bad VMware bundle magic")
    bundle.seek(base)
    directory = ET.fromstring(bundle.read(length))
    for entry in directory.findall("components/component"):
        name = entry.attrib["name"]
        if mode == "modules" and name != "vmware-vmx":
            continue
        start = base + length + int(entry.attrib["offset"])
        bundle.seek(start)
        # The packed component header is 29 bytes including its version.
        header = bundle.read(29)
        size = struct.unpack_from("<I", header, 13)[0]
        component = ET.fromstring(bundle.read(size))
        payload = bundle.tell()
        if component.findtext("name") != name or component.findtext("buildNumber") != build:
            raise ValueError(f"Unexpected component or build: {name}")
        if name == "vmware-vmx" and component.findtext("version") != version:
            raise ValueError("Unexpected Workstation version")
        for member in component.find("fileset"):
            attrs = member.attrib
            path = Path(attrs["path"])
            if path.is_absolute() or ".." in path.parts:
                raise ValueError(path)
            if path.parts[0] == ".installer":
                continue
            if mode == "modules":
                if str(path) not in ("lib/modules/source/vmmon.tar", "lib/modules/source/vmnet.tar"):
                    continue
                dest = Path(path.name)
            else:
                dest = Path(name) / path
            bundle.seek(payload + int(attrs["offset"]))
            data = gzip.decompress(bundle.read(int(attrs["compressedSize"])))
            if len(data) != int(attrs["uncompressedSize"]):
                raise ValueError(path)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(data)
PY
}
