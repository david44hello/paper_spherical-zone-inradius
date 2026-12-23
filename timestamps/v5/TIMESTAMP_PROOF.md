# Cryptographic Timestamp Proof — paper_spherical-zone-inradius (v5)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_spherical-zone-inradius (v5)`
- **Proof Package Generated:** `2026-12-23 03:42:16 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `67b08085ba4c3c70d8361305106d43a75827bc53e3d34001ea17001cb16714cc`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 03:42:10 UTC** (signed by DigiCert, serial `0x8E16DA7C906E8E36C7C4E2746CA7F811`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 03:42 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Spherical_Zone_Inradius_v5_frozen.pdf` | 419,984 | `900a0bbce1574afaec6893bbaa78d9352cdd99df7856d2a41f9c39252a32f205` |
| `Goel_Spherical_Zone_Inradius_v5.tex` | 53,504 | `27dfe0154773a3f8e040ba63b83383f8943a1250154868b06e1034b357e3a315` |
| `Goel_Spherical_Zone_Inradius_v5_source.zip` | 20,113 | `cd6f3a03ff330f412c12fe553bee10c4d83a5b0a45b28f62e1d993a50772f152` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `67b08085ba4c3c70d8361305106d43a75827bc53e3d34001ea17001cb16714cc`) at **`2026-12-23 03:42:10 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Spherical_Zone_Inradius_v5_frozen.pdf.tsr` certifies `Goel_Spherical_Zone_Inradius_v5_frozen.pdf` (SHA-256 `900a0bbce1574afaec6893bbaa78d9352cdd99df7856d2a41f9c39252a32f205`) at **`2026-12-23 03:42:10 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `67b08085ba4c3c70d8361305106d43a75827bc53e3d34001ea17001cb16714cc`) — **Pending Bitcoin confirmation — submitted 2026-12-23 03:42 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Spherical_Zone_Inradius_v5_frozen.pdf.ots` certifies `Goel_Spherical_Zone_Inradius_v5_frozen.pdf` (SHA-256 `900a0bbce1574afaec6893bbaa78d9352cdd99df7856d2a41f9c39252a32f205`) — **Pending Bitcoin confirmation — submitted 2026-12-23 03:42 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25550900
- **GitHub:** https://github.com/david44hello/paper_spherical-zone-inradius/tree/v5
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25550900`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_spherical-zone-inradius/tree/v5`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_spherical-zone-inradius`): `rate_limited` (Best-effort ping returned HTTP 429 (non-fatal))

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Spherical_Zone_Inradius_v5_frozen.pdf` and `Goel_Spherical_Zone_Inradius_v5_frozen.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
