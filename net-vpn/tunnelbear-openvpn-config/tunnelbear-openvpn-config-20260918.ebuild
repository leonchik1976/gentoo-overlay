# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

# PV is the S3 Last-Modified date. Pin the matching object version.
MY_VERSION_ID="U3gmI2adgzFDeD.dqgjsrAf2FxQ4GCHS"

DESCRIPTION="TunnelBear VPN connection profiles for OpenVPN"
HOMEPAGE="https://www.tunnelbear.com/blog/setting-up-tunnelbear-on-linux/"
SRC_URI="https://tunnelbear.s3.amazonaws.com/support/linux/openvpn.zip?versionId=${MY_VERSION_ID} -> ${P}.zip"
S="${WORKDIR}"

# No separate license in the archive. See section 2 of the service terms.
LICENSE="TunnelBear-TOS-20251205"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="bindist mirror"

RDEPEND="net-vpn/openvpn"
BDEPEND="app-arch/unzip"

src_install() {
	insinto /usr/share/${PN}
	doins openvpn-server-ca.crt TunnelBear\ *.ovpn

	# Upstream gives the Latvia, Malaysia and Taiwan profiles an extra suffix.
	local profile
	for profile in TunnelBear\ *.ovpn.txt; do
		newins "${profile}" "${profile%.txt}"
	done
}
