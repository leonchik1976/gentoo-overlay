# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic xdg

DESCRIPTION="Desktop client for synchronizing files with MEGA"
HOMEPAGE="https://mega.io/desktop https://github.com/meganz/MEGAsync"

# src/MEGASync/mega submodule at v7.0.1.0_Linux
MEGA_SDK_REV="8576e539c973fb718951ce7e0f36025b3f39833b"
SRC_URI="
	https://github.com/meganz/MEGAsync/archive/v${PV}_Linux.tar.gz -> ${P}.tar.gz
	https://github.com/meganz/sdk/archive/${MEGA_SDK_REV}.tar.gz -> ${PN}-sdk-${PV}.tar.gz
"
S="${WORKDIR}"/MEGAsync-${PV}_Linux

LICENSE="MEGA BSD-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="dolphin mediainfo nautilus nemo thumbnail thunar"

DEPEND="
	dev-db/sqlite:3
	dev-libs/crypto++:=
	dev-libs/icu:=
	dev-libs/libsodium:=
	dev-libs/libuv:=
	dev-libs/openssl:0=
	>=dev-qt/qtbase-6.8:6[concurrent,dbus,gui,network,ssl,widgets]
	>=dev-qt/qtdeclarative-6.8:6=[widgets]
	>=dev-qt/qtscxml-6.8:6
	>=dev-qt/qtsvg-6.8:6
	net-misc/curl[ssl]
	virtual/zlib:=
	dolphin? (
		kde-frameworks/kconfig:6
		kde-frameworks/kcoreaddons:6
		kde-frameworks/kio:6
		kde-frameworks/kwidgetsaddons:6
	)
	mediainfo? (
		media-libs/libmediainfo
		media-libs/libzen
	)
	nautilus? (
		dev-libs/glib:2
		gnome-base/nautilus
	)
	nemo? (
		dev-libs/glib:2
		gnome-extra/nemo
	)
	thumbnail? (
		media-libs/freeimage
		media-video/ffmpeg:=
	)
	thunar? (
		dev-libs/glib:2
		xfce-base/thunar:=
	)
"
RDEPEND="
	${DEPEND}
	dolphin? ( kde-apps/dolphin:6 )
"
BDEPEND+="
	>=dev-qt/qttools-6.8:6[linguist]
	virtual/pkgconfig
	dolphin? ( kde-frameworks/extra-cmake-modules )
"

DOCS=( README.md README.linux.md )
PATCHES=( "${FILESDIR}/${P}-system-libs.patch" )

src_prepare() {
	rmdir src/MEGASync/mega || die
	mv "${WORKDIR}/sdk-${MEGA_SDK_REV}" src/MEGASync/mega || die
	# Unused vcpkg ports contain obsolete CMake projects.
	rm -r src/MEGASync/mega/cmake/vcpkg_overlay_ports || die

	sed -i 's/^Categories=Network;System;$/Categories=Network;/' \
		src/MEGASync/platform/linux/data/megasync.desktop || die

	local ext
	for ext in dolphin nautilus thunar nemo; do
		if ! use "${ext}"; then
			cmake_comment_add_subdirectory -f src "MEGAShellExt${ext^}"
		fi
	done

	cmake_src_prepare
}

src_configure() {
	# https://github.com/meganz/sdk/issues/2679
	append-cppflags -DNDEBUG

	local mycmakeargs=(
		-DCMAKE_POLICY_DEFAULT_CMP0177=NEW
		-DCMAKE_MODULE_PATH="${S}/src/MEGASync/mega/cmake/modules/packages"
		-DENABLE_DESKTOP_APP_TESTS=OFF
		-DENABLE_DESKTOP_APP_WERROR=OFF
		-DENABLE_DESKTOP_UPDATE_GEN=OFF
		-DENABLE_DESIGN_TOKENS_IMPORTER=OFF
		-DUSE_BREAKPAD=OFF
		-DENABLE_ISOLATED_GFX=$(usex thumbnail)
		-DENABLE_LINUX_EXT=ON
		-DUSE_FFMPEG=$(usex thumbnail)
		-DUSE_FREEIMAGE=$(usex thumbnail)
		-DENABLE_MEDIA_FILE_METADATA=$(usex mediainfo)
		-DUSE_PDFIUM=OFF
		-DUSE_READLINE=OFF
	)
	use dolphin && mycmakeargs+=( -DKF_VER=6 )
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dodoc LICENCE.md
	newdoc src/MEGASync/mega/LICENSE SDK-LICENSE
}
