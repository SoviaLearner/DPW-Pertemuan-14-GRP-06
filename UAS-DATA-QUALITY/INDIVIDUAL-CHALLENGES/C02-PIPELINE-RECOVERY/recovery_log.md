# C02 — Pipeline Recovery GRP-06

## Identitas

- Kelompok: `GRP-06`
- Dataset: `DS-GRP-06`
- Operator evidence teknis: `M1` — Sovia Wahyuningtyas (`3324600007`)
- Mode: `validation`
- Skenario: `E0`, 5 repetisi

## Hasil recovery

Percobaan awal menghasilkan lima run E0. Untuk mensimulasikan eksekusi terhenti secara terkontrol, hanya file `run_04/run_manifest.json` pada folder isolated challenge yang dihapus. Tidak ada volume Docker, Dataset A, Dataset B, atau hasil eksperimen kelompok yang dihapus.

Setelah perintah `--resume`, hasil aktual adalah:

| Run | Status aktual |
|---:|---|
| 01 | `SKIPPED_ALREADY_COMPLETED` |
| 02 | `SKIPPED_ALREADY_COMPLETED` |
| 03 | `SKIPPED_ALREADY_COMPLETED` |
| 04 | `COMPLETED` |
| 05 | `SKIPPED_ALREADY_COMPLETED` |

Kesimpulannya, resume hanya memulihkan run yang kehilangan manifest dan tidak menimpa run yang telah selesai. Group summary juga mencatat `dataset_immutability_verified = true`, `completed_runs = 5`, dan `failed_runs_count = 0`.

## Pre-recovery inspection

Preflight berhasil memverifikasi konfigurasi GRP-06, Dataset A SHA-256, Python, dan 13 container aktif. Airflow API sehat. Preflight memberi warning bahwa runtime dbt belum tersedia dan database eksperimen belum siap; warning tersebut tidak menghalangi validation-boundary recovery.

## Verifikasi warehouse

Rubrik meminta baseline `warehouse_db` tetap berisi 238 baris. Pada environment ini, database `warehouse_db` memang tersedia, tetapi tabel `gold.fct_canteen_transactions` tidak ada. Karena itu, hasil baseline 238 tidak boleh dibuat-buat atau diklaim PASS. Detail aktual disimpan di [warehouse_verification.log](warehouse_verification.log).

Ini merupakan limitation environment, bukan kegagalan mekanisme `--resume`. Untuk memperoleh skor penuh pada aspek database, jalankan ulang pada environment yang memiliki baseline warehouse utuh.

## Hubungan dengan rubrik

- Operational execution: recovery dijalankan di folder isolated C02 dengan `--resume`.
- Evidence interpretation: status run dibaca langsung dari `group_execution_summary.json`.
- Diagnosis: run 04 dipulihkan, run lain dilewati, sehingga tidak terjadi overwrite.
- Governance: tidak menjalankan `docker compose down -v` dan tidak mengubah database untuk memalsukan 238 baris.

## Evidence

- [Preflight sebelum recovery](preflight_before/01-ENVIRONMENT/preflight_GRP-06.json)
- [Group execution summary](work/GRP-06/group_execution_summary.json)
- [Experiment summary CSV](work/GRP-06/experiment_summary.csv)
- [Run 04 execution log](work/GRP-06/SCN-E0-BASE/run_04/execution_log.txt)
- [Warehouse verification log](warehouse_verification.log)

## Screenshot evidence

Simpan screenshot sesuai instruksi utama di folder ini, kemudian Markdown berikut akan merendernya:

![Pre-recovery inspection](evidence_c02_pre_recovery.png)

![Resume recovery result](evidence_c02_resume.png)

![Warehouse baseline verification](evidence_c02_warehouse_verification.png)
