# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit python-any-r1 systemd vmware-bundle xdg

DESCRIPTION="VMware Workstation Pro desktop hypervisor for Linux"
HOMEPAGE="https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion"
SRC_URI="VMware-Workstation-Full-26H2-${PV##*_p}.x86_64.bundle"
S="${WORKDIR}"

# The GPL utilities are independent of the excluded host module sources.
# See docs/vmware-workstation-26H2-license-audit.md for component evidence
# and the outstanding vendor notices. Keep this package private.
LICENSE="
	Broadcom-Workstation-26H2 Broadcom-OVFTool-9.1.2
	Apache-2.0 BSD curl GPL-2 GPL-2+ icu LGPL-2+ LGPL-2.1 LGPL-2.1+
	libpng2 libtiff MIT OFL-1.1 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist fetch strip"

BDEPEND+=" ${PYTHON_DEPS}"
# OpenRC starts authdlauncher directly. Setuid VMX also needs host libraries
# because secure execution ignores LD_LIBRARY_PATH. The glibc loader is
# mandatory, so pkgcheck reports NonsolvableDepsInDev on musl profiles.
# Workstation reads the system fonts.conf even with the bundled libfontconfig.
RDEPEND="
	~app-emulation/vmware-modules-${PV}
	dev-libs/fribidi
	dev-libs/libxml2:2/16
	dev-libs/libxml2-compat:2
	|| ( dev-libs/openssl-compat:3 dev-libs/openssl:0/3 )
	media-libs/fontconfig
	sys-apps/kmod
	sys-devel/gcc:*[cxx]
	sys-libs/glibc
	sys-libs/libxcrypt[compat]
	virtual/zlib:0/1
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXext
	x11-libs/libXi
	x11-libs/libXtst
	x11-libs/libxcb
"

QA_PREBUILT="opt/vmware* usr/bin/vm* usr/sbin/vm*"

src_unpack() {
	vmware-bundle_unpack application
}

src_prepare() {
	default
	# Only VMIS modconfig builds from these. vmware-modules unpacks its
	# own copies from the same bundle, independently of the application.
	rm vmware-vmx/lib/modules/source/{vmmon,vmnet}.tar || die
	rmdir vmware-vmx/lib/modules/source vmware-vmx/lib/modules || die
	gunzip vmware-workstation/man/man1/vmware.1.gz || die
	mv vmware-workstation/share/{appdata,metainfo} || die
	sed -i -e '/^Encoding=/d' -e 's|@@BINARY@@|/usr/bin/vmware|g' \
		vmware-workstation/share/applications/vmware-workstation.desktop || die
	sed -i -e '/^Encoding=/d' -e 's|@@BINARY@@|/usr/bin/vmware-netcfg|g' \
		vmware-network-editor-ui/share/applications/vmware-netcfg.desktop || die
	sed -i 's|@@LIBCONF_DIR@@|/opt/vmware/libconf|g' \
		vmware-vmx/lib/libconf/etc/gtk-3.0/gdk-pixbuf.loaders || die

	# Portage owns both modules. Never let VMIS rebuild them outside Portage.
	sed -i '/^elif .*vmware-modconfig/,$d' vmware-workstation/bin/vmware || die
	cat >> vmware-workstation/bin/vmware <<'END' || die
fi
echo "Rebuild app-emulation/vmware-modules for the running kernel." >&2
exit 1
END
}

src_install() {
	local vm=/opt/vmware vix=/opt/vmware-vix name
	insinto "${vm}"
	doins -r vmware-{vmx,other-apps,vprobe,workstation}/lib/*
	doins -r vmware-vmx/roms
	insinto "${vm}"/lib
	doins -r vmware-network-editor/lib/*
	insinto "${vm}"/isoimages
	doins vmware-tools-windows/windows.iso
	exeinto "${vm}"/setup
	doexe vmware-player-setup/vmware-config
	exeinto "${vm}"/bin
	doexe vmware-vix-core/bin/* vmware-usbarbitrator/bin/*
	fperms 0755 "${vm}"/bin/{appLoader,vmrest,vmware-remotemks,gio-launch-desktop,emmett,mkisofs,fusermount}
	fperms 0755 "${vm}"/bin/{mksSandbox{,-debug,-stats},tpm2emu{,-v159}}
	# The vendor loaders also use this compiled-in fallback path.
	dosym -r "${vm}" /usr/lib/vmware
	for name in vmware{,-tray,-netcfg,-vprobe,-setup-helper,-mount,-fuseUI,-app-control,-vmblock-fuse}; do
		dosym appLoader "${vm}"/bin/"${name}"
	done

	dobin vmware-{workstation,vprobe}/bin/*
	dobin vmware-vmx/bin/{vmnet-*,vmware-networks,vmware-ping,vmware-collect-host-support-info}
	dosbin vmware-vmx/sbin/*
	# VMIS marks the VM execution engines and authentication helper setuid.
	fperms 4755 "${vm}"/bin/vmware-vmx{,-debug,-stats} /usr/sbin/vmware-authd
	for name in vmware-netcfg vmware-mount vmware-fuseUI vmware-usbarbitrator vmcli; do
		dosym -r "${vm}"/bin/"${name}" /usr/bin/"${name}"
	done
	for name in vmrun vmrest; do
		dosym -r "${vm}"/bin/appLoader /usr/bin/"${name}"
	done

	insinto "${vix}"
	doins -r vmware-vix-{core,lib-Workstation1700}/lib/*
	doins vmware-vix-core/{open_source_licenses,vixwrapper-config}.txt
	fperms 0755 "${vix}"/setup/vmware-config
	# The 26H2 wrapper map names the provider after the new product version.
	dosym Workstation-17.0.0 "${vix}"/Workstation-"${PV%_p*}"
	dosym -r "${vix}"/libvixAllProducts.so /usr/$(get_libdir)/libvixAllProducts.so
	insinto /usr/include/vmware-vix
	doins -r vmware-vix-core/include/*
	insinto /opt
	doins -r vmware-ovftool
	# The first-run agreement dialog also uses a fixed path for OVF Tool.
	dosym -r /opt/vmware-ovftool /usr/lib/vmware-ovftool
	fperms 0755 /opt/vmware-ovftool/ovftool{,.bin}
	dobin "${FILESDIR}"/ovftool

	insinto /usr/share
	doins -r vmware-{network-editor-ui,workstation,other-apps}/share/*
	doman vmware-workstation/man/man1/*
	# First launch reads the agreement from this fixed path before showing the GUI.
	docompress -x /usr/share/doc/"${PF}"/EULA
	dodoc vmware-workstation/doc/*
	dosym "${PF}" /usr/share/doc/vmware-workstation
	systemd_dounit vmware-vmx/systemd/*
	newinitd "${FILESDIR}"/vmware.initd vmware
	newinitd "${FILESDIR}"/vmware-authd.initd vmware-authd
	newinitd "${FILESDIR}"/vmware-usbarbitrator.initd vmware-usbarbitrator

	insinto /etc/vmware
	dosym -r "${vm}"/icu /etc/vmware/icu
	cat > bootstrap <<-END || die
		PREFIX="/usr"
		BINDIR="/usr/bin"
		SBINDIR="/usr/sbin"
		LIBDIR="/opt"
		DATADIR="/usr/share"
		SYSCONFDIR="/etc"
		DOCDIR="/usr/share/doc"
		MANDIR="/usr/share/man"
		INCLUDEDIR="/usr/include"
		INITDIR="/etc"
		INITSCRIPTDIR="/etc/init.d"
	END
	cat > config <<-END || die
		.encoding = "UTF-8"
		libdir = "${vm}"
		bindir = "/usr/bin"
		initdir = "/etc"
		initscriptdir = "/etc/init.d"
		authd.fullpath = "/usr/sbin/vmware-authd"
		NETWORKING = "yes"
		product.name = "VMware Workstation"
		product.version = "${PV%_p*}"
		product.buildNumber = "${PV##*_p}"
		workstation.product.version = "${PV%_p*}"
		player.product.version = "${PV%_p*}"
		vix.config.version = "1"
		vix.libdir = "${vix}"
		vmware.fullpath = "/usr/bin/vmware"
		acceptEULA = "none"
	END
	doins bootstrap config
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "For a new installation, initialize networking as root before starting services:"
	elog "  vmware-networks --postinstall vmware-player,,${PV%_p*}"
	elog "OpenRC services: vmware and optionally vmware-usbarbitrator and vmware-authd."
	elog "systemd units: vmware.service, vmware-network.service and optionally"
	elog "vmware-USBArbitrator.service and vmware-authd.socket."
	elog "Rebuild vmware-modules after changing kernels. Do not run vmware-modconfig."
}
