# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop readme.gentoo-r1 systemd unpacker xdg

DESCRIPTION="Official AWS Client VPN GUI, CLI, and background daemon"
HOMEPAGE="https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-connect-linux.html"
SRC_URI="https://d20adtppz83p9s.cloudfront.net/GTK/${PV}/${PN}_amd64.deb -> ${P}-amd64.deb"
S="${WORKDIR}"

# Proprietary AWS-distributed binary; upstream publishes amd64-only Ubuntu
# LTS .deb packages and documents no Linux arm64 support. The repository
# owner permits amd64-only keywords when upstream has no arm64 build.
#
# Separately, this binary is glibc-linked (see RDEPEND) and has no musl
# build; it is therefore also unresolvable on musl profiles, which is
# already the correct, explicit way to express that constraint in Portage
# (RDEPEND=sys-libs/glibc makes the package correctly unsolvable there
# rather than silently broken) -- `pkgcheck scan` reports this as an
# expected NonsolvableDepsInDev finding against the musl dev profile
# group, not an ebuild defect.
#
# THIRD-PARTY-LICENSES.txt includes OpenVPN3 under either AGPL-3 or MPL-2.0.
LICENSE="all-rights-reserved Apache-2.0 MIT Unicode-3.0 BSD ISC MPL-2.0
	BlueOak-1.0.0 CDLA-Permissive-2.0 ZLIB || ( AGPL-3 MPL-2.0 )"
LICENSE+=" Boost-1.0 FTL IJG LGPL-2 LGPL-2.1 libtiff Unlicense"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror strip"

# Every direct RDEPEND below was derived from `readelf -d` NEEDED entries
# across every installed ELF object (the GUI, CLI, daemon, chrome-sandbox,
# chrome_crashpad_handler, the bundled Chromium/Vulkan/EGL/ffmpeg .so
# files, and the daemon-client.node addon), not just the .deb's own
# Depends: line, which under-declares several directly-linked libraries
# (atk, atk-bridge/at-spi2, cairo, cups, dbus, expat, glib, nspr, pango,
# udev, and most of the individual X11 libs). libnotify, libXScrnSaver and
# libXtst are NOT in any NEEDED entry (Chromium dlopen()s them at runtime)
# but are kept since the .deb's Depends: explicitly declares them.
# libssl.so/libcrypto.so/libffmpeg.so/
# libvk_swiftshader.so/libvulkan.so.1 are bundled by the package itself
# (resolved via $ORIGIN rpath/runpath) and are not external RDEPEND.
# glibc is a hard runtime requirement (see musl note below); libstdc++ is
# provided by the base toolchain and is not separately declared, per tree
# convention for other prebuilt-binary packages.
RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	sys-libs/glibc
	virtual/libudev
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libnotify
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libxkbcommon
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/pango
"

QA_PREBUILT="opt/awsvpnclient/*"

DOC_CONTENTS="
This installs aws-client-vpn-daemon as a systemd service that must run
as root to manage VPN routing and DNS. It is NOT started or enabled
automatically; run 'systemctl enable --now aws-client-vpn-daemon' to
start it.

The bundled chrome-sandbox helper is installed non-executable and unused,
matching upstream: the GUI is launched with --no-sandbox.
"

src_install() {
	local basedir="/opt/awsvpnclient"

	# Replicate the executable permissions from the upstream postinst.
	exeinto "${basedir}"
	doexe "opt/awsvpnclient/AWS VPN Client"
	doexe opt/awsvpnclient/launch-vpn-client.sh
	doexe opt/awsvpnclient/aws-vpn-client{,-agent}
	newexe opt/awsvpnclient/aws-client-vpn-daemon aws-client-vpn-daemon
	# root-only: only meant to be invoked by the systemd service below
	fperms 750 "${basedir}/aws-client-vpn-daemon"

	exeinto "${basedir}/dns"
	newexe opt/awsvpnclient/dns/configure-dns configure-dns
	# The daemon checks both modes before running the DNS helper.
	fperms 700 "${basedir}/dns" "${basedir}/dns/configure-dns"

	insinto "${basedir}"
	insopts -m0644
	doins opt/awsvpnclient/*.so* opt/awsvpnclient/*.pak opt/awsvpnclient/*.bin \
		opt/awsvpnclient/*.dat opt/awsvpnclient/*.json opt/awsvpnclient/version \
		opt/awsvpnclient/app_version opt/awsvpnclient/chrome_crashpad_handler
	# unused (GUI runs with --no-sandbox); shipped inert like upstream
	doins opt/awsvpnclient/chrome-sandbox
	doins -r opt/awsvpnclient/locales opt/awsvpnclient/resources

	dosym -r "${basedir}/aws-vpn-client" /usr/bin/aws-vpn-client

	newicon opt/awsvpnclient/resources/app.png awsvpnclient.png
	make_desktop_entry "${basedir}/launch-vpn-client.sh" "AWS VPN Client" \
		awsvpnclient "Network;"

	systemd_dounit etc/systemd/system/aws-client-vpn-daemon.service

	# runtime state dir for the root-run daemon; owner/mode match upstream's
	# postinst maintainer script (mkdir -p + chmod 700)
	keepdir /var/lib/awsvpnclient
	fowners root:root /var/lib/awsvpnclient
	fperms 700 /var/lib/awsvpnclient

	dodoc opt/awsvpnclient/{LICENSE,LICENSES.chromium.html,THIRD-PARTY-LICENSES.txt}
	readme.gentoo_create_doc
}

pkg_postinst() {
	xdg_pkg_postinst
	readme.gentoo_print_elog
}
