# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 optfeature

MY_PN="mcp-client-for-ollama"

DESCRIPTION="MCP client for Ollama and OpenAI-compatible providers"
HOMEPAGE="
	https://github.com/jonigl/mcp-client-for-ollama
	https://pypi.org/project/mcp-client-for-ollama/
	https://pypi.org/project/ollmcp/
"
SRC_URI="
	https://github.com/jonigl/${MY_PN}/archive/refs/tags/v${PV}.tar.gz
		-> ${MY_PN}-${PV}.gh.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Downstream Rich 15.0 compatibility; patched separators preserve presentation.
RDEPEND="
	<dev-python/any-llm-sdk-1.60[ollama,${PYTHON_USEDEP}]
	>=dev-python/any-llm-sdk-1.59.3[ollama,${PYTHON_USEDEP}]
	>=dev-python/httpx-0.27[${PYTHON_USEDEP}]
	<dev-python/httpx-1[${PYTHON_USEDEP}]
	<dev-python/mcp-2.5[${PYTHON_USEDEP}]
	>=dev-python/mcp-2.3.0[${PYTHON_USEDEP}]
	<dev-python/prompt-toolkit-3.1[${PYTHON_USEDEP}]
	>=dev-python/prompt-toolkit-3.0.53[${PYTHON_USEDEP}]
	<dev-python/rich-15.1[${PYTHON_USEDEP}]
	>=dev-python/rich-14.2.0[${PYTHON_USEDEP}]
	<dev-python/typer-0.31[${PYTHON_USEDEP}]
	>=dev-python/typer-0.27.0[${PYTHON_USEDEP}]
"
BDEPEND+="
	>=dev-python/setuptools-61[${PYTHON_USEDEP}]
	test? (
		>=dev-python/pytest-9.1.0[${PYTHON_USEDEP}]
	)
"

PATCHES=(
	"${FILESDIR}/${P}-mcp.patch"
	"${FILESDIR}/${P}-any-llm-sdk.patch"
	"${FILESDIR}/${P}-rich-rules.patch"
	"${FILESDIR}/${P}-typer.patch"
	"${FILESDIR}/${P}-disconnect-cleanup.patch"
)

EPYTEST_PLUGINS=()

distutils_enable_tests pytest

python_test() {
	local -x TERM=xterm
	# The connector tests start HTTP servers on the loopback interface.
	local -x no_proxy=localhost,127.0.0.1,::1 NO_PROXY=localhost,127.0.0.1,::1
	epytest --import-mode=importlib
}

pkg_postinst() {
	optfeature "local Ollama service" sci-ml/ollama
	optfeature "Python Ollama provider support for any-llm-sdk" dev-python/ollama-python
	optfeature "OpenAI-compatible provider support for any-llm-sdk" dev-python/openai
}
