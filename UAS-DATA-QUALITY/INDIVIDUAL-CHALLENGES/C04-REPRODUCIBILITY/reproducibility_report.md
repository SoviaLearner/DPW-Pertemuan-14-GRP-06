# C04 — Reproducibility Report — GRP-06

## Identitas

- **Group ID:** `GRP-06`
- **Dataset ID:** `DS-GRP-06`
- **Group date:** `2026-11-27`
- **Seed A:** `202601`
- **Seed B:** `202701`
- **Target records:** `500`

> Catatan: percobaan ini dibuat di workspace GRP-06 sebagai bukti teknis. Untuk evidence individu, setiap anggota tetap perlu menjalankan ulang tiga generate ini di environment masing-masing dan mencantumkan NIM pelaksana.

## Perbandingan SHA-256 Aktual

| Run | Generation seed | Record | Raw file SHA-256 | Canonical records SHA-256 | Hasil |
|---|---:|---:|---|---|---|
| `run_seedA_1` | `202601` | `500` | `4f11b1c6ff6be9497d8cbf116c1195b0094f873d4d305091bccb3860f8cb8c22` | `8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42` | Valid |
| `run_seedA_2` | `202601` | `500` | `4f11b1c6ff6be9497d8cbf116c1195b0094f873d4d305091bccb3860f8cb8c22` | `8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42` | Valid |
| `run_seedB` | `202701` | `500` | `4cdac471aea01bac34dc8a707cd921e640e940bcaceb62cd25f17d39b1d04f37` | `09b07ca52d66f5829f693d31745367dde1811b1cf34ce8f91eb43d07324c5119` | Valid |

Dataset resmi GRP-06 di `01-ENVIRONMENT/generated/` memiliki seed A dan kedua SHA-256 yang sama dengan `run_seedA_1` dan `run_seedA_2`.

## Analisis

1. `run_seedA_1` dan `run_seedA_2` identik secara byte (`raw_file_sha256` sama) dan identik secara isi (`canonical_records_sha256` sama). Ini membuktikan generator deterministik ketika `group_date`, `target_records`, `dataset_id`, dan `generation_seed` sama.
2. `run_seedB` tetap menghasilkan 500 record valid dan 0 error, tetapi kedua SHA-256 berubah. Perubahan seed menghasilkan dataset berbeda secara deterministik, bukan dataset rusak.
3. `raw_file_sha256` memeriksa byte file CSV, sedangkan `canonical_records_sha256` memeriksa isi record dalam serialisasi kanonik. Hash kanonik membantu membandingkan isi lintas format whitespace/penyimpanan.
4. `generation_seed` mengontrol pembangkitan Dataset B dan harus tetap sama antaranggota. `fault_injection_seed` adalah seed terpisah untuk membuat variasi error pada E0–E4; keduanya tidak boleh dicampur.

## Bukti

- [Manifest Dataset B resmi GRP-06](../../01-ENVIRONMENT/generated/GRP-06/GRP-06_dataset_manifest.json)
- [Manifest seed A run 1](run_seedA_1/GRP-06_dataset_manifest.json)
- [Manifest seed A run 2](run_seedA_2/GRP-06_dataset_manifest.json)
- [Manifest seed B](run_seedB/GRP-06_dataset_manifest.json)
- [CSV seed A run 1](run_seedA_1/GRP-06_DS-GRP-06.csv)
- [CSV seed A run 2](run_seedA_2/GRP-06_DS-GRP-06.csv)
- [CSV seed B](run_seedB/GRP-06_DS-GRP-06.csv)
- [Config seed B](seedB_config.json)

## Kesimpulan

Seed A yang sama menghasilkan Dataset B GRP-06 yang sama persis dengan dataset resmi kelompok. Seed B menghasilkan dataset berbeda tetapi tetap valid. Karena itu, keempat anggota harus memakai Dataset B resmi dan tidak boleh membangkitkan ulang dataset kelompok dengan seed berbeda.

## Screenshot evidence

![Perbandingan SHA-256 C04](evidence_c04_sha256_comparison.png)
