# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

MY_PN="${PN%-bin}"

DESCRIPTION="Cloud cost estimates for Terraform, Terragrunt, and CloudFormation"
HOMEPAGE="https://www.infracost.io https://github.com/infracost/cli"
SITE="https://github.com/infracost/cli/releases/download/v${PV}"
SRC_URI="
	amd64? ( ${SITE}/${MY_PN}-linux-amd64.tar.gz -> ${P}-linux-amd64.tar.gz )
	arm64? ( ${SITE}/${MY_PN}-linux-arm64.tar.gz -> ${P}-linux-arm64.tar.gz )
"
S="${WORKDIR}"

# The v1.58.0 go-proto module archive lacks a separate license file.
# Treat it as part of the Apache-2.0 Infracost distribution pending
# upstream clarification. go-textseg also ships Unicode-DFS-2016.
LICENSE="Apache-2.0 BSD MIT MPL-2.0 Unicode-DFS-2016 Unlicense"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The amd64 release binary is dynamically linked against glibc (NEEDED
# libc.so.6); the arm64 release binary is fully static and has no such
# requirement.
REQUIRED_USE="amd64? ( elibc_glibc )"
RDEPEND="amd64? ( >=sys-libs/glibc-2.34 )"

# Upstream's release binaries are not pre-stripped (both still carry
# .debug_info), so let Portage strip them normally; QA_PREBUILT only
# exempts the prebuilt executable from the QA checks it would otherwise
# spuriously trigger (e.g. the amd64 build is dynamically linked against
# glibc while the arm64 build is fully static -- both link results are
# upstream's own CGO_ENABLED choice per architecture, not a packaging bug).
QA_PREBUILT="usr/bin/${MY_PN}"

src_install() {
	dobin "${MY_PN}"
}
