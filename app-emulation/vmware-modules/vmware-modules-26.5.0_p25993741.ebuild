# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit linux-mod-r1 python-any-r1 vmware-bundle

DESCRIPTION="VMware Workstation host kernel modules (vmmon and vmnet)"
HOMEPAGE="https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion"
SRC_URI="VMware-Workstation-Full-26H2-${PV##*_p}.x86_64.bundle"
S="${WORKDIR}"

# Only the GPL modules are built, but the distfile is the full proprietary bundle.
LICENSE="Broadcom-Workstation-26H2 GPL-2"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist fetch"

BDEPEND+=" ${PYTHON_DEPS}"

pkg_setup() {
	linux-mod-r1_pkg_setup
	python-any-r1_pkg_setup
}

src_unpack() {
	vmware-bundle_unpack modules
	unpack ./vmmon.tar ./vmnet.tar
}

src_compile() {
	local modlist=( vmmon=misc:vmmon-only::auto-build vmnet=misc:vmnet-only::auto-build )
	local modargs=( VM_UNAME="${KV_FULL}" HEADER_DIR="${KV_OUT_DIR}/include" )
	linux-mod-r1_src_compile
}
