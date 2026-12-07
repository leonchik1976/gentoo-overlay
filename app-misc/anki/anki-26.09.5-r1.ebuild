# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_OPTIONAL=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

# Exact registry dependencies from the release Cargo.lock.
CRATES="
	addr2line@0.24.2
	adler2@2.0.1
	aho-corasick@1.1.3
	ammonia@4.1.4
	android-tzdata@0.1.1
	android_system_properties@0.1.5
	anes@0.1.6
	anstream@0.6.20
	anstyle-parse@0.2.7
	anstyle-query@1.1.4
	anstyle-wincon@3.0.10
	anstyle@1.0.11
	anyhow@1.0.103
	arbitrary@1.4.2
	arrayref@0.3.9
	arrayvec@0.7.6
	assert-json-diff@2.0.2
	async-compression@0.4.30
	async-stream-impl@0.3.6
	async-stream@0.3.6
	async-trait@0.1.89
	atomic-waker@1.1.2
	autocfg@1.5.0
	axum-client-ip@1.1.3
	axum-core@0.5.2
	axum-extra@0.10.1
	axum-macros@0.5.0
	axum@0.8.4
	backtrace@0.3.75
	base64@0.22.1
	base64ct@1.8.0
	bitflags@1.3.2
	bitflags@2.9.3
	blake3@1.8.2
	block-buffer@0.10.4
	block-buffer@0.12.0
	bstr@1.12.0
	bumpalo@3.19.0
	bytes@1.11.1
	camino@1.1.12
	cast@0.3.0
	cc@1.2.34
	cfg-if@1.0.3
	cfg_aliases@0.2.1
	chacha20@0.10.2
	chrono@0.4.41
	ciborium-io@0.2.2
	ciborium-ll@0.2.2
	ciborium@0.2.2
	clap@4.5.46
	clap_builder@4.5.46
	clap_complete@4.5.57
	clap_derive@4.5.45
	clap_lex@0.7.5
	client-ip@0.1.1
	coarsetime@0.1.36
	codespan-reporting@0.11.1
	codespan@0.11.1
	colorchoice@1.0.4
	compression-codecs@0.4.30
	compression-core@0.4.29
	const-oid@0.10.2
	constant_time_eq@0.3.1
	convert_case@0.8.0
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-foundation@0.9.4
	cpufeatures@0.2.17
	cpufeatures@0.3.0
	crc32fast@1.5.0
	criterion-plot@0.5.0
	criterion@0.6.0
	crossbeam-channel@0.5.15
	crossbeam-deque@0.8.6
	crossbeam-epoch@0.9.20
	crossbeam-utils@0.8.21
	crunchy@0.2.4
	crypto-common@0.1.6
	crypto-common@0.2.1
	cssparser@0.37.0
	csv-core@0.1.12
	csv@1.3.1
	darling@0.20.11
	darling_core@0.20.11
	darling_macro@0.20.11
	data-encoding@2.9.0
	deadpool-runtime@0.1.4
	deadpool@0.12.2
	deranged@0.5.2
	derive_arbitrary@1.4.2
	derive_builder@0.20.2
	derive_builder_core@0.20.2
	derive_builder_macro@0.20.2
	difflib@0.4.0
	digest@0.10.7
	digest@0.11.2
	dirs-sys@0.5.0
	dirs@6.0.0
	displaydoc@0.2.5
	dtoa-short@0.3.5
	dtoa@1.0.10
	dunce@1.0.5
	either@1.15.0
	elasticlunr-rs@3.0.2
	embed-resource@3.0.5
	encoding_rs@0.8.35
	env_filter@0.1.3
	env_home@0.1.0
	env_logger@0.11.8
	envy@0.4.2
	equivalent@1.0.2
	errno@0.3.13
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fastrand@2.3.0
	filetime@0.2.26
	fixedbitset@0.5.7
	flate2@1.1.2
	fluent-bundle@0.16.0
	fluent-langneg@0.13.0
	fluent-syntax@0.12.0
	fluent@0.17.0
	fnv@1.0.7
	foldhash@0.1.5
	foreign-types-shared@0.1.1
	foreign-types@0.3.2
	form_urlencoded@1.2.2
	fsevent-sys@4.1.0
	fsrs@6.6.2
	futf@0.1.5
	futures-channel@0.3.31
	futures-core@0.3.31
	futures-executor@0.3.31
	futures-io@0.3.31
	futures-macro@0.3.31
	futures-sink@0.3.31
	futures-task@0.3.31
	futures-util@0.3.31
	futures@0.3.31
	generic-array@0.14.7
	getopts@0.2.24
	getrandom@0.2.16
	getrandom@0.3.3
	getrandom@0.4.2
	gimli@0.31.1
	globset@0.4.16
	h2@0.4.17
	half@2.6.0
	handlebars@6.3.2
	hashbrown@0.15.5
	hashlink@0.10.0
	headers-core@0.3.0
	headers@0.4.1
	heck@0.5.0
	hermit-abi@0.5.2
	hex@0.4.3
	hmac@0.12.1
	html5ever@0.26.0
	html5ever@0.39.0
	htmlescape@0.3.1
	http-body-util@0.1.3
	http-body@1.0.1
	http-range-header@0.4.2
	http@1.3.1
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.11
	hyper-rustls@0.27.7
	hyper-tls@0.6.0
	hyper-util@0.1.16
	hyper@1.7.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.63
	icu_collections@2.0.0
	icu_locale_core@2.0.0
	icu_normalizer@2.0.0
	icu_normalizer_data@2.0.0
	icu_properties@2.0.1
	icu_properties_data@2.0.1
	icu_provider@2.0.0
	id-arena@2.3.0
	id_tree@1.8.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.1
	ignore@0.4.23
	indexmap@2.11.0
	inflections@1.1.1
	inotify-sys@0.1.5
	inotify@0.11.0
	intl-memoizer@0.5.3
	intl_pluralrules@7.0.2
	io-uring@0.7.10
	ipnet@2.11.0
	iri-string@0.7.8
	is_terminal_polyfill@1.70.1
	itertools@0.10.5
	itertools@0.13.0
	itertools@0.14.0
	itertools@0.15.0
	itoa@1.0.15
	jiff-static@0.2.15
	jiff@0.2.15
	jobserver@0.1.34
	js-sys@0.3.77
	junction@1.2.0
	kqueue-sys@1.0.4
	kqueue@1.1.1
	lazy_static@1.5.0
	leb128fmt@0.1.0
	libc@0.2.175
	libredox@0.1.9
	libsqlite3-sys@0.34.0
	libz-rs-sys@0.5.1
	linkify@0.7.0
	linux-raw-sys@0.9.4
	litemap@0.8.0
	lock_api@0.4.13
	log@0.4.27
	lru-slab@0.1.2
	lzma-sys@0.1.20
	mac@0.1.1
	maplit@1.0.2
	markup5ever@0.11.0
	markup5ever@0.39.0
	markup5ever_rcdom@0.2.0
	matchers@0.2.0
	matches@0.1.10
	matchit@0.8.4
	matrixmultiply@0.3.10
	mdbook@0.4.52
	memchr@2.7.5
	mime@0.3.17
	mime_guess@2.0.5
	miniz_oxide@0.8.9
	mio@1.0.4
	multer@3.1.0
	multimap@0.10.1
	native-tls@0.2.14
	ndarray@0.17.2
	new_debug_unreachable@1.0.6
	nom@8.0.0
	normpath@1.3.0
	notify-debouncer-mini@0.6.0
	notify-types@2.0.0
	notify@8.2.0
	nu-ansi-term@0.50.1
	num-complex@0.4.6
	num-conv@0.2.0
	num-format@0.4.4
	num-integer@0.1.46
	num-modular@0.6.1
	num-order@1.2.0
	num-traits@0.2.19
	num_cpus@1.17.0
	num_enum@0.7.4
	num_enum_derive@0.7.4
	object@0.36.7
	once_cell@1.21.3
	once_cell_polyfill@1.70.1
	oorandom@11.1.5
	opener@0.8.2
	openssl-macros@0.1.1
	openssl-probe@0.1.6
	openssl-sys@0.9.116
	openssl@0.10.80
	option-ext@0.2.0
	ordered-float@2.10.1
	parking_lot@0.12.4
	parking_lot_core@0.9.11
	password-hash@0.5.0
	pathdiff@0.2.3
	pbkdf2@0.12.2
	percent-encoding@2.3.2
	permutation@0.4.1
	pest@2.8.1
	pest_derive@2.8.1
	pest_generator@2.8.1
	pest_meta@2.8.1
	petgraph@0.7.1
	phf@0.10.1
	phf@0.11.3
	phf@0.13.1
	phf_codegen@0.10.0
	phf_codegen@0.13.1
	phf_generator@0.10.0
	phf_generator@0.11.3
	phf_generator@0.13.1
	phf_macros@0.11.3
	phf_shared@0.10.0
	phf_shared@0.11.3
	phf_shared@0.13.1
	pin-project-internal@1.1.10
	pin-project-lite@0.2.16
	pin-project@1.1.10
	pin-utils@0.1.0
	pkg-config@0.3.32
	plotters-backend@0.3.7
	plotters-svg@0.3.7
	plotters@0.3.7
	portable-atomic-util@0.2.4
	portable-atomic@1.11.1
	potential_utf@0.1.3
	powerfmt@0.2.0
	ppv-lite86@0.2.21
	precomputed-hash@0.1.1
	prettyplease@0.2.37
	priority-queue@2.7.0
	proc-macro-crate@3.3.0
	proc-macro-hack@0.5.20+deprecated
	proc-macro2@1.0.101
	prost-build@0.13.5
	prost-derive@0.13.5
	prost-reflect@0.14.7
	prost-types@0.13.5
	prost@0.13.5
	pulldown-cmark-escape@0.10.1
	pulldown-cmark-escape@0.11.0
	pulldown-cmark@0.10.3
	pulldown-cmark@0.13.0
	pulldown-cmark@0.8.0
	pyo3-build-config@0.29.0
	pyo3-ffi@0.29.0
	pyo3-macros-backend@0.29.0
	pyo3-macros@0.29.0
	pyo3@0.29.0
	quinn-proto@0.11.16
	quinn-udp@0.5.14
	quinn@0.11.9
	quote@1.0.40
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.1
	rand@0.8.5
	rand@0.9.4
	rand_chacha@0.3.1
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.6.4
	rand_core@0.9.3
	rand_pcg@0.10.2
	rawpointer@0.2.1
	rayon-core@1.13.0
	rayon@1.12.0
	redox_syscall@0.5.17
	redox_users@0.5.2
	regex-automata@0.4.10
	regex-syntax@0.8.6
	regex@1.11.2
	reqwest@0.12.23
	ring@0.17.14
	rusqlite@0.36.0
	rustc-demangle@0.1.26
	rustc-hash@2.1.1
	rustc_version@0.4.1
	rustix@1.0.8
	rustls-native-certs@0.8.1
	rustls-pemfile@2.2.0
	rustls-pki-types@1.12.0
	rustls-webpki@0.103.16
	rustls@0.23.45
	rustversion@1.0.22
	ryu@1.0.20
	same-file@1.0.6
	schannel@0.1.27
	scopeguard@1.2.0
	security-framework-sys@2.14.0
	security-framework@2.11.1
	security-framework@3.3.0
	self_cell@1.2.0
	semver@1.0.26
	serde-aux@4.7.0
	serde-value@0.7.0
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.143
	serde_path_to_error@0.1.17
	serde_repr@0.1.20
	serde_spanned@1.0.0
	serde_tuple@1.1.2
	serde_tuple_macros@1.1.2
	serde_urlencoded@0.7.1
	sha1@0.10.6
	sha2@0.10.9
	sha2@0.11.0
	sharded-slab@0.1.7
	shlex@1.3.0
	signal-hook-registry@1.4.6
	simd-adler32@0.3.7
	siphasher@0.3.11
	siphasher@1.0.1
	slab@0.4.11
	smallvec@1.15.1
	snafu-derive@0.8.8
	snafu-derive@0.9.1
	snafu@0.8.8
	snafu@0.9.1
	snowflake@1.3.0
	socket2@0.6.0
	spin@0.9.9
	stable_deref_trait@1.2.0
	string_cache@0.8.9
	string_cache@0.9.0
	string_cache_codegen@0.5.4
	string_cache_codegen@0.6.1
	strsim@0.11.1
	strum@0.27.2
	strum@0.28.0
	strum_macros@0.27.2
	strum_macros@0.28.0
	subtle@2.6.1
	syn@1.0.109
	syn@2.0.106
	sync_wrapper@1.0.2
	synstructure@0.13.2
	system-configuration-sys@0.6.0
	system-configuration@0.6.1
	tar@0.4.46
	target-lexicon@0.13.5
	tempfile@3.21.0
	tendril@0.4.3
	tendril@0.5.0
	termcolor@1.4.1
	terminal_size@0.4.3
	thiserror-impl@1.0.69
	thiserror-impl@2.0.16
	thiserror@1.0.69
	thiserror@2.0.16
	thread_local@1.1.9
	time-core@0.1.8
	time-macros@0.2.27
	time@0.3.47
	tinystr@0.8.1
	tinytemplate@1.2.1
	tinyvec@1.10.0
	tinyvec_macros@0.1.1
	tokio-macros@2.5.0
	tokio-native-tls@0.3.1
	tokio-rustls@0.26.2
	tokio-tungstenite@0.26.2
	tokio-util@0.7.16
	tokio@1.47.1
	toml@0.5.11
	toml@0.9.5
	toml_datetime@0.6.11
	toml_datetime@0.7.0
	toml_edit@0.22.27
	toml_parser@1.0.2
	toml_writer@1.0.2
	topological-sort@0.2.2
	tower-http@0.6.6
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.2
	tracing-appender@0.2.3
	tracing-attributes@0.1.30
	tracing-core@0.1.34
	tracing-log@0.2.0
	tracing-subscriber@0.3.20
	tracing@0.1.41
	try-lock@0.2.5
	tungstenite@0.26.2
	type-map@0.5.1
	typenum@1.20.0
	ucd-trie@0.1.7
	unic-char-property@0.9.0
	unic-char-range@0.9.0
	unic-common@0.9.0
	unic-langid-impl@0.9.6
	unic-langid-macros-impl@0.9.6
	unic-langid-macros@0.9.6
	unic-langid@0.9.6
	unic-ucd-category@0.9.0
	unic-ucd-version@0.9.0
	unicase@2.6.0
	unicode-ident@1.0.18
	unicode-normalization@0.1.24
	unicode-segmentation@1.12.0
	unicode-width@0.1.14
	unicode-width@0.2.1
	unicode-xid@0.2.6
	untrusted@0.9.0
	url@2.5.7
	utf-8@0.7.6
	utf8_iter@1.0.4
	utf8parse@0.2.2
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	vswhom-sys@0.1.3
	vswhom@0.1.0
	walkdir@2.5.0
	want@0.3.1
	wasi@0.11.1+wasi-snapshot-preview1
	wasi@0.14.3+wasi-0.2.4
	wasip2@1.0.3+wasi-0.2.9
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasix@0.12.21
	wasm-bindgen-backend@0.2.100
	wasm-bindgen-futures@0.4.50
	wasm-bindgen-macro-support@0.2.100
	wasm-bindgen-macro@0.2.100
	wasm-bindgen-shared@0.2.100
	wasm-bindgen@0.2.100
	wasm-encoder@0.244.0
	wasm-metadata@0.244.0
	wasm-streams@0.4.2
	wasmparser@0.244.0
	web-sys@0.3.77
	web-time@1.1.0
	web_atoms@0.2.5
	webpki-roots@1.0.10
	which@8.0.0
	winapi-util@0.1.10
	windows-collections@0.2.0
	windows-core@0.61.2
	windows-future@0.2.1
	windows-implement@0.60.0
	windows-interface@0.59.1
	windows-link@0.1.3
	windows-numerics@0.2.0
	windows-registry@0.5.3
	windows-result@0.3.4
	windows-strings@0.4.2
	windows-sys@0.52.0
	windows-sys@0.59.0
	windows-sys@0.60.2
	windows-targets@0.52.6
	windows-targets@0.53.3
	windows-threading@0.1.0
	windows@0.61.3
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_gnullvm@0.53.0
	windows_aarch64_msvc@0.52.6
	windows_aarch64_msvc@0.53.0
	windows_i686_gnu@0.52.6
	windows_i686_gnu@0.53.0
	windows_i686_gnullvm@0.52.6
	windows_i686_gnullvm@0.53.0
	windows_i686_msvc@0.52.6
	windows_i686_msvc@0.53.0
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnu@0.53.0
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_gnullvm@0.53.0
	windows_x86_64_msvc@0.52.6
	windows_x86_64_msvc@0.53.0
	winnow@0.7.13
	winreg@0.55.0
	winsafe@0.0.19
	wiremock@0.6.5
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.45.0
	wit-bindgen@0.51.0
	wit-bindgen@0.57.1
	wit-component@0.244.0
	wit-parser@0.244.0
	writeable@0.6.1
	xattr@1.5.1
	xml5ever@0.17.0
	xz2@0.1.7
	yoke-derive@0.8.0
	yoke@0.8.0
	zerocopy-derive@0.8.26
	zerocopy@0.8.26
	zerofrom-derive@0.1.6
	zerofrom@0.1.6
	zeroize@1.8.1
	zerotrie@0.2.2
	zerovec-derive@0.11.1
	zerovec@0.11.4
	zip@4.6.0
	zlib-rs@0.5.1
	zopfli@0.8.2
	zstd-safe@7.2.4
	zstd-sys@2.0.15+zstd.1.5.7
	zstd@0.13.3
"

declare -A GIT_CRATES=(
	[linkcheck]='https://github.com/ankitects/linkcheck;2c7c081b148f8c1053df33768bc99f05311cb9a0;linkcheck-%commit%'
	[percent-encoding-iri]='https://github.com/ankitects/rust-url;bb930b8d089f4d30d7d19c12e54e66191de47b88;rust-url-%commit%/percent_encoding'
)
RUST_MIN_VER="1.97.1"
YARN_VERSION="4.11.0"

inherit anki-npm-deps-26.09.5 cargo desktop distutils-r1 edo greadme multiprocessing ninja-utils \
	optfeature toolchain-funcs xdg-utils

DESCRIPTION="Smart spaced repetition flashcard program"
HOMEPAGE="https://apps.ankiweb.net/"

declare -A COMMITS=(
	[anki]="c2d0ab093763cc00321732deca7725adb645b832"
	[ftl-core]="b59e72c0362d39e16d7dd73dc96f060a8794f33d"
	[ftl-desktop]="1ad6444c42ca022fbf848c667c995b96a5148fa7"
)
SRC_URI="${CARGO_CRATE_URIS}
	https://github.com/ankitects/anki/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	https://github.com/ankitects/anki-core-i18n/archive/${COMMITS[ftl-core]}.tar.gz
	-> anki-core-i18n-${COMMITS[ftl-core]}.gh.tar.gz
	https://github.com/ankitects/anki-desktop-ftl/archive/${COMMITS[ftl-desktop]}.tar.gz
	-> anki-desktop-ftl-${COMMITS[ftl-desktop]}.gh.tar.gz
	gui? (
		https://registry.npmjs.org/@yarnpkg/cli-dist/-/cli-dist-${YARN_VERSION}.tgz
		-> anki-yarn-${YARN_VERSION}.tgz
	)
"
anki_npm_add_src_uri

# How to get an up-to-date summary of runtime JS libs' licenses:
# ./node_modules/.bin/license-checker-rseidelsohn --production --excludePackages anki --summary
LICENSE="
	AGPL-3+ BSD public-domain 0BSD BlueOak-1.0.0 ISC PSF-2
	gui? ( CC0-1.0 CC-BY-3.0 CC-BY-4.0 )
"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 CC0-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 Unlicense ZLIB
"
# ring crate
LICENSE+=" openssl"
SLOT="0"
KEYWORDS="~arm64"

IUSE="+gui"
REQUIRED_USE="
	gui? ( ${PYTHON_REQUIRED_USE} )
"
RESTRICT="!gui? ( test ) !test? ( test )"

# Dependencies:
# Python: pylib/pyproject.toml and qt/pyproject.toml.
# Qt: qt/{aqt/{sound.py,qt/*.py},tools/build_ui.py}
# app-misc/certificates: The rust backend library is built against
# rustls-native-certs to use the native certificate store.
# No ${PYTHON_DEPS} in DEPEND despite external module because it doesn't link
# against libpython

DEPEND="
	>=app-arch/zstd-1.5.5:=
	dev-db/sqlite:3
"
GUI_RDEPEND="
	${PYTHON_DEPS}
	dev-qt/qtsvg:6
	$(python_gen_cond_dep '
		>=dev-python/asgiref-3.2[${PYTHON_USEDEP}]
		dev-python/beautifulsoup4[${PYTHON_USEDEP}]
		dev-python/distro[${PYTHON_USEDEP}]
		dev-python/decorator[${PYTHON_USEDEP}]
		dev-python/flask[${PYTHON_USEDEP}]
		>=dev-python/truststore-0.10.4[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/pysocks[${PYTHON_USEDEP}]
		dev-python/typing-extensions[${PYTHON_USEDEP}]
		dev-python/jsonschema[${PYTHON_USEDEP}]
		dev-python/markdown[${PYTHON_USEDEP}]
		>=dev-python/protobuf-6[${PYTHON_USEDEP}]
		<dev-python/protobuf-8[${PYTHON_USEDEP}]
		>=dev-python/pyqt6-6.6.1[gui,network,opengl,quick,webchannel,widgets,${PYTHON_USEDEP}]
		>=dev-python/pyqt6-sip-13.6.0[${PYTHON_USEDEP}]
		>=dev-python/pyqt6-webengine-6.6.0[widgets,${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/send2trash[${PYTHON_USEDEP}]
		>=dev-python/waitress-2.0.0[${PYTHON_USEDEP}]
	')
"
RDEPEND="
	${DEPEND}
	app-misc/ca-certificates
	gui? ( ${GUI_RDEPEND} )
"
IDEPEND="
	gui? (
		dev-util/desktop-file-utils
		x11-misc/shared-mime-info
	)
"
BDEPEND+="
	>=app-arch/zstd-1.5.5:=
	dev-libs/protobuf[protoc(+)]
	virtual/pkgconfig
	gui? (
		${DISTUTILS_DEPS}
		${PYTHON_DEPS}
		app-alternatives/ninja
		>=net-libs/nodejs-22.17.0[npm]
		$(python_gen_cond_dep 'dev-python/pyqt6[${PYTHON_USEDEP}]')
	)
	test? (
		${RDEPEND}
		app-text/dvipng
		app-text/texlive
		dev-libs/openssl
		dev-util/cargo-nextest
		$(python_gen_cond_dep 'dev-python/mock[${PYTHON_USEDEP}]')
	)
"

EPYTEST_PLUGINS=( pytest-mock )
# These exercise upstream's standalone installer, bundled uv and pinned
# Python 3.13 support archives; Gentoo installs wheels with system Python.
EPYTEST_IGNORE=( qt/tests/test_installer.py )
distutils_enable_tests pytest

PATCHES=(
	"${FILESDIR}"/${P}-no-auto-update.patch
	"${FILESDIR}"/anki-25.09.2-no-yarn-install.patch
	"${FILESDIR}"/24.04.1/remove-mypy-protobuf.patch
	"${FILESDIR}"/anki-26.09.3-no-protobuf-stubs.patch
	"${FILESDIR}"/23.12.1/ninja-rules-for-cargo.patch
)

QA_FLAGS_IGNORED="usr/bin/anki-sync-server
	usr/lib/python.*/site-packages/anki/_rsbridge.so"

pkg_setup() {
	export PROTOC_BINARY="${BROOT}"/usr/bin/protoc
	export LIBSQLITE3_SYS_USE_PKG_CONFIG=1
	export ZSTD_SYS_USE_PKG_CONFIG=1
	rust_pkg_setup
	use gui && python-single-r1_pkg_setup
}

python_prepare_all() {
	# Expected files and directories
	mkdir .git out/env || die
	mkdir -p out/pyenv/bin || die

	# Not running the black formatter on generated files saves a dependency
	sed '/subprocess/d' -i pylib/tools/hookslib.py || die

	# Fix hardcoded runner location
	export CARGO_TARGET_DIR="${S}"/out/rust
	cbuild_dir="$(CHOST=${CBUILD:-${CHOST}} cargo_target_dir)"
	sed "s,rust/release,${cbuild_dir##*out/}," \
		-i build/ninja_gen/src/render.rs || die
	# Separate src_configure from runner build
	sed '/ConfigureBuild/d' -i build/ninja_gen/src/build.rs || die
	distutils-r1_python_prepare_all
}

python_prepare() {
	ln -s "${PYTHON}" out/pyenv/bin/python || die
}

src_unpack() {
	# Keep npm tarballs intact for the offline Yarn hook rather than merging
	# hundreds of unrelated package/ trees in WORKDIR.
	mkdir -p "${ECARGO_VENDOR}" "${S}" || die
	unpack "${P}.gh.tar.gz" \
		"anki-core-i18n-${COMMITS[ftl-core]}.gh.tar.gz" \
		"anki-desktop-ftl-${COMMITS[ftl-desktop]}.gh.tar.gz" \
		linkcheck-2c7c081b148f8c1053df33768bc99f05311cb9a0.gh.tar.gz \
		rust-url-bb930b8d089f4d30d7d19c12e54e66191de47b88.gh.tar.gz
	cargo_crate_unpack
	cargo_gen_config
	if use gui; then
		mkdir "${WORKDIR}/yarn-cli" || die
		pushd "${WORKDIR}/yarn-cli" >/dev/null || die
		unpack "anki-yarn-${YARN_VERSION}.tgz"
		popd >/dev/null || die
	fi
}

src_prepare() {
	default
	rm -r ftl/{core,qt}-repo || die
	ln -s "${WORKDIR}"/anki-core-i18n-${COMMITS[ftl-core]} ftl/core-repo || die
	ln -s "${WORKDIR}"/anki-desktop-ftl-${COMMITS[ftl-desktop]} ftl/qt-repo || die

	mkdir out || die
	echo -e "${COMMITS[anki]:0:8}" > out/buildhash || die

	# None of our ninja implementations are n2
	sed 's/which::which("n2").*/false,/' -i build/ninja_gen/src/build.rs || die

	use gui && distutils-r1_src_prepare
}

_cbuild_cargo_build() {
	CHOST=${CBUILD:-${CHOST}} cargo_src_compile "${@}"
}

python_configure_all() {
	cp "${FILESDIR}/anki-yarn-offline.cjs" offline-plugin.cjs || die
	cat >> .yarnrc.yml <<-EOF || die
		enableNetwork: false
		enableGlobalCache: false
		plugins:
		  - path: ./offline-plugin.cjs
		    spec: portage-offline
	EOF
	local -x ANKI_NPM_DISTDIR="${DISTDIR}"
	local -x YARN_ENABLE_NETWORK=0 YARN_ENABLE_GLOBAL_CACHE=0
	local -x YARN_GLOBAL_FOLDER="${T}/yarn-global"
	node "${WORKDIR}/yarn-cli/package/bin/yarn.js" install \
		--immutable --mode=skip-build || die
	mv node_modules out/ || die
	ln -s out/node_modules node_modules || die

	tc-env_build _cbuild_cargo_build -p configure

	local -x NODE_BINARY="${BROOT}"/usr/bin/node \
	YARN_BINARY="${WORKDIR}/yarn-cli/package/bin/yarn.js" \
	UV_BINARY="${BROOT}"/bin/true \
	OFFLINE_BUILD=1
	if ! use debug; then
		if tc-is-lto; then
			local -x RELEASE=2
		else
			local -x RELEASE=1
		fi
	fi
	cargo_env edo "${cbuild_dir}"/configure
	unset cbuild_dir
}

src_configure() {
	cargo_gen_config
	cargo_src_configure
	use gui && distutils-r1_src_configure
}

python_compile() {
	tc-env_build _cbuild_cargo_build -p runner
	# Generate aliases before parallel esbuild jobs read ts/tsconfig.json.
	pushd ts > /dev/null || die
	edo node ../out/node_modules/@sveltejs/kit/svelte-kit.js sync
	popd > /dev/null || die
	cargo_env eninja -f out/build.ninja pylib qt
	local wheel_arch
	case ${CHOST} in
		x86_64-*) wheel_arch=x86_64 ;;
		aarch64-*) wheel_arch=aarch64 ;;
		*) die "Unsupported wheel architecture: ${CHOST}" ;;
	esac
	declare -A wheel_tags=(
		[pylib]="cp310-abi3-linux_${wheel_arch}"
		[qt]="py3-none-any"
	)
	local dir
	for dir in ${!wheel_tags[@]}; do
		pushd ${dir} > /dev/null || die
		local -x ANKI_WHEEL_TAG=${wheel_tags[${dir}]}
		distutils-r1_python_compile
		popd || die
	done
}

src_compile() {
	if use gui; then
		distutils-r1_src_compile
	else
		cargo_src_compile -p anki-sync-server
	fi
}

python_test() {
	epytest qt
	epytest pylib
}

python_test_all() {
	local -x NEXTEST_TEST_THREADS="$(get_makeopts_jobs)"
	edo "${CARGO}" nextest run $(usev !debug '--release') \
			--color always \
			--all-features \
			--tests \
			--no-fail-fast
	eninja -f out/build.ninja check_vitest
}

src_test() {
	local -x ANKI_TEST_MODE=1
	distutils-r1_src_test
}

python_install_all() {
	pushd "qt/installer/linux-template/{{ cookiecutter.format }}/{{ cookiecutter.app_name }}" > /dev/null || die
	doman anki.1
	doicon anki.{png,xpm}
	domenu anki.desktop
	insinto /usr/share/mime/packages
	doins anki.xml
	popd || die
	distutils-r1_python_install_all
}

src_install() {
	greadme_stdin <<- EOF
	Anki's user manual is located online at https://docs.ankiweb.net/
	Anki's add-on developer manual is located online at https://addon-docs.ankiweb.net/
	EOF

	if use gui; then
		distutils-r1_src_install
	else
		cargo_src_install --path rslib/sync
	fi
}

pkg_postinst() {
	greadme_pkg_postinst
	if use gui; then
		xdg_desktop_database_update
		xdg_mimeinfo_database_update
		optfeature "LaTeX in cards" "app-text/texlive[extra] app-text/dvipng"
		optfeature "sound support" media-video/mpv media-video/mplayer
		optfeature "recording support" "media-sound/lame[frontend] dev-python/pyqt6[multimedia]"
		optfeature "Vulkan driver" "media-libs/vulkan-loader dev-qt/qtbase:6[vulkan]
			dev-qt/qtdeclarative:6[vulkan] dev-qt/qtwebengine:6[vulkan]"

		einfo "You can customize the LaTeX header for your cards to fit your needs:"
		einfo "Notes > Manage Note Types > [select a note type] > Options"
	fi
}

pkg_postrm() {
	if use gui; then
		xdg_desktop_database_update
		xdg_mimeinfo_database_update
	fi
}
