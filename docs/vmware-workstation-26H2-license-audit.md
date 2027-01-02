# VMware Workstation Pro 26H2 for Linux

Reviewed 2027-01-01 for the local amd64 overlay. Public release is blocked.
The component inventory covers the 12 product components in the bundle directory and their separate bootstrap.
The proprietary products' internal third-party license inventory is incomplete.

## Scope and publication decisions

The input is `VMware-Workstation-Full-26H2-25993741.x86_64.bundle`, SHA256
`9844de84d27ba874d777fe8965037cb3a88326ec48c6b0abf992370b3bd2dbb2`.
The Workstation manifest reports 26.5.0. Both ebuilds use 26.5.0_p25993741.
The paths below refer to members of this bundle. The raw document hashes
identify the actual bytes. The local license files match the respective
documents after ignoring the BOM and whitespace.

| Agreement | Source and raw SHA256 | Local license identifier and SHA256 | Permission to publish the exact text |
|---|---|---|---|
| Workstation | `vmware-workstation/doc/EULA` · `a799d2b52dc058e111375453aa7e1c8b9081c5511350cf90e8d8cd0a91df0fae` | `Broadcom-Workstation-26H2` · `714d6863319e4f78d02a5d63c74344a0c728596bce92817709108712df4cd8d9` | Unverified. Withhold from public Git. |
| OVF Tool | `vmware-ovftool/vmware.eula` · `ba2bdbca1ffed22b9291883c2b3a44cde56edc35bf76c7f6f5dec89f82d7ad2b` | `Broadcom-OVFTool-9.1.2` · `48585f3c06eb7b01fea0dc7ded0f8307d783773c7ca9aeff1b63759aabee81c2` | Unverified. Withhold from public Git. |

Both Foundation Agreements include the agreement in section 2.6 and
describe confidentiality obligations and exceptions in sections 4.1–4.3.
A confidentiality exception alone would not establish copyright permission
to republish the text. Software Module section 3.3 limits distribution and
modification of the software. No affirmative grant to publish either exact
agreement was identified. Compare the [public Broadcom form](https://docs.broadcom.com/doc/end-user-agreement-english)
and [site terms](https://www.broadcom.com/company/legal/terms-of-use).
The portal and the [standalone OVF download](https://developer.broadcom.com/tools/open-virtualization-format-ovf-tool/latest/)
cannot establish the grant for these embedded versions.

The two local license paths are ignored. Do not force-add them. A fresh
checkout lacks these license files, so the packages are private work in
progress. Public release requires an authorized solution for both license
identifiers and the missing component notices. Retain fetch and bindist
restrictions. The bundle, expanded images and local binary packages must
also stay private. See the [Gentoo license guidance](https://devmanual.gentoo.org/general-concepts/licenses/).

## Component inventory

Names below omit the common `vmware-` prefix. Versions come from the
component XML manifests. The agreement column records the enclosing
product terms. Embedded third-party rights require separate review.

| Component | Version | Installed scope | Agreement or evidence |
|---|---|---|---|
| workstation | 26.5.0 | GUI, launcher, tray, resources, manual, metadata, notices | Workstation. AppStream explicitly declares MIT for its metadata. |
| other-apps | 26.5.0 | REST, disk utilities, helper programs, guest resources, icons and keymaps | Workstation plus the utility and Swagger findings below |
| vmx | 26.5.0 | VMX engines, helpers, networking, authentication, libraries, 18 ROMs, VMCI header, units | Workstation. ROM, firmware, ICU data and embedded code notices remain open. |
| player-setup | 26.5.0 | Configuration helper | Workstation |
| network-editor | 26.5.0 | Network configuration library | Workstation |
| network-editor-ui | 26.5.0 | Desktop entry and icons | Workstation |
| usbarbitrator | 20.13.0 | USB arbitrator and matching service | Workstation |
| vprobe | 26.5.0 | VProbe launcher, emmett and plugin | Workstation |
| vix-core | 1.17.0 | VIX wrapper, headers, vmrun, vmcli, dictionaryTool, configuration and notices | Workstation and VIX notice below |
| vix-lib-Workstation1700 | 1.17.0 | Workstation provider, OpenSSL, zlib and libxml2 | Workstation and third-party providers |
| ovftool | 9.1.2 | OVF binaries, private libraries, schemas, CA bundle, data and notices | OVF Tool. The executable reports build 25877804 inside bundle 25993741. The README version is stale. |
| tools-windows | 13.1.10 | windows.iso including setup.exe, drivers and upgrader | Workstation distribution. Guest installer and driver terms remain open. |
| installer | 3.1.0 | VMIS bootstrap referenced by the components | Excluded from the installed images. The bootstrap is outside the product component directory. |

The application image contains 886 regular files. The separate module
image contains two kernel objects and a dracut configuration file. The
[shared library inventory](vmware-workstation-26H2-libraries.tsv) records
114 installed library paths and SHA256 digests, including independent
copies. The 33 executable ELF entry points were audited separately. A
filename, SONAME, compiler version or a generic license string in a dialog
does not establish the precise license of a binary.

## License evidence and limits

* Both module archives contain COPYING and GPL version 2 only source
  notices. The module ebuild extracts them independently. The application
  image excludes both and retains other GPL components.
* The installed fusermount identifies 2.9.9. In the matching upstream
  `fuse-2.9.9.tar.gz`, `util/fusermount.c` points to GPL-2 in COPYING.
  [lib/fuse.c](https://github.com/libfuse/libfuse/blob/fuse-2.9.9/lib/fuse.c)
  says LGPLv2 and refers to COPYING.LIB, which contains LGPL-2.1.
  The ebuild uses the referenced text for the library. Confirm any
  vendor-specific changes against the corresponding source.
* The installed mkisofs identifies 3.02a09. The main program in
  `cdrtools-3.02a09.tar.bz2`, [mkisofs/mkisofs.c](https://fossies.org/dox/cdrtools-3.02a09/mkisofs_8c_source.html),
  declares GPL-2+. The exact statically linked Schily components remain
  unresolved. The guest resources include ISOLINUX 3.82, floppy images,
  Windows setup helpers and unattended installation templates.
* OpenSSL [3.5.9](https://github.com/openssl/openssl/blob/openssl-3.5.9/LICENSE.txt)
  for Workstation/VIX and [3.5.7](https://github.com/openssl/openssl/blob/openssl-3.5.7/LICENSE.txt)
  for OVF Tool use Apache-2.0. The bundled zlib libraries identify
  [1.3.2](https://github.com/madler/zlib/blob/v1.3.2/LICENSE) under ZLIB.
  Match curl [8.23.0](https://github.com/curl/curl/blob/curl-8_23_0/COPYING)
  and [8.21.0](https://github.com/curl/curl/blob/curl-8_21_0/COPYING)
  to the curl notice. OVF Tool includes [Expat 2.8.5](https://github.com/libexpat/libexpat/blob/R_2_8_5/expat/COPYING)
  under MIT. Xerces, XML schemas, ICU data exceptions and the Mozilla-derived
  certificate bundle need precise notices.
* [GTK 3.24.52](https://github.com/GNOME/gtk/blob/3.24.52/gtk/gtkmain.c)
  declares LGPL-2+. Compare [Pango 1.58.0](https://github.com/GNOME/pango/blob/1.58.0/COPYING).
  The installed libgpg-error identifies 1.61, whose upstream
  `libgpg-error-1.61.tar.bz2` README specifies LGPL-2.1+ for the library.
  [HarfBuzz 14.3.0](https://github.com/harfbuzz/harfbuzz/blob/14.3.0/COPYING)
  has an MIT-family notice. [libpng 1.6.58](https://github.com/pnggroup/libpng/blob/v1.6.58/LICENSE)
  and [TIFF 4.7.1](https://gitlab.com/libtiff/libtiff/-/blob/v4.7.1/LICENSE.md)
  provide libpng2 and libtiff evidence. Fontconfig data includes a separate
  FarsiWeb grant in 65-fonts-persian.conf. Preserve the original notice.
* In `opt/vmware/bin/swagger.zip`, swagger-ui.js declares Apache-2.0,
  highlight.9.1.0.pack.js declares BSD three-clause, and
  css/font-awesome.min.css declares OFL-1.1 for Font Awesome 4.6.1 fonts
  and MIT for CSS. The archive also has MIT notices in es5-shim, marked,
  jsoneditor and jQuery plugins. Review Droid Sans, Clarity, Backbone,
  Lodash, Handlebars, jQuery, translations, other scripts and artwork
  against complete upstream notices before release.
* The VIX notice identifies base64.c, cvtutf, FreeBSD code, libxml2,
  MD5, OpenSSL, Unicode and libiconv. It cautions that entries can cover
  unused software. Its historical OpenSSL and libxml2 versions do not
  describe all current payloads. Do not apply every appendix license to
  this package without a component match.
* The packaged Workstation, OVF and Windows notice pointers refer to the
  customer portal. The Workstation GA record reviewed below narrows the
  missing evidence. The application LICENSE remains provisional.

## Validation boundary

On leonids-pc, both ebuilds were built without merging into the host.
An offline QEMU guest used the verified amd64 OpenRC stage3 dated
20261231T001550Z and kernel 7.4.0-gentoo-r1-amd64. Portage qmerge used
the two staged images with selected host runtime libraries supplied in the
guest. This tests the merge and runtime subset independently of dependency
solving. Four privileged files had mode 4755 and owner root:root. Both
modules loaded. The client namespace on vmnet8 obtained a DHCP lease
and reached a private test server through NAT with IP forwarding disabled.
The GUI probe used Xvfb and the internal launcher through the welcome window.
There was no acceptance of either agreement and no nested Workstation VM boot.

## Public checkout check and outstanding disclosures

On 2027-01-01 a temporary export included tracked and nonignored new
files (`git ls-files -co --exclude-standard`). No commit was created.
The export retained `masters = gentoo guru`. Each exact embedded agreement
was compared to every regular license definition after stripping a UTF-8
BOM and normalizing whitespace. Neither matched any of the 24 exported
local, 646 Gentoo or 65 GURU definitions. The public-tree package scan
reported the following findings.

```text
vmware-modules
  UnknownLicense: version 26.5.0_p25993741: unknown license: Broadcom-Workstation-26H2
vmware-workstation-bin
  UnknownLicense: version 26.5.0_p25993741: unknown licenses: Broadcom-OVFTool-9.1.2, Broadcom-Workstation-26H2
```

All 13 other distinct tokens at that time resolved in Gentoo. The GA review adds icu below. The generic Broadcom
license in Gentoo starts with a different agreement. There is no evidence
that it covers these products. The RTF copy at
`/opt/vmware-ovftool/vmware-eula.rtf` has SHA256
`6aaa69fcc9aadfeeefd763f7c6c1e6c14225bed55a684bbcad11155020e58a01`.
It supplies no separate publication permission. The license group and
ignore rules must remain local until both grants are resolved.

### Notice reconciliation

The [file list](vmware-workstation-26H2-notices.tsv) supplements the
[114 library paths](vmware-workstation-26H2-libraries.tsv). It records
628 paths or archive members requiring comparison with the disclosures,
including the 33 ELF entry points, 59 Swagger members, 18 files from the
Windows ISO and 379 members of its 23 installer cabinets. `!/` denotes
a nested archive boundary. Cabinet IDs are those stored by the installer.
A row requests evidence for that file or its enclosing distribution.
It does not imply that every file has an independent license or that
a copyright violation occurred. This inventory comes from the existing
26H2 build images and original payloads, independently of the clean
installation test.

| Key | Missing evidence | What the supplied files establish |
|---|---|---|
| WS | Build-specific component versions, file attribution and corresponding source for modified or embedded software where required | Both `vmware-workstation/doc/open_source_licenses.txt` and `vmware-other-apps/doc/open_source_licenses.txt` have SHA256 `3cea6cedc7ce613529dafc5ea66b2a79675ba2510bc609b0737af31b69402cc6`. These are portal instructions. |
| OVF | OVF Tool 9.1.2 build 25877804 disclosure, including the exact private C++ runtime, Xerces, certificates, ICU and schema notices | `vmware-ovftool/open_source_licenses.txt` and both copies of `doc/ovftool_open_source_licenses.txt` have SHA256 `b7f75ee69d19d225d60be2dd7c9ca0405d21338cf092d6b66288605bdfceb24e`. They point to the portal. |
| VIX | A mapping of the VIX 1.17.0 notices to the 26.5.0 provider, its linked libraries and current embedded code, including corresponding sources where applicable | `/opt/vmware-vix/open_source_licenses.txt` has SHA256 `de6a36f5ba91ae70d6a9bd6f65d122d52cf94fc38c8ca4210d6f8a328f3a276c`. The historical eight-entry list is discussed above. The provider's manifest names libcrypto.so.3, libssl.so.3, libz.so.1 and libxml2.so.16. Both VIX headers carry confidentiality markings. |
| TOOLS | Windows Tools 13.1.10 disclosure and any separate installer, upgrader, driver and redistribution terms | `windows.iso!/setup.exe` identifies 13.1.10.0. The notice inside Toolbox.cab is byte-identical to the WS portal pointer. The cabinet also contains 7-Zip, GIO and ICU payloads. |

The [Broadcom support discussion](https://community.broadcom.com/vmware-cloud-foundation/discussion/sbom-for-vmware-workstation-pro)
directs signed-in users to the selected release's **Open Source** tab.
The OSS record supplies no permission to republish either proprietary agreement.

### Matching portal records to bundled files

* Windows Tools x64 — `strings -el` on the extracted `setup.exe` reports
  `13.1.10 build-25901045`. The [vendor release index](https://packages.vmware.com/tools/releases/13.1.10/windows/)
  lists `VMware-tools-windows-13.1.10-25901045.iso`. The bundled
  `vmware-tools-windows/windows.iso` has SHA256
  `4ada337470221204d6d592b7eb0610a38588a1280234d0aa2aeb07ea7de44127`.
  The build identifiers agree. The external ISO was not compared byte for byte.
* VIX — `strings` on the provider at
  `vmware-vix-lib-Workstation1700/lib/Workstation-17.0.0/64bit/libvix.so`
  reports `26.5.0 build-25993741` (SHA256
  `be82a7776262b7d66d7192dcd99f983c3f3d421209c338bfe3e883a993184c44`).
  For each of `libcrypto.so.3`, `libssl.so.3`, `libxml2.so.16` and
  `libz.so.1`, `cmp` found identical bytes in the provider directory and
  `vmware-vmx/lib/lib/<name>/<name>`. Cross-reference those four pairs
  in the Workstation disclosure analysis. The provider itself and code
  embedded in it still need explicit coverage.

### Disclosure scope by build

| Portal record to check | Library paths | Other inventory rows |
|---|---:|---:|
| Workstation Pro 26H2 Linux 25993741 | 96 | 212 |
| OVF Tool 9.1.2 25877804 | 12 | 11 |
| Windows Tools 13.1.10 25901045 | 0 | 399 |
| VIX 1.17.0 with Workstation provider 25993741 | 6 | 6 |

Counts include duplicate copies. Windows archive members appear in the
last column. These counts measure review scope, not confirmed coverage.
The VIX notice names `libxml2-2.9.4` and `openssl-1.0.2l`. In the
provider directory above, `strings libcrypto.so.3` reports
`OpenSSL 3.5.9 29 Sep 2026`. For `libxml2.so.16`, `readelf -Ws` places
`xmlParserVersion` at 0x376328. The relative relocation at that address
targets 0x13061f, where `strings -tx` shows `21504`. The first LOAD maps
file offsets directly to virtual addresses. The same findings apply to
the identical Workstation copies.

The upstream archive `libxml2-2.15.4.tar.xz` matched the SHA512 in
`::gentoo/dev-libs/libxml2/Manifest`. Its configure script encodes
2.15.4 as 21504. Its Copyright file gives MIT-style terms with separate
notices including dict.c and list.c. Request the applicable notices for
the vendor build and any modifications. The historical VIX entries alone
cannot account for these shipped versions.

## Workstation 26H2 GA disclosure reconciliation

The supplied Open Source download for Workstation Pro Linux 26H2 build
25993741 is `open-source_license_vmware_workstation_26H2_ga.txt`, SHA256
`cccc9ccc6ec8d39b6b2b44142aeadde491da89882d18246f91410773c9ab61cb`.
Release attribution comes from the download provenance. The text gives
no build identifier or binary hash map. Lines 5–10 explicitly allow
unused components and partial use. The original stays outside the overlay.

Under lines 12–16 Broadcom makes corresponding OSS source available on
request to the extent the applicable license requires it. Send requests to
`opensource@broadcom.com` with name, address, product name and version,
operating system and place of purchase. Include the build and file hashes
for disambiguation. No request was sent. Lines 26–34 address GPL and LGPL
terms. This offer does not establish delivery of source or permission to
publish either commercial agreement.

### Reading the inventories

The final columns of each TSV give version evidence, candidate components,
one-based body lines and section numbers, match status and qualifications.
The earlier evidence column remains independent of GA coverage. Section 24
groups diverse terms. Its heading cannot select a license. A dash indicates
no identified value. Each SHA256 covers the file or decompressed member.
All 114 library hashes were checked against the rebuilt application image.
The ISO installer and all 23 cabinets matched the saved extraction before
hashing individual members. Repeated paths with different names are counted
separately. Version strings marked as such are leads only.

| GA match | Libraries | Other paths | Meaning |
|---|---:|---:|---|
| Confirmed version | 1 | 1 | Release of FUSE identified, with file scope below |
| Confirmed grant | 0 | 2 | ICU grant covers the identified data version |
| Name only | 79 | 110 | Candidate by project, family or parent package. No exact build attribution |
| Conflict (VIX) | 6 | 0 | Three stale library references in two copies each |
| Conflict (scope) | 1 | 1 | GTK and mkisofs license ranges need file-level reconciliation |
| Missing | 27 | 514 | No defensible component mapping in this disclosure |

No row establishes an exact vendor-supplied hash match to this document.
The statuses concern GA evidence only. For example Swagger retains its
embedded notices even where the GA mapping is missing. The missing rows
are the path-by-path outstanding list. Filter the GA match column for
anything other than a confirmed result to include uncertain candidates.

### License decisions

* Add **icu** to the application only. Section 24, lines 11453–11469,
  gives the ICU 1.8.1 and later grant. The Workstation `icudt44l.dat`
  contains IBM 2010 copyrights. Extracting `icuver.res` with `icupkg`
  and reading it with `derb` gives DataVersion and ICUVersion 4.4.0.0.
  The OVF file has the same SHA256, starting `7e1fc96f`. The grant matches
  `::gentoo/licenses/icu` after normalizing whitespace, the rule separator
  and the copyright range (1995–2010 versus 1995–2003). Retain the actual
  vendor attribution. Check individual locale, converter and Unicode data
  notices separately. The Toolbox.cab file starts `7798dba5` and differs.
* Section 24, lines 10874–10883, names the 2.9.9 FUSE COPYING file.
  Both binaries identify 2.9.9. Apply the helper and library distinction
  above. The GPL text alone cannot settle COPYING.LIB. The libepoxy entry
  at lines 11508–11514 identifies MIT and 1.5.10 but the installed
  version remains unverified.
* Section 24, lines 11631–11633 and 12347–12349, provides no copyright
  notice or version for libxml2 or OpenSSL. Keep the upstream MIT-family
  and Apache-2.0 findings above. The VIX mismatch applies to libxml2,
  libssl and libcrypto, including their Workstation duplicates. The fourth
  pair is zlib 1.3.2, with an unversioned entry at line 12395.
* Section 10 line 10087 lists GTK under LGPL-2.1-or-later. Compare GTK
  3.24.52's LGPL-2+ source grant. Section 4 line 1319 groups cdrtools
  under GPL-2-only while mkisofs.c permits later versions. Retain existing
  terms pending vendor source and linkage details. Resolve Pango and GLib
  library versus binding records, GCR versus its utilities, GCC runtime
  exceptions, Cairo/cairomm alternatives, libsigcpp2 sections 9 and 11,
  and libjpeg-turbo file-specific IJG and other terms. Do not import the
  whole appendix into LICENSE.
* Preserve the 2005 Sharif FarsiWeb terms in both copies of
  `65-fonts-persian.conf`. Line 10166 concerns a 2003 attribution under
  gnome_vte. Section 16's fontconfig entry does not replace this grant.

### Remaining requests

* **Workstation** — 66 of the 68 previously unidentified library paths
  now have candidate names only. `libaio.so.1` and `libpcsclite.so.1`
  have no direct entry. The other 25 missing library rows identify vendor
  binaries whose embedded code remains unknown. Request component versions,
  original notices and applicable source for these and the conflicting
  rows. Check the VMCI header, ISOLINUX and floppy assets, ROMs, TPM
  emulators, static code in the ELF entry points and the 59 Swagger files.
  EFI and TPM names in section 24 are leads only.
* **OVF Tool 9.1.2 build 25877804** — request the build-specific notices
  for ovftool.bin, private libraries including OpenSSL 3.5.7, curl 8.21.0,
  Expat, Xerces and GCC runtimes, CA bundle and schema grants. Preserve
  DMTF notices in common.xsd, dsp8023.xsd and dsp8027.xsd and VMware's
  2008 notices in ovf-vmware.xsd and ovfenv-vmware.xsd. Check CIM and
  xml.xsd imports. Only the identified ICU bytes transfer directly.
* **Windows Tools 13.1.10 build 25901045** — request the installer,
  upgrader, driver and cabinet disclosures, including 7-Zip, GLib/GIO,
  iconv, gettext, PCRE and the distinct ICU subset. The standalone and
  ISO VMwareToolsUpgrader.exe hashes match. Neither this nor matching
  portal pointers establishes Windows coverage.
* **VIX 1.17.0 with provider 26.5.0 build 25993741** — request a current
  mapping or supplement for the stale entries, libvix.so,
  libvixAllProducts.so, vmrun, vmcli, dictionaryTool, vmware-config and
  the two headers. Reuse evidence for the four identical library pairs.
  No duplicate standalone package disclosure is needed for those bytes.

### GA change validation on leonids-pc

Both amd64 EAPI 8 ebuilds completed `ebuild … clean install` into temporary
images, without a merge. The first application build failed on ownership
in dobin. Retrying with PORTAGE_INST_UID and PORTAGE_INST_GID set to the
builder's IDs succeeded. This cannot validate root ownership or setuid
execution. The existing QA notice for the /usr/share/doc/vmware-workstation
symlink remains. Both `pkgdev manifest` runs reported
`manifests are up to date`.

Scoped `pkgcheck scan app-emulation/vmware-{modules,workstation-bin}`
reported the existing NonsolvableDepsInDev for sys-libs/glibc on amd64
musl development profiles. The local checkout resolved 16 of 16 distinct
license tokens. A fresh nonignored export with gentoo and guru as masters
resolved 14 of 16, including icu. Its scan also reported UnknownLicense
for the two Broadcom tokens as shown above. Public release remains blocked.
No arm64 build or guest execution was attempted in this review.
