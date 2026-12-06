# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Stefan Miklosovic's Cassandra 5.0.9 release key, listed in
# https://downloads.apache.org/cassandra/KEYS
SEC_KEYS_VALIDPGPKEYS=(
	'7464AAD9068241C50BA6A26232F35CB2F546D93E:smiklosovic:manual'
)

inherit sec-keys

DESCRIPTION="OpenPGP key used to sign Apache Cassandra releases"
HOMEPAGE="https://cassandra.apache.org/_/download.html"
SRC_URI="https://people.apache.org/keys/committer/smiklosovic.asc -> ${P}.asc"
KEYWORDS="~amd64 ~arm64"
