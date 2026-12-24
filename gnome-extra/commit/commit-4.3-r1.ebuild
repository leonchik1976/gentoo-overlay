# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit gnome2-utils meson xdg

TROLL_COMMIT="8b0275948eedec9ed0378f9bdda1aa4aac3062ba"
DESCRIPTION="Commit message editor"
HOMEPAGE="
	https://github.com/sonnyp/Commit
	https://apps.gnome.org/Commit/
"
SRC_URI="
	https://github.com/sonnyp/Commit/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/sonnyp/troll/archive/${TROLL_COMMIT}.tar.gz -> ${P}-troll.gh.tar.gz
"
S="${WORKDIR}/${PN^}-${PV}"

LICENSE="GPL-3 ISC"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	app-text/libspelling
	dev-libs/gjs
	gui-libs/gtk:4[introspection]
	gui-libs/gtksourceview:5[introspection]
	gui-libs/libadwaita:1[introspection]
"

BDEPEND="
	app-alternatives/ninja
	dev-libs/appstream
	dev-libs/gjs
	dev-libs/glib:2
	dev-util/blueprint-compiler
	dev-util/desktop-file-utils
	gui-libs/gtk:4[introspection]
	gui-libs/gtksourceview:5[introspection]
	gui-libs/libadwaita:1[introspection]
	sys-devel/gettext
	virtual/pkgconfig
"

src_unpack() {
	default
	mv "${WORKDIR}"/troll-"${TROLL_COMMIT}"/* "${S}"/troll || die
}

# Avoid GIO opening the cgroup memory.pressure file for writing in gjspack.
src_compile() {
	local -x GIO_USE_MEMORY_MONITOR=poll
	meson_src_compile
}

# Meson tests can rebuild the always-stale gjspack target.
src_test() {
	local -x GIO_USE_MEMORY_MONITOR=poll
	meson_src_test
}

src_install() {
	meson_src_install
	dosym -r /usr/bin/re.sonny.Commit /usr/bin/"${PN}"
	dodir /usr/share/metainfo
	newdoc troll/LICENSE LICENSE.troll
}

pkg_postinst() {
	xdg_pkg_postinst
	gnome2_schemas_update
}

pkg_postrm() {
	xdg_pkg_postrm
	gnome2_schemas_update
}
