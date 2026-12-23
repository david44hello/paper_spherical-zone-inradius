# The spherical zone–inradius conjecture holds for up to four zones

**Author:** Dave Goel ([ORCID: 0009-0008-7568-1943](https://orcid.org/0009-0008-7568-1943))  
**Version:** v5  
**Permanent record:** https://mathpreprints.org/FOFXB.UUZFX  
**Preprint (Zenodo, v5):** https://doi.org/10.5281/zenodo.25550900  
**Preprint (Hexagon Math):** [hexagonmath.org/2612.01316](https://hexagonmath.org/2612.01316)  
**Preprint (Zenodo Concept DOI — latest version):** [10.5281/zenodo.25108766](https://doi.org/10.5281/zenodo.25108766) (v1: [10.5281/zenodo.25108767](https://doi.org/10.5281/zenodo.25108767), v3: [10.5281/zenodo.25457790](https://doi.org/10.5281/zenodo.25457790), v4: [10.5281/zenodo.25536390](https://doi.org/10.5281/zenodo.25536390), v5: [10.5281/zenodo.25550900](https://doi.org/10.5281/zenodo.25550900))  
**Palomar Registry:** [`PALOMAR-2026-12-14-000031`](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000031&version=1)  
**Lean 4 Formalization:** [`v2.01`](https://github.com/david44hello/paper_spherical-zone-inradius/tree/v2.01)

[v5 Preprint PDF](paper/Goel_Spherical_Zone_Inradius_v5.pdf) · [v5 LaTeX source](paper/Goel_Spherical_Zone_Inradius_v5.tex)

## Abstract

If equatorial zones cover the unit sphere, the sum of their angular widths is at least a half-turn. The zone–inradius conjecture asks whether the same bound holds for an incomplete covering when one adds the inradius of each uncovered component. We prove this inequality for up to four zones of arbitrary widths in every dimension. We also prove it for any number of zones when the complement has at most two antipodal pairs of components. The proof reduces a hypothetical four-zone counterexample to a special arrangement on the two-sphere and then deletes a narrowest zone.

## Lean 4 Verification

Lean 4 source: https://github.com/david44hello/paper_spherical-zone-inradius/tree/v2.01/lean (checked with `lake comparator` using `nanoda` 0.4.32; registered on Palomar at https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000031&version=1 ). All 2 checked statements (Theorem 1.1 for up to four zones, and Theorem 1.1 for any number of zones with at most two antipodal pairs of components, both stated in the doubled form, with full widths and the inradii of all components) are proved unconditionally using only Lean's three standard axioms.

## Contents

- `paper/Goel_Spherical_Zone_Inradius_v5.pdf` — Version `v5` preprint PDF (13 pages, US Letter).
- `paper/Goel_Spherical_Zone_Inradius_v5.tex` — Complete standalone comment-free LaTeX source for version `v5`.
- Lean 4 formalization preserved verbatim at tag [`v2.01`](https://github.com/david44hello/paper_spherical-zone-inradius/tree/v2.01) (registered at [`PALOMAR-2026-12-14-000031`](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000031&version=1)).

## Rights

All rights reserved for the preprint PDF and LaTeX source. The Lean 4 formalization at tag `v2.01` carries its own open-source license.

<!-- TIMESTAMP_PROOFS_START -->
## Cryptographic Timestamp Proofs

Independent RFC 3161 and OpenTimestamps (Bitcoin blockchain) cryptographic timestamp proofs for each public release:

- **`v2`** — [`timestamps/v2/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v2/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v2/SHA256SUMS.txt`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v2/SHA256SUMS.txt) (97 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 12:48:30 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980928** (`2026-12-20 12:57:57 UTC`)
- **`v3`** — [`timestamps/v3/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v3/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v3/SHA256SUMS.txt`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v3/SHA256SUMS.txt) (98 files: PDF, source archive, lean/) | RFC 3161 (DigiCert): `2026-12-20 17:23:40 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #980959** (`2026-12-20 17:44:32 UTC`)
- **`v4`** — [`timestamps/v4/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v4/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v4/SHA256SUMS.txt`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v4/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-22 17:09:19 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981196** (`2026-12-22 17:27:13 UTC`)
- **`v5`** — [`timestamps/v5/TIMESTAMP_PROOF.md`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v5/TIMESTAMP_PROOF.md) | signed manifest [`timestamps/v5/SHA256SUMS.txt`](https://github.com/david44hello/paper_spherical-zone-inradius/blob/main/timestamps/v5/SHA256SUMS.txt) (3 files: PDF, TeX source, source archive) | RFC 3161 (DigiCert): `2026-12-23 03:42:10 UTC` (verified) | Bitcoin (OpenTimestamps): **Confirmed in Bitcoin block #981270** (`2026-12-23 03:56:44 UTC`)

Each proof certifies its own signed `timestamps/<version>/SHA256SUMS.txt` manifest (distinct from any repository root `SHA256SUMS` file), listing the exact files covered by that release timestamp.

*Verify independently:* drag any `.ots` file together with its certified file onto [opentimestamps.org](https://opentimestamps.org), or verify any `.tsr` file with `openssl ts -verify`.
<!-- TIMESTAMP_PROOFS_END -->
