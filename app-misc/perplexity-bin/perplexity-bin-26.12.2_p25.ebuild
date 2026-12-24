# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit chromium-2 desktop unpacker xdg

DESCRIPTION="Perplexity Portable Computer desktop client"
HOMEPAGE="https://www.perplexity.ai/hub/products/portable-computer"
# The CDN requires an escaped plus in the object's name.
MY_P="perplexity_$(ver_cut 1-3)"
MY_BUILD="build$(ver_cut 5)"
MY_URI="https://packages.perplexity.ai/deb/pool/main/p/perplexity"
SRC_URI="
	amd64? ( ${MY_URI}/${MY_P}%2B${MY_BUILD}_amd64.deb -> ${MY_P}+${MY_BUILD}_amd64.deb )
	arm64? ( ${MY_URI}/${MY_P}%2B${MY_BUILD}_arm64.deb -> ${MY_P}+${MY_BUILD}_arm64.deb )
"
S="${WORKDIR}"

# https://www.perplexity.ai/en-GB/hub/legal/terms-of-service
# The top-level MIT notice covers Electron, not the Perplexity client.
LICENSE="
	all-rights-reserved Apache-2.0 BSD FTL LGPL-2.1 LGPL-3 MIT
	MPL-1.1 MPL-2.0 ZLIB libpng2 libtiff
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="suid"
# Personal-use grant only. Keep upstream prebuilt executables intact.
RESTRICT="bindist mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core:2
	app-crypt/libsecret
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	media-libs/vulkan-loader
	net-print/cups
	sys-apps/bubblewrap
	sys-apps/dbus
	sys-apps/util-linux
	sys-devel/gcc:*
	sys-libs/glibc
	sys-process/psmisc
	virtual/libudev
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/libnotify
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils
"
BDEPEND+=" app-arch/zstd"

QA_PREBUILT="
	opt/Perplexity/chrome-sandbox
	opt/Perplexity/chrome_crashpad_handler
	opt/Perplexity/lib*.so*
	opt/Perplexity/perplexity
	opt/Perplexity/resources/native/bin/*
"

pkg_pretend() {
	use suid || chromium_suid_sandbox_check_kernel_config
}

src_prepare() {
	default
	sed -i "/^Comment=Perplexity$/d" usr/share/applications/perplexity.desktop || die
	# Do not ship Ubuntu's privileged installer or memory-reclaim policy.
	rm -r opt/Perplexity/resources/linux || die
	# The deb marks even fonts, certificates and JavaScript executable.
	cd opt/Perplexity || die
	find locales resources/frontend resources/icons resources/native/licenses \
		-type f -exec chmod 0644 {} + || die
	chmod 0644 LICENSE* *.pak *.bin *.dat *.json version REPO.bazel \
		resources/{*.asar,apparmor-profile} || die
	if ! use suid; then
		rm chrome-sandbox || die
	fi
}

src_install() {
	domenu usr/share/applications/perplexity.desktop
	doicon -s 512 usr/share/icons/hicolor/512x512/apps/perplexity.png
	dodir /opt
	cp -a opt/Perplexity "${ED}/opt/" || die
	if use suid; then
		fowners root:root /opt/Perplexity/chrome-sandbox
		fperms 4755 /opt/Perplexity/chrome-sandbox
	fi
	dosym ../Perplexity/perplexity /opt/bin/perplexity
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "Terms of use: https://www.perplexity.ai/en-GB/hub/legal/terms-of-service"
	elog "Run as a regular user. Upstream disables the Chromium sandbox as root."
	elog "Local models require DGX Spark or a supported NVIDIA RTX GPU with 24+ GB VRAM."
	elog "Configure Docker and NVIDIA Container Toolkit manually for local inference."
	elog "Check GPU access from Docker before starting Perplexity."
	elog "The Ubuntu runtime installer and systemd services are omitted."
	elog "Cloud-only operation on Linux is unconfirmed."
}
