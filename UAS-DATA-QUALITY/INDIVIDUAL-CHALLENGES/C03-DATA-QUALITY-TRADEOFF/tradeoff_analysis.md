# C03 — Data Quality Trade-Off GRP-06

## Identitas

- Kelompok: `GRP-06`
- Dataset: `DS-GRP-06`
- Operator evidence teknis: `M1` — Sovia Wahyuningtyas (`3324600007`)
- Dataset size: `500` record
- Gate yang dianalisis: `max_error_rate_percent = 10%`

## Hasil E2 — Completeness

| Run | Valid | Quarantine | Quarantine rate | Completeness | Branch gate 10% |
|---:|---:|---:|---:|---:|---|
| 1 | 425 | 51 | 10.7143% | 0.952 | `INVALID_REJECT` |
| 2 | 425 | 55 | 11.4583% | 0.960 | `INVALID_REJECT` |
| 3 | 425 | 52 | 10.9015% | 0.954 | `INVALID_REJECT` |
| 4 | 425 | 47 | 9.9576% | 0.944 | `VALID_PASS` |
| 5 | 425 | 50 | 10.5263% | 0.950 | `INVALID_REJECT` |

Run 4 menjadi contoh trade-off penting. Jumlah record yang masuk ke quarantine sedikit lebih rendah sehingga rate berada di bawah 10%, dan batch lolos gate walaupun masih membawa masalah completeness. Run lain ditolak karena rate melebihi 10%. Threshold tidak diubah selama percobaan.

## Hasil E4 — Timeliness

| Run | Valid | Quarantine | Quarantine rate | Completeness | Branch gate 10% |
|---:|---:|---:|---:|---:|---|
| 1 | 500 | 0 | 0.0000% | 1.000 | `VALID_PASS` |
| 2 | 500 | 0 | 0.0000% | 1.000 | `VALID_PASS` |
| 3 | 500 | 0 | 0.0000% | 1.000 | `VALID_PASS` |
| 4 | 500 | 0 | 0.0000% | 1.000 | `VALID_PASS` |
| 5 | 500 | 0 | 0.0000% | 1.000 | `VALID_PASS` |

E4 menunjukkan bahwa `quarantine_rate = 0%` bukan berarti data aman untuk pelaporan SLA real-time. Fault timeliness tidak tertangkap oleh validasi baris tunggal, sehingga seluruh record masuk ke output valid meskipun sebagian memiliki keterlambatan atau pelanggaran SLA. Nilai yang tidak tersedia pada CSV/JSON harus diperlakukan sebagai `N/A`, bukan diubah menjadi nol.

## Analisis trade-off

Threshold 10% merupakan gerbang operasional, bukan ukuran sempurna kualitas data. Threshold terlalu ketat, misalnya 2%, dapat menolak banyak batch yang masih dapat digunakan setelah quarantine dan mengurangi completeness. Threshold terlalu longgar, misalnya 25%, dapat meloloskan terlalu banyak data bermasalah sehingga dashboard dan keputusan bisnis terkontaminasi.

Pada E2, branch keputusan berubah hanya karena proporsi record yang terdeteksi berbeda. Pada E4, gate selalu `VALID_PASS` karena validator tidak mengenali dimensi timeliness. Karena itu, timeliness perlu diperiksa dengan event-time/watermark dan SLA rule terpisah, bukan hanya mengandalkan quarantine rate.

## Hubungan dengan rubrik

- Angka diambil dari summary CSV aktual, bukan perkiraan.
- `quarantine_rate` dibedakan dari Data Accuracy dan tidak disamakan dengan classifier accuracy.
- Threshold produksi tidak dimodifikasi.
- Risiko false pass dan false rejection dijelaskan pada level teknis dan bisnis.
- Nilai yang tidak tersedia dipertahankan sebagai `N/A`.

## Evidence

- [Combined summary CSV](work/GRP-06/combined_experiment_summary.csv)
- [E2 summary CSV](work/GRP-06/e2_experiment_summary.csv)
- [E4 summary CSV](work/GRP-06/e4_experiment_summary.csv)
- [E2 group execution JSON](work/GRP-06/e2_group_execution_summary.json)
- [E4 group execution JSON](work/GRP-06/e4_group_execution_summary.json)
- [E2 run 01 valid output](work/GRP-06/SCN-E2-COMP/run_01/valid_output.json)
- [E2 run 01 quarantine output](work/GRP-06/SCN-E2-COMP/run_01/quarantine_output.json)
- [E2 run 01 execution log](work/GRP-06/SCN-E2-COMP/run_01/execution_log.txt)
- [E4 run 01 execution log](work/GRP-06/SCN-E4-TIME/run_01/execution_log.txt)

## Screenshot evidence

![E2 dan E4 threshold trade-off](evidence_c03_threshold_tradeoff.png)

![Contoh quarantine E2](evidence_c03_quarantine_sample.png)
