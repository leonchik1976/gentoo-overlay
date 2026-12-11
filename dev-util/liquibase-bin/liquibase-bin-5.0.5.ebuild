# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit shell-completion

MY_PN="liquibase"

DESCRIPTION="Database schema change management tool (Community edition)"
HOMEPAGE="https://www.liquibase.com/ https://github.com/liquibase/liquibase"
SRC_URI="https://github.com/liquibase/liquibase/releases/download/v${PV}/${MY_PN}-${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}"

# The Community distribution ships FSL-1.1-ALv2 in LICENSE.txt.
# The licenses/oss directory and license notices inside the bundled JARs
# retain the same license grants as in the previous release.
LICENSE="Apache-2.0 EPL-2.0 FSL-1.1-ALv2 GPL-2-with-classpath-exception"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND=">=virtual/jre-17:*"

src_install() {
	local dest="/opt/${PN%-bin}"
	local ddest="${ED}/${dest#/}"

	dodir "${dest}"
	cp -r internal lib liquibase examples ABOUT.txt LICENSE.txt \
		README.txt changelog.txt licenses "${ddest}"/ || die
	fperms +x "${dest}"/liquibase

	newbin "${FILESDIR}"/liquibase-wrapper liquibase

	newbashcomp lib/liquibase_autocomplete.sh liquibase
	newzshcomp lib/liquibase_autocomplete.zsh _liquibase

	dodoc GETTING_STARTED.txt
}
