#!/usr/bin/env python3
"""From the overlay root, generate the supplemental eclass on stdout.

python3 scripts/generate-deepseek-desktop-deps.py 0.4.0_rc2 /path/to/unpacked/tag

For a bump, first generate the matching Harness CLI dependency eclass.
Keep each shared deepseek-harness-npm-deps-PV.eclass in Git while any
Desktop ebuild inherits it, even after the matching CLI ebuild is removed.
Compare apps/desktop, desktop-host, runtime-patch-policy.ts and pnpm-lock.yaml
against the previous tag. Update the exact dependencies in packages[""] of
the supplemental lock in a separate workspace as a private package.json.
Resolve with npm 11 install --package-lock-only --ignore-scripts --no-audit --no-fund
using the public npm registry and a fresh cache. Review the resulting lock
before saving it under scripts/locks. The mime and pi packages below come
directly from the upstream pnpm lock. Review their versions and the CLI
exclusions in the ebuild together. Check the Electron pin, licenses, native
paths and patch, regenerate the Manifest, scan and test both native targets.
This script reads local inputs only. It never runs during an ebuild phase.
"""

import hashlib
import json
from pathlib import Path
import re
import sys

version, directory = sys.argv[1:]
src = Path(directory)
if not re.fullmatch(r"[0-9a-z_.]+", version):
    raise ValueError(version)
release = json.loads((src / "apps/desktop/package.json").read_text())["version"]
if release != version.replace("_rc", "-rc."):
    raise ValueError("Desktop version differs from ebuild")
lock = json.loads((src / "scripts/primary-runtime/lock.json").read_text())
pnpm = (src / "pnpm-lock.yaml").read_text()
npm = json.loads(Path(f"scripts/locks/deepseek-harness-desktop-{version}-package-lock.json").read_text())
assets = {}


def add(url, digest, cpu="common", path="", filename=None):
    if filename is None:
        filename = url.split("/")[-1].replace("%2B", "+")
        if path:
            prefix = hashlib.sha256(url.encode()).hexdigest()[:12]
            filename = f"dsh-desktop-{prefix}-{filename}"
    if filename in assets or cpu not in ("common", "x64", "arm64"):
        raise ValueError(filename)
    if not re.fullmatch(r"https://[a-zA-Z0-9./_@+%-]+", url):
        raise ValueError(url)
    if not re.fullmatch(r"sha512-[A-Za-z0-9+/]{86}==" if path else r"[0-9a-f]{64}", digest):
        raise ValueError(filename)
    assets[filename] = (url, digest, cpu, path)


for cpu in ("x64", "arm64"):
    target = lock["targets"]["linux-" + cpu]
    node = lock["nodeVersion"]
    add(f"https://nodejs.org/dist/v{node}/node-v{node}-" + target["nodeArchive"], target["nodeSha256"], cpu)
    date = lock["pythonRelease"]
    add(f"https://github.com/astral-sh/python-build-standalone/releases/download/{date}/"
        f"cpython-{lock['pythonVersion']}%2B{date}-{target['pythonTarget']}-install_only_stripped.tar.gz",
        target["pythonSha256"], cpu)
    for wheel in target["wheels"]:
        add(wheel["url"], wheel["sha256"], cpu)
for wheel in lock["wheels"]:
    add(wheel["url"], wheel["sha256"])
for path, pkg in npm["packages"].items():
    if path and "linux" in pkg.get("os", ["linux"]) and "glibc" in pkg.get("libc", ["glibc"]):
        add(pkg["resolved"], pkg["integrity"], pkg.get("cpu", ["common"])[0], path)
for name in ("mime", "pi-ai", "pi-schema", "pi-telemetry"):
    key = name if name == "mime" else "@earendil-works/" + name
    pin = "4.1.1" if name == "mime" else "1.11.0"
    archive = f"{name}-{pin}.tgz"
    spec = f"{key}@{pin}"
    line = pnpm.split("\n  " + (spec if name == "mime" else repr(spec)) + ":\n    resolution: {integrity: ", 1)[1]
    add(f"https://registry.npmjs.org/{key}/-/{archive}", line.split("}", 1)[0], path="node_modules/" + key,
        filename=None if name == "mime" else "dsh-desktop-" + archive)

print(f'''# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: deepseek-desktop-deps-{version}.eclass
# @MAINTAINER:
# Leonid Kopylov <leonchik1976@gmail.com>
# @SUPPORTED_EAPIS: 8
# @BLURB: Locked Desktop tools and primary runtime for DeepSeek Harness

SRC_URI+="''')
groups = [("common", ""), ("x64", "amd64"), ("arm64", "arm64")]
for cpu, arch in groups:
    if arch:
        print(f"\t{arch}? (")
    for filename, (url, _, target, _) in sorted(assets.items()):
        if cpu == target:
            rename = "" if filename == url.split("/")[-1] else " -> " + filename
            print(("\t\t" if arch else "\t") + url + rename)
    if arch:
        print("\t)")
print('''"

# @FUNCTION: deepseek_desktop_layout
# @DESCRIPTION:
# Additional npm archives and the SHA256-keyed cache for preparePrimaryRuntime.
deepseek_desktop_layout() {''')
for cpu, arch in groups:
    if arch:
        print(f"\tif use {arch}; then")
    print("\tcat <<'ASSETS' || die")
    for filename, (_, digest, target, path) in sorted(assets.items()):
        if cpu == target:
            print(json.dumps([path, filename, digest, {}], separators=(",", ":")))
    print("ASSETS")
    if arch:
        print("\tfi")
print("}")
