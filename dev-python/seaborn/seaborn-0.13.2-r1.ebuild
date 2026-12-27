# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=flit-core
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Statistical data visualization"
HOMEPAGE="
	https://seaborn.pydata.org/
	https://github.com/mwaskom/seaborn/
	https://pypi.org/project/seaborn/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/matplotlib-3.4[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.20[${PYTHON_USEDEP}]
	>=dev-python/pandas-1.2[${PYTHON_USEDEP}]
	>=dev-python/statsmodels-0.12[${PYTHON_USEDEP}]
	>=dev-python/scipy-1.7[${PYTHON_USEDEP}]
"

# These tests probe GitHub and download example data.
EPYTEST_DESELECT=(
	tests/test_miscplot.py::TestDogPlot::test_dogplot
	tests/test_utils.py::test_get_dataset_names
	tests/test_utils.py::test_load_datasets
	tests/test_utils.py::test_load_dataset_string_error
	tests/test_utils.py::test_load_cached_datasets
)
EPYTEST_PLUGINS=()
distutils_enable_tests pytest

PATCHES=(
	# https://github.com/mwaskom/seaborn/pull/3802
	# https://github.com/mwaskom/seaborn/pull/3820
	"${FILESDIR}/${P}-test.patch"
	# https://bugs.gentoo.org/978339
	"${FILESDIR}/${P}-pytest-matplotlib.patch"
)

src_test() {
	local -x MPLBACKEND=Agg
	distutils-r1_src_test
}
