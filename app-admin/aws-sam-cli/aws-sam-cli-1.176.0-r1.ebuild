# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="CLI tool to build, test, deploy and manage AWS Serverless applications"
HOMEPAGE="
	https://github.com/aws/aws-sam-cli/
	https://docs.aws.amazon.com/serverless-application-model/
"

LICENSE="Apache-2.0 BSD BSD-2 MIT"
DOCS=( README.md THIRD-PARTY-LICENSES )

SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The PyPI source distribution does not contain the upstream test suite.
RESTRICT="test"

# Upstream requests boto3[crt].  CRT support is intentionally omitted;
# standard botocore HTTP and S3 transfer implementations remain available.
#
# Upstream (1.176.0) pins click-8.1.8, boto3-1.44.5, tomlkit-0.15.1,
# watchdog-4.0.2 and tzlocal-5.4.5, and requires rich>=14.3.3.
# Gentoo patch/minor updates within the bounds below are intentionally
# allowed.  Rich follows upstream's range; sci-ml/ollmcp carries a local
# compatibility patch permitting Rich versions below 15.1.  The SAM resource
# coverage test and boto utilities, S3 uploader and validate tests were
# exercised with cfn-lint 1.64.0 and boto3 1.45.8 on Python 3.12–3.14.
RDEPEND+="
	~dev-python/aws-lambda-builders-1.73.0[${PYTHON_USEDEP}]
	~dev-python/aws-sam-translator-1.118.0[${PYTHON_USEDEP}]
	>=dev-python/boto3-1.44.5[${PYTHON_USEDEP}]
	<dev-python/boto3-1.46[${PYTHON_USEDEP}]
	>=dev-python/boto3-stubs-1.41.0[${PYTHON_USEDEP}]
	>=dev-python/cfn-lint-1.52.0[${PYTHON_USEDEP}]
	<dev-python/cfn-lint-1.65[${PYTHON_USEDEP}]
	>=dev-python/chevron-0.12[${PYTHON_USEDEP}]
	<dev-python/chevron-1[${PYTHON_USEDEP}]
	>=dev-python/click-8.1.8[${PYTHON_USEDEP}]
	<dev-python/click-9[${PYTHON_USEDEP}]
	>=dev-python/dateparser-1.3[${PYTHON_USEDEP}]
	<dev-python/dateparser-2[${PYTHON_USEDEP}]
	>=dev-python/docker-7.1.0[${PYTHON_USEDEP}]
	<dev-python/docker-7.3[${PYTHON_USEDEP}]
	<dev-python/flask-3.2[${PYTHON_USEDEP}]
	>=dev-python/jmespath-1.1.0[${PYTHON_USEDEP}]
	<dev-python/jmespath-1.2[${PYTHON_USEDEP}]
	<dev-python/jsonschema-4.27[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-apigateway[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-cloudformation[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-ecr[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-iam[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-kinesis[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-lambda[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-s3[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-schemas[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-secretsmanager[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-signer[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-sqs[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-stepfunctions[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-sts[${PYTHON_USEDEP}]
	dev-python/mypy-boto3-xray[${PYTHON_USEDEP}]
	>=dev-python/pyopenssl-25.3[${PYTHON_USEDEP}]
	<dev-python/pyopenssl-26.6[${PYTHON_USEDEP}]
	>=dev-python/python-dotenv-1.0[${PYTHON_USEDEP}]
	<dev-python/python-dotenv-1.3[${PYTHON_USEDEP}]
	>=dev-python/pyyaml-6.0[${PYTHON_USEDEP}]
	<dev-python/pyyaml-7[${PYTHON_USEDEP}]
	dev-python/regex[${PYTHON_USEDEP}]
	>=dev-python/requests-2.32.5[${PYTHON_USEDEP}]
	<dev-python/requests-2.35.0[${PYTHON_USEDEP}]
	>=dev-python/rich-14.3.3[${PYTHON_USEDEP}]
	<dev-python/rich-15.1.0[${PYTHON_USEDEP}]
	>=dev-python/ruamel-yaml-0.19.1[${PYTHON_USEDEP}]
	<dev-python/ruamel-yaml-0.20[${PYTHON_USEDEP}]
	>=dev-python/tomlkit-0.15.1[${PYTHON_USEDEP}]
	<dev-python/tomlkit-0.16[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.4.0[${PYTHON_USEDEP}]
	<dev-python/typing-extensions-5[${PYTHON_USEDEP}]
	>=dev-python/tzlocal-5.4.5[${PYTHON_USEDEP}]
	<dev-python/tzlocal-6[${PYTHON_USEDEP}]
	>=dev-python/watchdog-4.0.2[${PYTHON_USEDEP}]
	<dev-python/watchdog-8[${PYTHON_USEDEP}]
	>=dev-util/cookiecutter-2.6[${PYTHON_USEDEP}]
	<dev-util/cookiecutter-2.8[${PYTHON_USEDEP}]
"

# Upstream pins watchdog 4.0.2. Pass recursive by keyword (required since
# 5) and use ** for absolute paths (full_match since 7). Keep the wheel
# requirement aligned with RDEPEND. Tested both inotify observers on Linux
# with watchdog 7.0.0, 7.1.0 and 7.1.1 on Python 3.12 through 3.14.
# SAM PR #9483 permits pyOpenSSL 26.5.1 with cryptography 51, required
# by Autobahn. Keep the OIDC thumbprint dependency in sync with RDEPEND.
PATCHES=(
	"${FILESDIR}/${P}-aws-deps.patch"
	"${FILESDIR}/${P}-watchdog.patch"
	"${FILESDIR}/${P}-pyopenssl.patch"
)

QA_PREBUILT="
	usr/lib/python*/site-packages/samcli/local/rapid/aws-lambda-rie-arm64
	usr/lib/python*/site-packages/samcli/local/rapid/aws-lambda-rie-x86_64
"
