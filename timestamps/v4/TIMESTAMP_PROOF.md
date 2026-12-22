# Cryptographic Timestamp Proof — paper_spherical-zone-inradius (v4)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_spherical-zone-inradius (v4)`
- **Proof Package Generated:** `2026-12-22 17:09:25 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `dfc1a57983d54a691a5e7a0fcb12d8ad254fc82cb9271c1f0cb9ff42dc8f7d3c`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-22 17:09:19 UTC** (signed by DigiCert, serial `0x7AD6E196046D49A58CEA1F548F245033`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-22 17:09 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_Spherical_Zone_Inradius_v4.pdf` | 419,815 | `066c2ffd4e11983b41a2b40869d79325bf53d3f6fe60eba41e569e261a207098` |
| `Goel_Spherical_Zone_Inradius_v4.tex` | 53,451 | `aea1ad694ee97e98ee0da72e16d2c401c4a959f107e1c1ff2d279467003ecf95` |
| `Goel_Spherical_Zone_Inradius_v4_source.zip` | 20,167 | `f80aa0b88a8d3c9491f105b9aee298733bc624944f31ff6a52430643879f4f6a` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `dfc1a57983d54a691a5e7a0fcb12d8ad254fc82cb9271c1f0cb9ff42dc8f7d3c`) at **`2026-12-22 17:09:19 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_Spherical_Zone_Inradius_v4.pdf.tsr` certifies `Goel_Spherical_Zone_Inradius_v4.pdf` (SHA-256 `066c2ffd4e11983b41a2b40869d79325bf53d3f6fe60eba41e569e261a207098`) at **`2026-12-22 17:09:19 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `dfc1a57983d54a691a5e7a0fcb12d8ad254fc82cb9271c1f0cb9ff42dc8f7d3c`) — **Pending Bitcoin confirmation — submitted 2026-12-22 17:09 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_Spherical_Zone_Inradius_v4.pdf.ots` certifies `Goel_Spherical_Zone_Inradius_v4.pdf` (SHA-256 `066c2ffd4e11983b41a2b40869d79325bf53d3f6fe60eba41e569e261a207098`) — **Pending Bitcoin confirmation — submitted 2026-12-22 17:09 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25536390
- **GitHub:** https://github.com/david44hello/paper_spherical-zone-inradius/tree/v4
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25536390`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_spherical-zone-inradius/tree/v4`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_spherical-zone-inradius`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_spherical-zone-inradius (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_Spherical_Zone_Inradius_v4.pdf` and `Goel_Spherical_Zone_Inradius_v4.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
