# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit chromium-2 desktop python-any-r1 xdg deepseek-harness-npm-deps-0.4.0_rc2 deepseek-desktop-deps-0.4.0_rc2

DESCRIPTION="DeepSeek Harness Electron desktop client and private agent"
HOMEPAGE="https://github.com/deepseek-ai/deepseek-harness"
MY_TAG=dsh-v0.4.0-rc.2
ELECTRON=44.11.5
MY_URI="https://github.com/electron/electron/releases/download/v${ELECTRON}"
# apps/desktop/scripts/runtime-patch-policy.ts pins this provider family
# to 1.11.0. Drop just the CLI lock's three 1.12.0 entries before fetching.
for provider in pi-ai pi-schema pi-telemetry; do
	uri="https://registry.npmjs.org/@earendil-works/${provider}/-/${provider}-1.12.0.tgz"
	SRC_URI=${SRC_URI//"${uri} -> dsh-"????????????????"-${provider}-1.12.0.tgz"/}
done
unset provider uri
SRC_URI+="
	https://github.com/deepseek-ai/deepseek-harness/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz
	amd64? ( ${MY_URI}/electron-v${ELECTRON}-linux-x64.zip )
	arm64? ( ${MY_URI}/electron-v${ELECTRON}-linux-arm64.zip )
"
S="${WORKDIR}/deepseek-harness-${MY_TAG}"

LICENSE="
	0BSD Apache-2.0 BlueOak-1.0.0 BSD BSD-2 BZIP2 FTL GPL-3+ HPND IJG ISC LGPL-2.1+ LGPL-3+
	MIT MPL-1.1 MPL-2.0 OFL-1.1 PSF-2 ZLIB libpng2 libtiff tcltk
	gcc-runtime-library-exception-3.1
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Bundled interpreters, Chromium and Office libraries need corresponding
# source and notice review before redistribution. Preserve prebuilt ELFs.
RESTRICT="bindist mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core:2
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
	sys-devel/gcc:*
	sys-libs/glibc
	sys-libs/libxcrypt[compat]
	virtual/libudev
	virtual/zlib
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils
"
BDEPEND+="
	${PYTHON_DEPS}
	app-arch/unzip
	dev-util/patchelf
	media-gfx/imagemagick[png]
	|| (
		( >=net-libs/nodejs-24.22.3[icu,ssl] <net-libs/nodejs-25 )
		>=net-libs/nodejs-26.13.1[icu,ssl]
	)
"

QA_PREBUILT="
	opt/${PN}/deepseek-harness
	opt/${PN}/chrome_crashpad_handler
	opt/${PN}/lib*.so*
	opt/${PN}/resources/app/dsh/node_modules/*
	opt/${PN}/resources/runtime/primary-runtime/dependencies/*
"

pkg_pretend() {
	chromium_suid_sandbox_check_kernel_config
}

src_unpack() {
	unpack "${P}.tar.gz"
	cd "${S}" || die
	local cpu=${ARCH/amd64/x64}
	unzip -q "${DISTDIR}/electron-v${ELECTRON}-linux-${cpu}.zip" -d out || die
	deepseek_harness_layout > "${T}/host" || die
	sed -i '/"node_modules\/@earendil-works\/pi-/d' "${T}/host" || die
	deepseek_desktop_layout > "${T}/shell" || die
	"${PYTHON}" "${FILESDIR}/unpack.py" "${DISTDIR}" "${T}/host" "${T}/shell" || die
}

PATCHES=( "${FILESDIR}/${P}-offline.patch" )

src_prepare() {
	default
	rm out/resources/default_app.asar out/chrome-sandbox || die
	mv out/electron out/deepseek-harness || die
	cp "${FILESDIR}/build.mjs" . || die
	local dep
	for dep in @deepseek-ai tar; do
		ln -s "../out/resources/app/dsh/node_modules/${dep}" node_modules/ || die
	done

	cd out/resources/app/dsh/node_modules || die
	# Apply the two runtime patches selected by Desktop before sealing its tree.
	( cd node-pty && eapply "${S}/patches/node-pty@1.2.0-beta.15.patch" ) || die
	( cd @earendil-works/pi-ai && eapply "${S}/patches/@earendil-works__pi-ai@1.11.0.patch" ) || die
	local cpu=${ARCH/amd64/x64}
	# Upstream RUNPATH includes a CI directory and an empty (cwd) element.
	patchelf --set-rpath '$ORIGIN' "sherpa-onnx-linux-${cpu}/sherpa-onnx.node" || die
	local dir
	for dir in node-pty/prebuilds/*; do
		[[ ${dir} == node-pty/prebuilds/linux-${cpu} ]] && continue
		rm -r "${dir}" || die
	done
	rm -r node-pty/third_party/conpty @deepseek-ai/dsh-cua-windows/native/bin \
		@deepseek-ai/libreoffice-kit/frame-forwarding/prebuilds \
		@deepseek-ai/node-addon-system-linux-${cpu}/bin/musl \
		@koromix/koffi-linux-${cpu}/musl_${cpu} || die
}

src_compile() {
	node scripts/primary-runtime/prepare.ts --target "linux-${ARCH/amd64/x64}" \
		--output out/resources/runtime --cache downloads || die
	# Replace the Python builder's /tools/deps/lib with the adjacent Tcl library.
	local lib pylib=out/resources/runtime/primary-runtime/dependencies/python/lib
	for lib in "${pylib}"/libtcl*.so; do
		patchelf --set-rpath '$ORIGIN' "${lib}" || die
	done
	patchelf --set-rpath '$ORIGIN/../..' "${pylib}"/python3.12/lib-dynload/_tkinter.*.so || die
	# The upstream venv smoke test generates bytecode with build paths.
	find "${pylib}" -name '*.pyc' -delete || die
	node build.mjs || die

	local size
	for size in 16 22 24 32 48 64 96 128 256 512 1024; do
		magick out/resources/icon.png -resize "${size}x${size}" -strip "${size}.png" || die
	done
}

src_install() {
	dodir /opt
	cp -a out "${ED}/opt/${PN}" || die
	# esbuild embeds these libraries in the welcome screen.
	insinto "/opt/${PN}/resources/app/licenses"
	local dep
	for dep in react react-dom scheduler; do
		newins "node_modules/${dep}/LICENSE" "${dep}.txt"
	done
	newins node_modules/clsx/license clsx.txt
	dosym "../../opt/${PN}/deepseek-harness" "/usr/bin/${PN}"
	domenu "${FILESDIR}/deepseek-harness.desktop"
	local size
	for size in 16 22 24 32 48 64 96 128 256 512 1024; do
		newicon -s "${size}" "${size}.png" deepseek-harness.png
	done
}
