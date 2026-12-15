# LAPORAN AKHIR EKSPERIMEN UAS DATA QUALITY - GRP-06

> Status laporan: **FINAL TEKNIS**. Seluruh 30 run telah dikonsolidasikan setelah perbaikan normalisasi checksum experiment matrix dan perbaikan resolusi port PostgreSQL host pada full-stack runner.

## 1. Identitas Kelompok dan Reproduksibilitas

- Group ID: `GRP-06`
- Dataset ID: `DS-GRP-06`
- Tanggal dataset: `2026-11-27`
- Generation seed: `202601`
- Jumlah data: `500`
- M1: Sovia Wahyuningtyas
- M2: Nicolaus Prima Dharma Nugroho
- M3: Dave Benaya Walujo
- M4: Zarah Berliana Erinawati

## 2. Dataset Identity dan Checksum

| Atribut | Dataset B |
|---|---|
| Dataset ID | `DS-GRP-06` |
| Jumlah record | 500 |
| Raw SHA-256 | `4f11b1c6ff6be9497d8cbf116c1195b0094f873d4d305091bccb3860f8cb8c22` |
| Canonical SHA-256 | `8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42` |

## 3. Environment dan Status Eksekusi

Preflight GRP-06 berstatus `PASS` dengan klasifikasi `READY_WITH_LIMITATION`. Python 3.12.6, pydantic 2.11.4, 13 container aktif, Airflow `HEALTHY`, dbt `READY`, dan `warehouse_exp_db` `READY`. Keterbatasan environment yang tercatat adalah ruang disk rendah.

Inventory artefak yang tersedia:

| Mode | Jumlah |
|---|---:|
| Validation | 25 run (M1=7, M2=6, M3=6, M4=6) |
| Full-stack | 5 run (M1=2, M2=1, M3=1, M4=1) |

Keempat manifest full-stack anggota melaporkan `overall_status=COMPLETED`. Ini berbeda dari status branch bisnis pada skenario tertentu, misalnya E2 yang dapat `REJECTED` karena gate quarantine. M2 full-stack selesai dengan Airflow `success`, `Failed=0`, dan `DatasetImmutable=True`.

## 4. Ringkasan Hasil E0-E4

> Tabel ini adalah agregasi dari 25 validation run aktual. Manifest konsolidasi juga memverifikasi 5 full-stack run secara terpisah.

| Scenario | Run | Status per run | Valid | Quarantine | TP | FP | TN | FN | Recall |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| E0 Baseline | 5 | 5 SUCCESS | 2500 | 0 | 0 | 0 | 2500 | 0 | N/A |
| E1 Accuracy | 5 | 5 SUCCESS | 2276 | 224 | 224 | 0 | 2125 | 151 | 0.5973 |
| E2 Completeness | 5 | 4 REJECTED, 1 SUCCESS | 2125 | 255 | 255 | 0 | 2125 | 0 | 1.0000 |
| E3 Consistency | 5 | 5 SUCCESS | 2500 | 0 | 0 | 0 | 2125 | 375 | 0.0000 |
| E4 Timeliness | 5 | 5 SUCCESS | 2500 | 0 | 0 | 0 | 2125 | 375 | 0.0000 |

### E0 - Baseline

Semua data normal diterima. Validasi `SUCCESS/VALID` pada 5/5 run, valid=500 per run, quarantine=0, false positive=0.

### E1 - Accuracy

Validator menemukan 224 fault dari lima run. Tidak ada false positive. Recall agregat deskriptif adalah 0.5973. FN=151 menunjukkan sebagian fault isi yang lebih semantik masih lolos.

### E2 - Completeness

Semua fault completeness terdeteksi. Keputusan pipeline mengikuti gate 10%: empat run di atas 10% ditolak, satu run 9.9576% diteruskan.

### E3 - Consistency

Quarantine=0 pada lima run dan recall=0.0. Ini konsisten dengan keterbatasan validator stateless untuk fault lintas-record.

### E4 - Timeliness

Quarantine=0 pada lima run dan recall=0.0. Fault timeliness tidak tertangkap pada boundary validator dan memerlukan pemeriksaan SLA/arrival lag khusus.

## 5. Analisis dan Keterbatasan

Hasil valid per run menunjukkan bahwa sistem mampu menjalankan seluruh alokasi 25 validation run dan 5 full-stack run. Perbaikan pada `experiments/multi_env.py` membuat checksum matrix stabil terhadap BOM dan perbedaan line ending Windows. Artefak M2 kemudian diregenerasi dengan checksum `8da30c71141a2f53b83c30134175bc3a9ca253d123e104c39ba4c7cc17467e3f`, sama dengan M1, M3, dan M4. Merge resmi berhasil dengan `evaluation_valid=true`, `conservation_valid=true`, 25 validation, dan 5 full-stack.

## 6. Quality Score dan Longitudinal Score

- WQS: `BLOCKED_PENDING_LECTURER_APPROVAL`
- LWQS: `NOT_AVAILABLE`
- QSD: `NOT_AVAILABLE`

Tidak ada skor dummy yang dibuat. `uas-analyze.ps1` telah dijalankan setelah merge berhasil; WQS tetap menunggu persetujuan bobot dosen.

## 7. Bukti dan Lampiran

- Preflight: `UAS-DATA-QUALITY/01-ENVIRONMENT/preflight_GRP-06.json`
- Log E0: `UAS-DATA-QUALITY/02-BASELINE/GRP-06/observation_log.md`
- Log E1: `UAS-DATA-QUALITY/03-ACCURACY/GRP-06/observation_log.md`
- Log E2: `UAS-DATA-QUALITY/04-COMPLETENESS/GRP-06/observation_log.md`
- Log E3: `UAS-DATA-QUALITY/05-CONSISTENCY/GRP-06/observation_log.md`
- Log E4: `UAS-DATA-QUALITY/06-TIMELINESS/GRP-06/observation_log.md`
- Bukti E0/E1 M1: `UAS-DATA-QUALITY/08-REPORTING/evidence_screenshots/M1-Sovia/`
- Manifest merge: `experiments/results/GRP-06/multi_env_consolidation_manifest.json`
- Quality score: `UAS-DATA-QUALITY/07-QUALITY-SCORE/GRP-06/score_manifest.json`
- Bukti screenshot merge: `UAS-DATA-QUALITY/08-REPORTING/evidence_screenshots/M1-Sovia/M1_06_merge.png`

## 8. Tindak Lanjut

Sovia perlu mengambil screenshot manifest merge yang sudah valid, meninjau perubahan, lalu melakukan commit dan push ke `main`. File `.env`, password, dan secret tetap tidak boleh di-stage.
