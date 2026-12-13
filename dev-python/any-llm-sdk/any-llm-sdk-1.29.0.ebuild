# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 optfeature pypi

DESCRIPTION="Python SDK providing a unified interface across LLM providers"
HOMEPAGE="
	https://docs.mozilla.ai/any-llm/
	https://github.com/mozilla-ai/any-llm
	https://pypi.org/project/any-llm-sdk/
"

SRC_URI+="
	test? ( https://github.com/mozilla-ai/any-llm/archive/refs/tags/${PV}.tar.gz
		-> any-llm-${PV}.gh.tar.gz )
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+ollama bedrock"

BDEPEND+="
	>=dev-python/setuptools-77[${PYTHON_USEDEP}]
	test? (
		>=dev-python/pytest-8[${PYTHON_USEDEP}]
		<dev-python/pytest-10[${PYTHON_USEDEP}]
		>=dev-python/pytest-asyncio-0.26.0[${PYTHON_USEDEP}]
	)
"

PATCHES=(
	"${FILESDIR}/${P}-license-metadata.patch"
)

RDEPEND="
	>=dev-python/anthropic-0.124.0[${PYTHON_USEDEP}]
	<dev-python/anthropic-1[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	>=dev-python/openai-2.18.0[${PYTHON_USEDEP}]
	<dev-python/openai-4[${PYTHON_USEDEP}]
	<dev-python/openresponses-types-3[${PYTHON_USEDEP}]
	>=dev-python/openresponses-types-2.4.0[${PYTHON_USEDEP}]
	<dev-python/pydantic-3[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.0.1[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.5.0[${PYTHON_USEDEP}]
	bedrock? (
		dev-python/boto3[${PYTHON_USEDEP}]
	)
	ollama? (
		>=dev-python/ollama-python-0.6.0[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=( pytest-asyncio )
distutils_enable_tests pytest

python_test() {
	# The sdist omits tests. Run offline units from the matching release tag.
	local tests=( test_batch_types.py test_reasoning_type.py )
	use ollama && tests+=( providers/test_ollama_provider.py )
	local dir="${WORKDIR}/any-llm-${PV}/tests/unit"
	epytest -c /dev/null -o asyncio_default_fixture_loop_scope=function --noconftest "${tests[@]/#/${dir}/}"
}

pkg_postinst() {
	optfeature "Gemini provider support" \
		">=dev-python/google-genai-2.17.0 dev-python/google-cloud-storage"
	optfeature "Vertex AI provider support" \
		">=dev-python/google-genai-1.70.0 dev-python/google-cloud-storage"
	optfeature "any-llm platform telemetry/client support" \
		">=dev-python/any-llm-platform-client-0.3.0 >=dev-python/opentelemetry-exporter-otlp-proto-http-1.30.0 >=dev-python/opentelemetry-sdk-1.30.0"
	optfeature "xAI provider support" ">=dev-python/xai-sdk-1.6.0"
}
