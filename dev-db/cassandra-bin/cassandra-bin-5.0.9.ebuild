# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# bin/cqlsh (this exact release) accepts Python 3.8-3.13; cqlsh.py's
# own top-level check hard-exits for >= 3.14 (confirmed by reading
# both bin/cqlsh and bin/cqlsh.py directly). Of that range, only
# python3_12 and python3_13 are still live implementations in the
# current python-utils-r1.eclass -- older ones are historical and no
# longer selectable; verified against the eclass, not assumed.
#
# python-r1 (RDEPEND-only; no per-implementation build/install work
# happens here, so no pkg_setup or python_foreach_impl is needed --
# python-r1 doesn't even export pkg_setup, unlike python-single-r1):
# bin/cqlsh isn't pinned to one interpreter chosen at this package's
# own build time, it discovers a supported one itself at real runtime
# (see src_install), so PYTHON_TARGETS' "possibly several enabled at
# once" model fits this "just tell Portage the real requirement"
# use better than python-single-r1's "exactly one" model.
PYTHON_COMPAT=( python3_12 python3_13 )

inherit python-r1 systemd verify-sig

DESCRIPTION="Highly scalable, eventually consistent, distributed NoSQL database"
HOMEPAGE="https://cassandra.apache.org/"
MY_DISTFILE="apache-${PN%-bin}-${PV}-bin.tar.gz"
SRC_URI="
	https://downloads.apache.org/cassandra/${PV}/${MY_DISTFILE} -> ${P}.tar.gz
	verify-sig? (
		https://archive.apache.org/dist/cassandra/${PV}/${MY_DISTFILE}.asc
			-> ${P}.tar.gz.asc
	)
"

S="${WORKDIR}/apache-cassandra-${PV}"

# PARTIAL LICENSE AUDIT: only Cassandra's own LICENSE.txt and the
# ~20 (of ~85) bundled lib/*.jar dependencies that embed their own
# META-INF/LICENSE were checked (see LICENSE= below); the remaining
# ~65 jars were not individually verified against their own upstream
# projects. Not a complete audit of every bundled component.
#
# Cassandra's own Ant/Maven-based source build resolves ~80 direct
# (and many more transitive) Java dependencies from Maven Central at
# build time via generated POM files (.build/cassandra-deps-template.xml,
# .build/cassandra-build-deps-template.xml processed through the
# "write-poms" Ant target), with no offline/vendored fallback and no
# equivalent set of dev-java/* packages available in ::gentoo. A fully
# offline source build is not practical to maintain here, so this
# package uses Apache's own official prebuilt binary distribution
# instead, which is signed and checksummed by the Cassandra project
# like the source tarball.
# Cassandra itself (LICENSE.txt/NOTICE.txt at the archive root) is
# Apache-2.0. This is a binary bundle of ~85 third-party lib/*.jar
# dependencies, most of which do not embed their own license text in
# this exact archive (no separate licenses/ directory or per-jar
# NOTICE is shipped) -- individually verifying each against its own
# upstream project is impractical here and was not done for all of
# them. Of the ~20 jars that DO embed a META-INF/LICENSE(.txt),
# inspected directly: jcl-over-slf4j/log4j-over-slf4j/slf4j-api are
# MIT (QOS.ch's own bundled license text, not inferred); jna and
# jna-platform embed "SPDX-License-Identifier: Apache-2.0 OR
# LGPL-2.1" (dual-licensed; Apache-2.0 is a compliant choice under
# that OR, so no separate LGPL-2.1 entry is added); every other
# jar with an embedded license text (apache-cassandra itself,
# caffeine, cassandra-driver-core, commons-cli, commons-lang3,
# commons-math3, guava, the jackson-* jars, lucene-*) is Apache-2.0.
# The remaining ~60 undocumented-in-archive jars are not reflected
# below as a remaining, disclosed gap rather than a guess.
LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

ACCT_DEPEND="
	acct-group/cassandra
	acct-user/cassandra
"
# The Cassandra daemon itself (bin/cassandra, launched by the systemd
# unit) is pure JVM and needs no Python; bin/cqlsh does, at runtime
# only (see the comment above), so PYTHON_DEPS is RDEPEND-only -- no
# build-time Python dependency applies here, so it's kept out of
# BDEPEND entirely.
RDEPEND="
	${ACCT_DEPEND}
	${PYTHON_DEPS}
	|| ( virtual/jre:17 virtual/jre:11 )
"
BDEPEND+=" verify-sig? ( sec-keys/openpgp-keys-apache-cassandra )"
VERIFY_SIG_OPENPGP_KEY_PATH=/usr/share/openpgp-keys/apache-cassandra.asc

# pkgcheck's RequiredUseDefaults finding for this is expected and
# accepted: the current profile tree's own PYTHON_TARGETS default
# (base/make.defaults: "python3_14", confirmed directly) is exactly
# the version cqlsh.py rejects, so no supported flag can default on
# without silently reproducing this package's original bug.
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RESTRICT="strip"
case ${ARCH} in
	amd64)
		# The only native file that survives src_install's sigar-bin
		# trim below; a genuine prebuilt library, not built by this
		# ebuild. Nothing under lib/ needs this on arm64 (all jars).
		QA_PREBUILT="opt/${PN%-bin}/lib/sigar-bin/libsigar-amd64-linux.so"
		;;
esac

src_install() {
	local dest="/opt/${PN%-bin}"
	local ddest="${ED}/${dest#/}"

	# The shipped cassandra.yaml comments out
	# data_file_directories/commitlog_directory/saved_caches_directory/
	# hints_directory entirely (using /var/lib/cassandra/* only as
	# example text), so Cassandra falls back to its own internal
	# default of data/* relative to its install directory -- which is
	# read-only under this ebuild's layout. Confirmed by an actual
	# failed start: "FSWriteError: ... $CASSANDRA_HOME/data:
	# Read-only file system". Activate the exact paths this ebuild
	# actually keepdir's/owns below instead.
	cp -r conf "${T}"/conf || die
	sed -i \
		-e 's|^# hints_directory: /var/lib/cassandra/hints$|hints_directory: /var/lib/cassandra/hints|' \
		-e 's|^# data_file_directories:$|data_file_directories:|' \
		-e 's|^#     - /var/lib/cassandra/data$|    - /var/lib/cassandra/data|' \
		-e 's|^# commitlog_directory: /var/lib/cassandra/commitlog$|commitlog_directory: /var/lib/cassandra/commitlog|' \
		-e 's|^# saved_caches_directory: /var/lib/cassandra/saved_caches$|saved_caches_directory: /var/lib/cassandra/saved_caches|' \
		"${T}"/conf/cassandra.yaml || die
	insinto /etc/cassandra
	doins -r "${T}"/conf/.

	dodir "${dest}"
	# Configuration moves to /etc/cassandra (a symlink below);
	# everything else (bin/, lib/, tools/, doc/, pylib/) is
	# installed as shipped by upstream.
	cp -r bin lib tools doc pylib "${ddest}"/ || die
	dosym -r /etc/cassandra "${dest}"/conf

	# bin/cqlsh's own interpreter loop only tries generic "python3"
	# and "python" (confirmed by reading bin/cqlsh), so it fails on a
	# host where those resolve to an unsupported version (e.g. a
	# system default of Python 3.14, rejected by cqlsh.py's own
	# version check) even with a supported interpreter installed
	# alongside it. Try named, unqualified command names first --
	# resolved via PATH at actual cqlsh runtime on whatever machine
	# this runs on, not a path baked in at this package's own build
	# time -- newest supported first, falling back to upstream's
	# original python3/python. CQLSH_PYTHON and --python, handled
	# earlier in the script, still take priority over all of this.
	# grep first and die loudly rather than silently ship an
	# unmodified, still-broken loop after a future cqlsh rewrite.
	grep -q '^    for interpreter in python3 python; do$' "${ddest}"/bin/cqlsh \
		|| die "bin/cqlsh's default interpreter loop text not found -- update this sed"
	sed -i \
		-e 's|^    for interpreter in python3 python; do$|    for interpreter in python3.13 python3.12 python3 python; do|' \
		"${ddest}"/bin/cqlsh || die

	# lib/sigar-bin/ ships ~20 prebuilt native SIGAR (System
	# Information Gatherer And Reporter) libraries, one per historical
	# OS/arch SIGAR 1.6.4 (bundled by this release) supported --
	# confirmed by listing this exact distfile's own lib/sigar-bin/.
	# None is for aarch64/arm64: SIGAR 1.6.4 never had an ARM64 build.
	# Cassandra's own SigarLibrary treats a missing/inapplicable native
	# library as optional, not a startup requirement -- confirmed by
	# actual starts on both architectures against images built with
	# this exact case statement: on arm64 (sigar-bin absent) it logs
	# "Could not initialize SIGAR library" at INFO and the node still
	# reaches normal CQL-ready state; on amd64 (only
	# libsigar-amd64-linux.so present) it initializes for real,
	# evidenced by its own resource-limit/swap check actually running
	# (logged as a WARN about the *host's* swap being enabled, not a
	# SIGAR failure). A real CQL create/write/read round-trip succeeded
	# on both.
	case ${ARCH} in
		amd64)
			# Keep only the one file that can ever load on this
			# profile; the other ~19 can never execute here and would
			# otherwise sit in the image purely as dead weight.
			find "${ddest}"/lib/sigar-bin -mindepth 1 \
				! -name libsigar-amd64-linux.so -delete || die
			;;
		arm64)
			# No file in this directory can ever load here at all.
			rm -r "${ddest}"/lib/sigar-bin || die
			;;
	esac

	# bin/cassandra.in.sh hardcodes cassandra_storagedir="$CASSANDRA_HOME/data"
	# unconditionally (no environment-variable override exists for
	# it), and this becomes -Dcassandra.storagedir on the JVM command
	# line, which takes precedence over the cassandra.yaml keys
	# uncommented above for at least some of Cassandra's own startup
	# directory creation -- confirmed by an actual failed start that
	# still wrote to $CASSANDRA_HOME/data/commitlog (read-only)
	# despite commitlog_directory being correctly set in the deployed
	# cassandra.yaml. Point this at the same /var/lib/cassandra tree
	# instead, matching the keepdir layout below (commitlog/data/etc.
	# become direct children of it, exactly as cassandra.yaml already
	# specifies).
	sed -i \
		-e 's|^cassandra_storagedir="\$CASSANDRA_HOME/data"$|cassandra_storagedir="/var/lib/cassandra"|' \
		"${ddest}"/bin/cassandra.in.sh || die

	dodoc CHANGES.txt NEWS.txt
	dodoc -r doc/cql3

	systemd_newunit "${FILESDIR}"/cassandra.service cassandra.service

	keepdir /var/lib/cassandra/data /var/lib/cassandra/commitlog
	keepdir /var/lib/cassandra/saved_caches /var/lib/cassandra/hints
	keepdir /var/log/cassandra
	fowners -R cassandra:cassandra /var/lib/cassandra /var/log/cassandra
}
