# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# distutils-r1.eclass supports EAPI 8 only.
EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..15} )

inherit distutils-r1 optfeature

DESCRIPTION="Install and Run Python Applications in Isolated Environments"
HOMEPAGE="
	https://pipx.pypa.io/stable/
	https://pypi.org/project/pipx/
	https://github.com/pypa/pipx/
"
# no tests in sdist
SRC_URI="https://github.com/pypa/pipx/archive/${PV}.tar.gz
	-> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Upstream tests require a large, version-specific offline wheel cache.
# Maintaining that cache is impractical; see Gentoo bug 971387.
RESTRICT="test"

# Upstream excludes userpath 1.9; ::gentoo currently provides 1.9.2.
RDEPEND+="
	>=dev-python/argcomplete-3.7.2[${PYTHON_USEDEP}]
	>=dev-python/filelock-4.2[${PYTHON_USEDEP}]
	>=dev-python/packaging-26.3[${PYTHON_USEDEP}]
	>=dev-python/platformdirs-4.12.2[${PYTHON_USEDEP}]
	>=dev-python/userpath-1.9.2[${PYTHON_USEDEP}]
"
BDEPEND="${BDEPEND}
	>=dev-python/hatch-fancy-pypi-readme-25.1[${PYTHON_USEDEP}]
	>=dev-python/hatchling-1.32.4[${PYTHON_USEDEP}]
	>=dev-python/docutils-0.23[${PYTHON_USEDEP}]
	>=dev-python/hatch-vcs-0.5[${PYTHON_USEDEP}]
"

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}

pkg_postinst() {
	optfeature "optional uv backend (--backend uv)" ">=dev-python/uv-0.12.22"
}

src_prepare() {
	default

	# The upstream wheel's SBOM hook has no packaged build backend.
	# Portage tracks the dependencies of the locally built package.
	sed -i -e 's/^build-backend = "python_sbom_backend:hatchling"$/build-backend = "hatchling.build"/' \
		-e '/^  "python-sbom-backend>=/d' pyproject.toml || die
}
