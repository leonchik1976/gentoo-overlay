# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# java-pkg-2 is used only to pick a build VM. It derives that VM from the
# virtual/jdk in DEPEND, so there is no separate hard-coded VM-handle list.
inherit java-pkg-2 webapp

MY_PN="drawio"

DESCRIPTION="Online diagramming web application (draw.io / diagrams.net)"
HOMEPAGE="https://github.com/jgraph/drawio"
SRC_URI="https://github.com/jgraph/drawio/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
# GitHub's tag archive expands to drawio-${PV}, not ${P}; S is not the default.
S="${WORKDIR}/${MY_PN}-${PV}"

# The 33.x web application no longer includes the servlet JARs.
# The icon and stencil collections have separate terms in the source tree.
LICENSE="Apache-2.0 MIT BSD ZLIB EPL-2.0 LGPL-2.1 CC-BY-4.0 OFL-1.1 drawio-icons"
KEYWORDS="~amd64 ~arm64"

# Ant uses the bundled Closure Compiler to build the static web application.
DEPEND+=" >=virtual/jdk-11:*"
BDEPEND+=" dev-java/ant"

pkg_setup() {
	java-pkg-2_pkg_setup
	webapp_pkg_setup
}

src_prepare() {
	default
	java-pkg-2_src_prepare
}

src_compile() {
	cd "${S}/etc/build" || die

	ant -f build.xml app || die "ant build failed"
}

src_install() {
	webapp_src_preinst

	cp -R "${S}"/src/main/webapp/* "${ED}/${MY_HTDOCSDIR}" || die "cp failed"

	webapp_src_install
}
