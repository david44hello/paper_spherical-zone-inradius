# Cryptographic Timestamp Proof — paper_spherical-zone-inradius (v6)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_spherical-zone-inradius (v6)`
- **Proof Package Generated:** `2026-12-28 02:30:29 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `e3192131ad2fda146cb9e1aad5bc1757a8c8bb9f2016a5d5a42db32e3a85c908`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-28 02:30:23 UTC** (signed by DigiCert, serial `0x78AF2979C232B9C0B39B103B1AD4929E`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-28 02:30 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Spherical_Zone_Inradius_v6.pdf` | 400,532 | `1d8aa89e6b63ab566c73bd07478847a2394b42a020ad6b30e2be9138f3b169a2` |
| `Goel_Spherical_Zone_Inradius_v6.tex` | 54,873 | `50bf44ffa8c1eb38b5c72bd97f81fe39e5018da6c747e360ce5bc3545ca5f22b` |
| `Goel_Spherical_Zone_Inradius_v6_source.zip` | 20,503 | `91c53ffcbaebf2635e78a780b401fe203a9f8bf4e85a2a138fa39f69a8e9d30c` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `e3192131ad2fda146cb9e1aad5bc1757a8c8bb9f2016a5d5a42db32e3a85c908`) at **`2026-12-28 02:30:23 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Spherical_Zone_Inradius_v6.pdf.tsr` certifies `Goel_Spherical_Zone_Inradius_v6.pdf` (SHA-256 `1d8aa89e6b63ab566c73bd07478847a2394b42a020ad6b30e2be9138f3b169a2`) at **`2026-12-28 02:30:23 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `e3192131ad2fda146cb9e1aad5bc1757a8c8bb9f2016a5d5a42db32e3a85c908`) — **Pending Bitcoin confirmation — submitted 2026-12-28 02:30 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Spherical_Zone_Inradius_v6.pdf.ots` certifies `Goel_Spherical_Zone_Inradius_v6.pdf` (SHA-256 `1d8aa89e6b63ab566c73bd07478847a2394b42a020ad6b30e2be9138f3b169a2`) — **Pending Bitcoin confirmation — submitted 2026-12-28 02:30 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25702803
- **GitHub:** https://github.com/david44hello/paper_spherical-zone-inradius/tree/v6
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25702803`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_spherical-zone-inradius/tree/v6`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_spherical-zone-inradius`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_spherical-zone-inradius (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Spherical_Zone_Inradius_v6.pdf` and `Goel_Spherical_Zone_Inradius_v6.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
