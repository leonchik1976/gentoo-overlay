# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# cmake.eclass only supports EAPI 8; xdg.eclass supports up to 8 as well.
EAPI=8

inherit cmake udev xdg

DESCRIPTION="User-friendly tool for creating bootable media for Raspberry Pi devices"
HOMEPAGE="
	https://www.raspberrypi.com/software/
	https://github.com/raspberrypi/rpi-imager
"

# Upstream statically links curl, zlib, libarchive, bzip2, xz(liblzma), zstd,
# nghttp2 and libusb, fetched at CMake-configure time as separate git
# repositories via FetchContent (src/dependencies/vendor/<name>, see
# src/dependencies/fetch-vendor.cmake and src/dependencies/*.cmake).
# There is no upstream option to use system copies of these instead: the
# CMake code hardcodes a heavily trimmed, statically-linked, GnuTLS-backed
# curl build (most protocols/auth methods disabled) and static
# zlib/libarchive/zstd/xz/nghttp2 tuned to match it. Re-plumbing all of that
# to system libraries would diverge substantially from what upstream builds
# and tests. To keep the build fully offline (no network access during
# src_compile, per repository policy) each vendored dependency is instead
# fetched here, pinned to upstream's selected release versions,
# and copied into place in src_prepare so FetchContent's vendor-detection
# finds it locally instead of trying to fetch it.

SRC_URI="
	https://github.com/raspberrypi/${PN}/archive/refs/tags/v${PV}.tar.gz
		-> ${P}.tar.gz
	https://github.com/abseil/abseil-cpp/archive/refs/tags/20250512.1.tar.gz
		-> ${PN}-abseil-cpp-20250512.1.tar.gz
	https://github.com/protocolbuffers/protobuf/archive/refs/tags/v36.2.tar.gz
		-> ${PN}-protobuf-36.2.tar.gz
	https://sourceware.org/pub/bzip2/bzip2-1.0.8.tar.gz
	https://github.com/curl/curl/archive/refs/tags/curl-8_23_0.tar.gz
		-> ${PN}-curl-curl-8_23_0.tar.gz
	https://github.com/madler/zlib/archive/refs/tags/v1.4.tar.gz
		-> ${PN}-zlib-1.4.tar.gz
	https://github.com/libarchive/libarchive/archive/refs/tags/v3.8.11.tar.gz
		-> ${PN}-libarchive-3.8.11.tar.gz
	https://github.com/tukaani-project/xz/archive/refs/tags/v5.8.3.tar.gz
		-> ${PN}-xz-5.8.3.tar.gz
	https://github.com/facebook/zstd/archive/refs/tags/v1.5.7.tar.gz
		-> ${PN}-zstd-1.5.7.tar.gz
	https://github.com/nghttp2/nghttp2/archive/refs/tags/v1.69.0.tar.gz
		-> ${PN}-nghttp2-1.69.0.tar.gz
	https://github.com/libusb/libusb/archive/refs/tags/v1.0.30.tar.gz
		-> ${PN}-libusb-1.0.30.tar.gz
"
S="${WORKDIR}/${P}/src"

# Main application: Apache-2.0 (src/../license.txt). Statically-linked
# vendored components pulled in via SRC_URI above (see the long comment
# above): libcurl is "curl", libarchive is BSD, zlib is ZLIB, xz/liblzma is
# 0BSD, zstd is BSD, nghttp2 is MIT, libusb is LGPL-2.1, and bzip2 is BZIP2
# (bzip2-1.0.8/LICENSE). The in-tree (not
# separately fetched) yescrypt and drivelist helpers are BSD-2 and
# Apache-2.0 respectively.
# privileged_io links Abseil (Apache-2.0) and protobuf (BSD).
LICENSE="Apache-2.0"
LICENSE+=" curl BSD ZLIB 0BSD MIT LGPL-2.1 BSD-2 BZIP2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# GnuTLS/idn2/nettle, Qt and libudev are linked dynamically against the
# system copies; util-linux's lsblk is both a configure-time check
# (src/linux/PlatformPackaging.cmake) and used at runtime to enumerate
# block devices.
RDEPEND="
	dev-libs/nettle:=
	>=dev-qt/qtbase-6.9:6[dbus,gui,network]
	>=dev-qt/qtdeclarative-6.9:6
	>=dev-qt/qtsvg-6.9:6
	net-dns/libidn2:=
	net-libs/gnutls:=
	sys-apps/util-linux
	sys-auth/polkit
	sys-fs/dosfstools
	sys-libs/liburing
	virtual/libudev
"
DEPEND="${RDEPEND}"
BDEPEND="
	>=dev-qt/qttools-6.9:6[linguist]
	sys-apps/util-linux
	virtual/pkgconfig
"

src_prepare() {
	cmake_src_prepare

	local -A vendor_dirs=(
		[curl]="curl-curl-8_23_0"
		[zlib]="zlib-1.4"
		[libarchive]="libarchive-3.8.11"
		[xz]="xz-5.8.3"
		[zstd]="zstd-1.5.7"
		[nghttp2]="nghttp2-1.69.0"
		[libusb]="libusb-1.0.30"
	)

	local name
	for name in "${!vendor_dirs[@]}"; do
		mkdir -p "${S}/dependencies/vendor/${name}" || die
		mv "${WORKDIR}/${vendor_dirs[${name}]}"/* \
			"${S}/dependencies/vendor/${name}/" || die
	done

	mkdir -p "${S}/dependencies/vendor/bzip2" || die
	cp -a "${WORKDIR}/bzip2-1.0.8/." \
		"${S}/dependencies/vendor/bzip2/" || die
}

src_configure() {
	local mycmakeargs=(
		-DFETCHCONTENT_SOURCE_DIR_ABSEIL-CPP="${WORKDIR}/abseil-cpp-20250512.1"
		-DFETCHCONTENT_SOURCE_DIR_PROTOBUF="${WORKDIR}/protobuf-36.2"
		-DFETCHCONTENT_FULLY_DISCONNECTED=ON
		-DBUILD_EMBEDDED=OFF
		-DBUILD_CLI_ONLY=OFF
		-DBUILD_TESTING=OFF
		# Both of these default to ON and try to download fresh reference
		# data (IANA tzdata / kernel.org wireless-regdb) at build time; the
		# generator scripts fall back to the bundled timezones.txt /
		# countries.txt when offline, but disable them outright so the
		# build never attempts network access in the first place.
		-DGENERATE_TIMEZONES_FROM_IANA=OFF
		-DGENERATE_COUNTRIES_FROM_REGDB=OFF
		# Deliberate distro-packaging defaults, not an upstream default:
		# don't phone home for update checks or send telemetry. Users can
		# still re-enable both at runtime from within the app's settings.
		-DENABLE_TELEMETRY=OFF
		-DENABLE_CHECK_VERSION=OFF
	)

	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Upstream installs both executables but leaves their polkit actions to packaging.
	insinto /usr/share/polkit-1/actions
	doins "${WORKDIR}/${P}/debian/com.raspberrypi.rpi-imager"{,.writer}.policy
}

# Upstream's CMake install rules install /usr/lib/udev/rules.d/99-rpiboot.rules
# (src/linux/PlatformPackaging.cmake) directly, without going through
# udev_dorules -- inheriting udev.eclass here is only for udev_reload, not
# for installing the rule itself. Defining these phase functions overrides
# xdg.eclass's own EXPORT_FUNCTIONS-provided pkg_postinst/pkg_postrm, so
# xdg_pkg_postinst/xdg_pkg_postrm must be called explicitly to still get
# desktop/icon/mime database updates.
pkg_postinst() {
	xdg_pkg_postinst
	udev_reload
}

pkg_postrm() {
	xdg_pkg_postrm
	udev_reload
}
