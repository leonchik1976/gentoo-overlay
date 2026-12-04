# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

DESCRIPTION="Grok Build unified coding agent for the terminal"
HOMEPAGE="https://grok.com/product/build https://docs.grok.com/build/whats-new"
SRC_URI="
	amd64? ( https://x.ai/cli/unified/agent-host-${PV}-linux-x86_64 )
	arm64? ( https://x.ai/cli/unified/agent-host-${PV}-linux-aarch64 )
"
S="${WORKDIR}"

# The unified release has no published license for the full binary.
# Its embedded runtime includes third-party notices.
LICENSE="all-rights-reserved Apache-2.0 BlueOak-1.0.0 BSD BSD-2 ISC MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="bindist mirror strip"

# The agent host is static, but it unpacks dynamically linked runtime components.
RDEPEND="
	!dev-util/grok-build
	>=sys-libs/glibc-2.28
	sys-devel/gcc[cxx]
	virtual/zlib
"

QA_PREBUILT="usr/libexec/${PN}/agent-host"

src_unpack() {
	:
}

src_install() {
	exeinto "/usr/libexec/${PN}"
	newexe "${DISTDIR}/${A}" agent-host

	newbin "${FILESDIR}/grok-launcher" grok
	dosym grok /usr/bin/agent
	dosym grok /usr/bin/agent-host
	dosym grok /usr/bin/cursor-agent
}
