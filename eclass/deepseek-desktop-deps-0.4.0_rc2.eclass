# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: deepseek-desktop-deps-0.4.0_rc2.eclass
# @MAINTAINER:
# Leonid Kopylov <leonchik1976@gmail.com>
# @SUPPORTED_EAPIS: 8
# @BLURB: Locked Desktop tools and primary runtime for DeepSeek Harness

SRC_URI+="
	https://registry.npmjs.org/lazy-val/-/lazy-val-1.0.5.tgz -> dsh-desktop-036b11d37ded-lazy-val-1.0.5.tgz
	https://registry.npmjs.org/lodash.escaperegexp/-/lodash.escaperegexp-4.1.2.tgz -> dsh-desktop-039bff29fe02-lodash.escaperegexp-4.1.2.tgz
	https://registry.npmjs.org/electron-updater/-/electron-updater-6.8.9.tgz -> dsh-desktop-03e475d8cfa5-electron-updater-6.8.9.tgz
	https://registry.npmjs.org/@types/yauzl/-/yauzl-2.10.3.tgz -> dsh-desktop-1e462e73ecbe-yauzl-2.10.3.tgz
	https://registry.npmjs.org/semver/-/semver-7.7.4.tgz -> dsh-desktop-2bb632ea2c11-semver-7.7.4.tgz
	https://registry.npmjs.org/end-of-stream/-/end-of-stream-1.4.5.tgz -> dsh-desktop-2c3302b2b855-end-of-stream-1.4.5.tgz
	https://registry.npmjs.org/react-dom/-/react-dom-19.3.1.tgz -> dsh-desktop-3382cd8a2056-react-dom-19.3.1.tgz
	https://registry.npmjs.org/buffer-crc32/-/buffer-crc32-0.2.13.tgz -> dsh-desktop-43aa3275edb6-buffer-crc32-0.2.13.tgz
	https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.3.tgz -> dsh-desktop-43c8ef7e29fe-js-yaml-4.3.3.tgz
	https://registry.npmjs.org/get-stream/-/get-stream-5.2.0.tgz -> dsh-desktop-4534b67d5629-get-stream-5.2.0.tgz
	https://registry.npmjs.org/extract-zip/-/extract-zip-2.0.1.tgz -> dsh-desktop-4dc95e45acac-extract-zip-2.0.1.tgz
	https://registry.npmjs.org/sax/-/sax-1.8.1.tgz -> dsh-desktop-4f20513f5730-sax-1.8.1.tgz
	https://registry.npmjs.org/pump/-/pump-3.0.4.tgz -> dsh-desktop-4f2fa7529a54-pump-3.0.4.tgz
	https://registry.npmjs.org/pnpm/-/pnpm-11.28.5.tgz -> dsh-desktop-4faa42f659ab-pnpm-11.28.5.tgz
	https://registry.npmjs.org/once/-/once-1.4.0.tgz -> dsh-desktop-523e7684a4db-once-1.4.0.tgz
	https://registry.npmjs.org/wrappy/-/wrappy-1.0.2.tgz -> dsh-desktop-5e653f0a9f5f-wrappy-1.0.2.tgz
	https://registry.npmjs.org/papaparse/-/papaparse-5.5.3.tgz -> dsh-desktop-6a5da4cfc0f7-papaparse-5.5.3.tgz
	https://registry.npmjs.org/jsonfile/-/jsonfile-6.2.1.tgz -> dsh-desktop-7398bbc018ea-jsonfile-6.2.1.tgz
	https://registry.npmjs.org/scheduler/-/scheduler-0.28.0.tgz -> dsh-desktop-77726ce0a3fa-scheduler-0.28.0.tgz
	https://registry.npmjs.org/debug/-/debug-4.4.3.tgz -> dsh-desktop-7b09c49ed17c-debug-4.4.3.tgz
	https://registry.npmjs.org/@types/node/-/node-26.6.12.tgz -> dsh-desktop-7c45f6b5b303-node-26.6.12.tgz
	https://registry.npmjs.org/ms/-/ms-2.1.3.tgz -> dsh-desktop-7f1f90487982-ms-2.1.3.tgz
	https://registry.npmjs.org/undici-types/-/undici-types-8.9.0.tgz -> dsh-desktop-80b620bcc417-undici-types-8.9.0.tgz
	https://registry.npmjs.org/react/-/react-19.3.1.tgz -> dsh-desktop-8e8e22a1e1a4-react-19.3.1.tgz
	https://registry.npmjs.org/pend/-/pend-1.2.0.tgz -> dsh-desktop-922e227c50a8-pend-1.2.0.tgz
	https://registry.npmjs.org/semver/-/semver-7.8.5.tgz -> dsh-desktop-98048b77ecad-semver-7.8.5.tgz
	https://registry.npmjs.org/graceful-fs/-/graceful-fs-4.2.12.tgz -> dsh-desktop-9b0af72c0ea7-graceful-fs-4.2.12.tgz
	https://registry.npmjs.org/zod/-/zod-4.6.6.tgz -> dsh-desktop-9fe987f2d6e8-zod-4.6.6.tgz
	https://registry.npmjs.org/builder-util-runtime/-/builder-util-runtime-9.7.0.tgz -> dsh-desktop-b0273d3e7c2f-builder-util-runtime-9.7.0.tgz
	https://registry.npmjs.org/universalify/-/universalify-2.0.1.tgz -> dsh-desktop-b44a4931ff33-universalify-2.0.1.tgz
	https://registry.npmjs.org/ws/-/ws-8.21.3.tgz -> dsh-desktop-bd7b84adc6a2-ws-8.21.3.tgz
	https://registry.npmjs.org/fd-slicer/-/fd-slicer-1.1.0.tgz -> dsh-desktop-cbce076c0b02-fd-slicer-1.1.0.tgz
	https://registry.npmjs.org/tiny-typed-emitter/-/tiny-typed-emitter-2.1.0.tgz -> dsh-desktop-d213dede76ce-tiny-typed-emitter-2.1.0.tgz
	https://registry.npmjs.org/mime/-/mime-4.1.1.tgz -> dsh-desktop-d3e86bc99a41-mime-4.1.1.tgz
	https://registry.npmjs.org/lodash.isequal/-/lodash.isequal-4.5.0.tgz -> dsh-desktop-df55628e0d5e-lodash.isequal-4.5.0.tgz
	https://registry.npmjs.org/yauzl/-/yauzl-2.10.0.tgz -> dsh-desktop-df8328d0c6fd-yauzl-2.10.0.tgz
	https://registry.npmjs.org/fs-extra/-/fs-extra-10.1.0.tgz -> dsh-desktop-e6c2c373f12a-fs-extra-10.1.0.tgz
	https://registry.npmjs.org/clsx/-/clsx-2.1.1.tgz -> dsh-desktop-e837cd222c72-clsx-2.1.1.tgz
	https://registry.npmjs.org/argparse/-/argparse-2.0.1.tgz -> dsh-desktop-ed4cfbf2dd38-argparse-2.0.1.tgz
	https://registry.npmjs.org/@earendil-works/pi-ai/-/pi-ai-1.11.0.tgz -> dsh-desktop-pi-ai-1.11.0.tgz
	https://registry.npmjs.org/@earendil-works/pi-schema/-/pi-schema-1.11.0.tgz -> dsh-desktop-pi-schema-1.11.0.tgz
	https://registry.npmjs.org/@earendil-works/pi-telemetry/-/pi-telemetry-1.11.0.tgz -> dsh-desktop-pi-telemetry-1.11.0.tgz
	https://files.pythonhosted.org/packages/c1/8b/5fe2cc11fee489817272089c4203e679c63b570a5aaeb18d852ae3cbba6a/et_xmlfile-2.0.0-py3-none-any.whl
	https://files.pythonhosted.org/packages/c0/da/977ded879c29cbd04de313843e76868e6e13408a94ed6b987245dc7c8506/openpyxl-3.1.5-py2.py3-none-any.whl
	https://files.pythonhosted.org/packages/3f/4b/77e8ad4ac42c9d93600f40541a50e9feb3a61d2bbee2d76f659346072051/pypdf-6.21.4-py3-none-any.whl
	https://files.pythonhosted.org/packages/ec/57/56b9bcc3c9c6a792fcbaf139543cee77261f3651ca9da0c93f5c1221264b/python_dateutil-2.9.0.post0-py2.py3-none-any.whl
	https://files.pythonhosted.org/packages/d0/00/1e03a4989fa5795da308cd774f05b704ace555a70f9bf9d3be057b680bcf/python_docx-1.2.0-py3-none-any.whl
	https://files.pythonhosted.org/packages/d9/4f/00be2196329ebbff56ce564aa94efb0fbc828d00de250b1980de1a34ab49/python_pptx-1.0.2-py3-none-any.whl
	https://files.pythonhosted.org/packages/b7/ce/149a00dd41f10bc29e5921b496af8b574d8413afcd5e30dfa0ed46c2cc5e/six-1.17.0-py2.py3-none-any.whl
	https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl
	https://files.pythonhosted.org/packages/5c/23/c7abc0ca0a1526a0774eca151daeb8de62ec457e77262b66b359c3c7679e/tzdata-2025.2-py2.py3-none-any.whl
	https://files.pythonhosted.org/packages/3a/0c/3662f4a66880196a590b202f0db82d919dd2f89e99a27fadef91c4a33d41/xlsxwriter-3.2.9-py3-none-any.whl
	amd64? (
		https://github.com/astral-sh/python-build-standalone/releases/download/20260901/cpython-3.12.14%2B20260901-x86_64-unknown-linux-gnu-install_only_stripped.tar.gz -> cpython-3.12.14+20260901-x86_64-unknown-linux-gnu-install_only_stripped.tar.gz
		https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.28.2.tgz -> dsh-desktop-7625c9d2ed9c-linux-x64-0.28.2.tgz
		https://files.pythonhosted.org/packages/db/36/aa413bc214dc4f785ad2b2ddd8cc99aae7062d49ab155e91e6011af00daf/lxml-6.1.3-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
		https://nodejs.org/dist/v24.22.3/node-v24.22.3-linux-x64.tar.gz
		https://files.pythonhosted.org/packages/b6/23/2a1b231b8ff672b4c450dac27164a8b2ca7d9b7144f9c02d2396518352eb/numpy-2.3.5-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
		https://files.pythonhosted.org/packages/3d/fe/89d77e424365280b79d99b3e1e7d606f5165af2f2ecfaf0c6d24c799d607/pandas-3.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
		https://files.pythonhosted.org/packages/84/21/a35af28dcc61f37ed850a2d64c65c701321dfbf25085e469d5559360cbbf/pillow-12.3.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	)
	arm64? (
		https://github.com/astral-sh/python-build-standalone/releases/download/20260901/cpython-3.12.14%2B20260901-aarch64-unknown-linux-gnu-install_only_stripped.tar.gz -> cpython-3.12.14+20260901-aarch64-unknown-linux-gnu-install_only_stripped.tar.gz
		https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.28.2.tgz -> dsh-desktop-4bdc25ccffb6-linux-arm64-0.28.2.tgz
		https://files.pythonhosted.org/packages/1e/1c/722e88883173097a1a375153e3c2447eba3060d0231522cf6596e99f4195/lxml-6.1.3-cp312-cp312-manylinux2014_aarch64.manylinux_2_17_aarch64.whl
		https://nodejs.org/dist/v24.22.3/node-v24.22.3-linux-arm64.tar.gz
		https://files.pythonhosted.org/packages/74/78/fcd41e5a0ce4f3f7b003da85825acddae6d7ecb60cf25194741b036ca7d6/numpy-2.3.5-cp312-cp312-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
		https://files.pythonhosted.org/packages/d7/39/327802e0b6d693182403c144edacbc27eb82907b57062f23ef5a4c4a5ea7/pandas-3.0.1-cp312-cp312-manylinux_2_24_aarch64.manylinux_2_28_aarch64.whl
		https://files.pythonhosted.org/packages/25/27/ac8f99618ffd3dde21db0f4d4b1d2ab00c0880595bfd17df103f7f39fd0c/pillow-12.3.0-cp312-cp312-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
	)
"

# @FUNCTION: deepseek_desktop_layout
# @DESCRIPTION:
# Additional npm archives and the SHA256-keyed cache for preparePrimaryRuntime.
deepseek_desktop_layout() {
	cat <<'ASSETS' || die
["node_modules/lazy-val","dsh-desktop-036b11d37ded-lazy-val-1.0.5.tgz","sha512-0/BnGCCfyUMkBpeDgWihanIAF9JmZhHBgUhEqzvf+adhNGLoP6TaiI5oF8oyb3I45P+PcnrqihSf01M0l0G5+Q==",{}]
["node_modules/lodash.escaperegexp","dsh-desktop-039bff29fe02-lodash.escaperegexp-4.1.2.tgz","sha512-TM9YBvyC84ZxE3rgfefxUWiQKLilstD6k7PTGt6wfbtXF8ixIJLOL3VYyV/z+ZiPLsVxAsKAFVwWlWeb2Y8Yyw==",{}]
["node_modules/electron-updater","dsh-desktop-03e475d8cfa5-electron-updater-6.8.9.tgz","sha512-ZhVxM9iGONUpZGI1FxdMRgJjUFXi7AYGVa5PwKlO1tV1/4zDxQmfKpXOHVztKrd6L9rLcFjERvi1Mf2vxyTkig==",{}]
["node_modules/@types/yauzl","dsh-desktop-1e462e73ecbe-yauzl-2.10.3.tgz","sha512-oJoftv0LSuaDZE3Le4DbKX+KS9G36NzOeSap90UIK0yMA/NhKJhqlSGtNDORNRaIbQfzjXDrQa0ytJ6mNRGz/Q==",{}]
["node_modules/electron-updater/node_modules/semver","dsh-desktop-2bb632ea2c11-semver-7.7.4.tgz","sha512-vFKC2IEtQnVhpT78h1Yp8wzwrf8CM+MzKMHGJZfBtzhZNycRFnXsHk6E5TxIkkMsgNS7mdX3AGB7x2QM2di4lA==",{}]
["node_modules/end-of-stream","dsh-desktop-2c3302b2b855-end-of-stream-1.4.5.tgz","sha512-ooEGc6HP26xXq/N+GCGOT0JKCLDGrq2bQUZrQ7gyrJiZANJ/8YDTxTpQBXGMn+WbIQXNVpyWymm7KYVICQnyOg==",{}]
["node_modules/react-dom","dsh-desktop-3382cd8a2056-react-dom-19.3.1.tgz","sha512-Y0bARz53lhEC1NMCASs0/j+faB/zqt3R8hpvg1e8+61ZVJ4UL0UdC4cBbXfZMcIuhrfgeILTLe+ZeBCavQPtKQ==",{}]
["node_modules/buffer-crc32","dsh-desktop-43aa3275edb6-buffer-crc32-0.2.13.tgz","sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==",{}]
["node_modules/js-yaml","dsh-desktop-43c8ef7e29fe-js-yaml-4.3.3.tgz","sha512-Ba8qCsNXxvfnGJyExbqwstn5IFwq8XC2HkzWmJasttDy0B+wDPhZ6CfwcSpSUcgjChic8VBPQG0yumFhofT0rQ==",{}]
["node_modules/get-stream","dsh-desktop-4534b67d5629-get-stream-5.2.0.tgz","sha512-nBF+F1rAZVCu/p7rjzgA+Yb4lfYXrpl7a6VmJrU8wF9I1CKvP/QwPNZHnOlwbTkY6dvtFIzFMSyQXbLoTQPRpA==",{}]
["node_modules/extract-zip","dsh-desktop-4dc95e45acac-extract-zip-2.0.1.tgz","sha512-GDhU9ntwuKyGXdZBUgTIe+vXnWj0fppUEtMDL0+idd5Sta8TGpHssn/eusA9mrPr9qNDym6SxAYZjNvCn/9RBg==",{}]
["node_modules/sax","dsh-desktop-4f20513f5730-sax-1.8.1.tgz","sha512-eeTfYeNqx5qwVmnVcjreqzKR0tI7o/eTIKSEUjD3Wwje1jnjM0tJSvt4uCgn3HuXbBe7gC58sGhMklF6uCSOpQ==",{}]
["node_modules/pump","dsh-desktop-4f2fa7529a54-pump-3.0.4.tgz","sha512-VS7sjc6KR7e1ukRFhQSY5LM2uBWAUPiOPa/A3mkKmiMwSmRFUITt0xuj+/lesgnCv+dPIEYlkzrcyXgquIHMcA==",{}]
["node_modules/pnpm","dsh-desktop-4faa42f659ab-pnpm-11.28.5.tgz","sha512-SEVj0wtMKtJ8tIqpT/KzAtvOvI/2vyiBbCWJiG4UbOf3bzVPO8GkOOb16XaMMCqgpvet2CMpA81M+BQmy8FNng==",{}]
["node_modules/once","dsh-desktop-523e7684a4db-once-1.4.0.tgz","sha512-lNaJgI+2Q5URQBkccEKHTQOPaXdUxnZZElQTZY0MFUAuaEqe1E+Nyvgdz/aIyNi6Z9MzO5dv1H8n58/GELp3+w==",{}]
["node_modules/wrappy","dsh-desktop-5e653f0a9f5f-wrappy-1.0.2.tgz","sha512-l4Sp/DRseor9wL6EvV2+TuQn63dMkPjZ/sp9XkghTEbV9KlPS1xUsZ3u7/IQO4wxtcFB4bgpQPRcR3QCvezPcQ==",{}]
["node_modules/papaparse","dsh-desktop-6a5da4cfc0f7-papaparse-5.5.3.tgz","sha512-5QvjGxYVjxO59MGU2lHVYpRWBBtKHnlIAcSe1uNFCkkptUh63NFRj0FJQm7nR67puEruUci/ZkjmEFrjCAyP4A==",{}]
["node_modules/jsonfile","dsh-desktop-7398bbc018ea-jsonfile-6.2.1.tgz","sha512-zwOTdL3rFQ/lRdBnntKVOX6k5cKJwEc1HdilT71BWEu7J41gXIB2MRp+vxduPSwZJPWBxEzv4yH1wYLJGUHX4Q==",{}]
["node_modules/scheduler","dsh-desktop-77726ce0a3fa-scheduler-0.28.0.tgz","sha512-juorfCmIkIw8tT+p5BXSm6PJjQF/ycEYmKyzURCIt/RaZIhL+PulbQ9Yu2z1HdOJDdqDTlxA1+xKBmHXJsczAw==",{}]
["node_modules/debug","dsh-desktop-7b09c49ed17c-debug-4.4.3.tgz","sha512-RGwwWnwQvkVfavKVt22FGLw+xYSdzARwm0ru6DhTVA3umU5hZc28V3kO4stgYryrTlLpuvgI9GiijltAjNbcqA==",{}]
["node_modules/@types/node","dsh-desktop-7c45f6b5b303-node-26.6.12.tgz","sha512-h66s0eBOU3ft10iH445vz5xkINr7pxStqYUwrKDsTPlSFX8cpr95NvPL7//EXRZSWHAS5lhQMp+sRWO5a3teXg==",{}]
["node_modules/ms","dsh-desktop-7f1f90487982-ms-2.1.3.tgz","sha512-6FlzubTLZG3J2a/NVCAleEhjzq5oxgHyaCU9yYXvcLsvoVaHJq/s5xXI6/XXP6tz7R9xAOtHnSO/tXtF3WRTlA==",{}]
["node_modules/undici-types","dsh-desktop-80b620bcc417-undici-types-8.9.0.tgz","sha512-KTDyRTYX8sWmKXAikPHHSyc63CRPETMctyjKFupcC6OBLXT3xsN0e9aF7m+mIXutFWpUXuedtowG7iLOzp0kQg==",{}]
["node_modules/react","dsh-desktop-8e8e22a1e1a4-react-19.3.1.tgz","sha512-QNhWdt7nrgVWWQG58QuGsAR3jv3Hbe4mb4vz7w2csnHavciZJgda1CPNaldF6eVxv90ud3jUXpKlHL69gO38yw==",{}]
["node_modules/pend","dsh-desktop-922e227c50a8-pend-1.2.0.tgz","sha512-F3asv42UuXchdzt+xXqfW1OGlVBe+mxa2mqI0pg5yAHZPvFmY3Y6drSf/GQ1A86WgWEN9Kzh/WrgKa6iGcHXLg==",{}]
["node_modules/semver","dsh-desktop-98048b77ecad-semver-7.8.5.tgz","sha512-Y7/KDsb8LjooZpwaqGyulO6DQlksgCncchHGk+sZIY4SBvUocMBEFH5Ur1fI4dV+Jvl0w6cjvucaIi40puRioA==",{}]
["node_modules/graceful-fs","dsh-desktop-9b0af72c0ea7-graceful-fs-4.2.12.tgz","sha512-iuyGF2E4oafQfPsRrG2wtY2ILupMhvtdrhzrxB+0VcjsPpSPttpfYdjnGFGsTi5MaJFjI1jOKHPQ6UTbTj9TAw==",{}]
["node_modules/zod","dsh-desktop-9fe987f2d6e8-zod-4.6.6.tgz","sha512-4UmzQUF5fxvfcYHlbjBmejU+w+hbDnWFx4aS8kBx7nPBHcO2SqPbpAG8snbdg+Xse4pRefR98hgjFgIMCI/UhA==",{}]
["node_modules/builder-util-runtime","dsh-desktop-b0273d3e7c2f-builder-util-runtime-9.7.0.tgz","sha512-g/kR520giAFYkSXTzcmF3kqQq7wi8F6N6SzeDgZrqTBN+VHdmgWOyTdD1yD7AATDId/yXLvuP34CxW46/BwCdw==",{}]
["node_modules/universalify","dsh-desktop-b44a4931ff33-universalify-2.0.1.tgz","sha512-gptHNQghINnc/vTGIk0SOFGFNXw7JVrlRUtConJRlvaw6DuX0wO5Jeko9sWrMBhh+PsYAZ7oXAiOnf/UKogyiw==",{}]
["node_modules/ws","dsh-desktop-bd7b84adc6a2-ws-8.21.3.tgz","sha512-201TZ/kPWxoPr/OKWjquZR1SWKXcvxdH+e1xrx89b3YbmzLMFCLfnaG1HFIgWzJOEWZ7MvpK++odZufgYR50Rw==",{}]
["node_modules/fd-slicer","dsh-desktop-cbce076c0b02-fd-slicer-1.1.0.tgz","sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==",{}]
["node_modules/tiny-typed-emitter","dsh-desktop-d213dede76ce-tiny-typed-emitter-2.1.0.tgz","sha512-qVtvMxeXbVej0cQWKqVSSAHmKZEHAvxdF8HEUBFWts8h+xEo5m/lEiPakuyZ3BnCBjOD8i24kzNOiOLLgsSxhA==",{}]
["node_modules/mime","dsh-desktop-d3e86bc99a41-mime-4.1.1.tgz","sha512-YAApRsTpM2+gnUFHhRNGfkX8NK0V5xj1nyQLufGlwEI+eX4xRsTcel2IXDuMEGSGjBvzykNW4VuoEACgwYe7BQ==",{}]
["node_modules/lodash.isequal","dsh-desktop-df55628e0d5e-lodash.isequal-4.5.0.tgz","sha512-pDo3lu8Jhfjqls6GkMgpahsF9kCyayhgykjyLMNFTKWrpVdAQtYyB4muAMWozBB4ig/dtWAmsMxLEI8wuz+DYQ==",{}]
["node_modules/yauzl","dsh-desktop-df8328d0c6fd-yauzl-2.10.0.tgz","sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==",{}]
["node_modules/fs-extra","dsh-desktop-e6c2c373f12a-fs-extra-10.1.0.tgz","sha512-oRXApq54ETRj4eMiFzGnHWGy+zo5raudjuxN0b8H7s/RU2oW0Wvsx9O0ACRN/kRq9E8Vu/ReskGB5o3ji+FzHQ==",{}]
["node_modules/clsx","dsh-desktop-e837cd222c72-clsx-2.1.1.tgz","sha512-eYm0QWBtUrBWZWG0d386OGAw16Z995PiOVo2B7bjWSbHedGl5e0ZWaq65kOGgUSNesEIDkB9ISbTg/JK9dhCZA==",{}]
["node_modules/argparse","dsh-desktop-ed4cfbf2dd38-argparse-2.0.1.tgz","sha512-8+9WqebbFzpX9OR+Wa6O29asIogeRMzcGtAINdpMHHyAg10f05aSFVBbcEqGf/PXw1EjAZ+q2/bEBg3DvurK3Q==",{}]
["node_modules/@earendil-works/pi-ai","dsh-desktop-pi-ai-1.11.0.tgz","sha512-6quCF6jSNXafeD/zgE7rZR8dahTE31w+UQ4WRCzCxqi3Yuzv3dZrtDbmuwV/QfgCWxUJktvwAGWCRYfvbClyjQ==",{}]
["node_modules/@earendil-works/pi-schema","dsh-desktop-pi-schema-1.11.0.tgz","sha512-x2wQrUxVFrieosCDYMOIgZ7OABBbVVTjnpA4nl68yqAiiYE8vY6MwHEzP4kDwBBirbui1EijceexZCqbrit6XA==",{}]
["node_modules/@earendil-works/pi-telemetry","dsh-desktop-pi-telemetry-1.11.0.tgz","sha512-vMX/Y+T+M55ei6l8P5VSteFDLsUHCiAV9CuBob3+H9vTXfDNbABao8qZxTtc+hPMqT+i90A/BuwH5B/DEfqDfg==",{}]
["","et_xmlfile-2.0.0-py3-none-any.whl","7a91720bc756843502c3b7504c77b8fe44217c85c537d85037f0f536151b2caa",{}]
["","openpyxl-3.1.5-py2.py3-none-any.whl","5282c12b107bffeef825f4617dc029afaf41d0ea60823bbb665ef3079dc79de2",{}]
["","pypdf-6.21.4-py3-none-any.whl","33e4fb41ca352810eb4e9838aa0d82d6888a5f8bf682f43e99cce5faa666255c",{}]
["","python_dateutil-2.9.0.post0-py2.py3-none-any.whl","a8b2bc7bffae282281c8140a97d3aa9c14da0b136dfe83f850eea9a5f7470427",{}]
["","python_docx-1.2.0-py3-none-any.whl","3fd478f3250fbbbfd3b94fe1e985955737c145627498896a8a6bf81f4baf66c7",{}]
["","python_pptx-1.0.2-py3-none-any.whl","160838e0b8565a8b1f67947675886e9fea18aa5e795db7ae531606d68e785cba",{}]
["","six-1.17.0-py2.py3-none-any.whl","4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274",{}]
["","typing_extensions-4.16.0-py3-none-any.whl","481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8",{}]
["","tzdata-2025.2-py2.py3-none-any.whl","1a403fada01ff9221ca8044d701868fa132215d84beb92242d9acd2147f667a8",{}]
["","xlsxwriter-3.2.9-py3-none-any.whl","9a5db42bc5dff014806c58a20b9eae7322a134abb6fce3c92c181bfb275ec5b3",{}]
ASSETS
	if use amd64; then
	cat <<'ASSETS' || die
["","cpython-3.12.14+20260901-x86_64-unknown-linux-gnu-install_only_stripped.tar.gz","72748da13197c1fb161e3afeef20a6a385ff24f2165e6e2758e47008e7faba4c",{}]
["node_modules/@esbuild/linux-x64","dsh-desktop-7625c9d2ed9c-linux-x64-0.28.2.tgz","sha512-4xTZr1FUmSoQW4XIWmit3tzQrUTZM+N3P0XV8xROKYF50XfI7xeO90+1bZvNwxIufQ9hDQVRJH5YhgPVF8A/HQ==",{}]
["","lxml-6.1.3-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.whl","379f8a75cf6eb7eef0af074b55f49ab73b868388a98de14646abcdfa4564bb11",{}]
["","node-v24.22.3-linux-x64.tar.gz","061ec3e3062115705b56b51fa9cc330ab50d34b6969387d4e4b1a50c6809acc2",{}]
["","numpy-2.3.5-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl","0d8163f43acde9a73c2a33605353a4f1bc4798745a8b1d73183b28e5b435ae28",{}]
["","pandas-3.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl","532527a701281b9dd371e2f582ed9094f4c12dd9ffb82c0c54ee28d8ac9520c4",{}]
["","pillow-12.3.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl","78cb2c6865a35ab8ff8b75fd122f6033b92a62c82801110e48ddd6c936a45d91",{}]
ASSETS
	fi
	if use arm64; then
	cat <<'ASSETS' || die
["","cpython-3.12.14+20260901-aarch64-unknown-linux-gnu-install_only_stripped.tar.gz","577b4bec0793ad1ff0cbff9adbd0df078eddde38a4c41bf5d83ad381a85ee39d",{}]
["node_modules/@esbuild/linux-arm64","dsh-desktop-4bdc25ccffb6-linux-arm64-0.28.2.tgz","sha512-pW4AC0P3it8c7do9MVM4p51FzHzdM/TZrerurgRcHJ2WTa1VQ1CIq18xncfpBJw4ojkiZZrKW2yIBWBP92j6Ug==",{}]
["","lxml-6.1.3-cp312-cp312-manylinux2014_aarch64.manylinux_2_17_aarch64.whl","f683dc6300317700025e41d89a43e0276692ded16113a3c43eab704d605c58e5",{}]
["","node-v24.22.3-linux-arm64.tar.gz","261af2af250dfd7e9f25cf151d1b2713a0adf8f10a9ad116c4947f68627affe8",{}]
["","numpy-2.3.5-cp312-cp312-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl","8b973c57ff8e184109db042c842423ff4f60446239bd585a5131cc47f06f789d",{}]
["","pandas-3.0.1-cp312-cp312-manylinux_2_24_aarch64.manylinux_2_28_aarch64.whl","b8e36891080b87823aff3640c78649b91b8ff6eea3c0d70aeabd72ea43ab069b",{}]
["","pillow-12.3.0-cp312-cp312-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl","d9c7f76c0673154f044e9d78c8655fb4213f6ca31a836df48b40fe5d187717b9",{}]
ASSETS
	fi
}
