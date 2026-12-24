# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit python-any-r1 deepseek-harness-npm-deps-0.3.0_rc4

DESCRIPTION="DeepSeek Harness agent CLI and browser interface"
HOMEPAGE="https://www.deepseek.com/en/harness/ https://github.com/deepseek-ai/deepseek-harness"
S="${WORKDIR}"

# Published JavaScript plus native modules, including libvips and LibreOfficeKit.
LICENSE="
	0BSD Apache-2.0 BlueOak-1.0.0 BSD BSD-2 FTL IJG ISC LGPL-3+ MIT
	MPL-1.1 MPL-2.0 PSF-2 ZLIB libpng2 libtiff
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
# Keep native distfiles off mirrors and withhold binary redistribution until
# corresponding-source and notice obligations are audited. Preserve prebuilt ELFs.
RESTRICT="bindist mirror strip"

# engines.node: ^24.22.3 || >=26.13.1
RDEPEND="
	|| (
		( >=net-libs/nodejs-24.22.3[icu,ssl] <net-libs/nodejs-25 )
		>=net-libs/nodejs-26.13.1[icu,ssl]
	)
	sys-devel/gcc:*
	sys-libs/glibc
	virtual/zlib
"
BDEPEND+="
	${PYTHON_DEPS}
	dev-util/patchelf
"

QA_PREBUILT="
	opt/deepseek-harness/node_modules/@deepseek-ai/libreoffice-kit-linux-*/bin/dsoffice
	opt/deepseek-harness/node_modules/@deepseek-ai/node-addon-system-linux-*/bin/*
	opt/deepseek-harness/node_modules/@img/sharp-*/lib/*
	opt/deepseek-harness/node_modules/@koromix/koffi-linux-*/*/koffi.node
	opt/deepseek-harness/node_modules/@vscode/ripgrep-linux-*/bin/rg
	opt/deepseek-harness/node_modules/node-addon-require-builtin-linux-*/prebuilt/*.node
	opt/deepseek-harness/node_modules/node-pty/prebuilds/linux-*/pty.node
	opt/deepseek-harness/node_modules/sherpa-onnx-linux-*/*
"

src_unpack() {
	deepseek_harness_layout > "${T}/layout" || die
	"${PYTHON}" "${FILESDIR}/unpack.py" "${DISTDIR}" < "${T}/layout" || die
}

src_prepare() {
	default
	cd node_modules || die
	local cpu
	case ${ARCH} in
		amd64) cpu=x64 ;;
		arm64) cpu=arm64 ;;
		*) die "Unsupported architecture: ${ARCH}" ;;
	esac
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
	# The published CLI and Web UI are already compiled.
	[[ -x node_modules/@deepseek-ai/dsh/lib/bin.js ]] || die "Missing dsh launcher"
}

src_install() {
	dodir /opt/${PN}
	cp -a node_modules "${ED}/opt/${PN}/" || die
	dosym ../../opt/${PN}/node_modules/@deepseek-ai/dsh/lib/bin.js /usr/bin/dsh
}

pkg_postinst() {
	elog "Run dsh web, then configure an API key in Settings > Models."
	elog "Choose a workspace in the browser before starting a session."
	elog "Use dsh web --no-open for a headless host. Keep the listener on loopback."
	elog "Confined commands need working Bubblewrap or kernel Landlock support."
	if use amd64; then
		elog "Image attachments use Sharp's prebuilt Linux x64 library and require SSE4.2."
	fi
	elog "Review tool permissions before granting access to local files or commands."
}
