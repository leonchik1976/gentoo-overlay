# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# HashiCorp Security's published release key. Both Vault 2.2.2 and
# Boundary 0.21.3 use signing subkey 374EC75B485913604A831CC7C820C6D5CD27AB87.
SEC_KEYS_VALIDPGPKEYS=(
	'C874011F0AB405110D02105534365D9472D7468F:hashicorp:manual'
)

inherit sec-keys

DESCRIPTION="OpenPGP key used to sign HashiCorp releases"
HOMEPAGE="https://www.hashicorp.com/security"
SRC_URI="https://www.hashicorp.com/.well-known/pgp-key.txt -> ${P}.asc"
KEYWORDS="~amd64 ~arm64"
