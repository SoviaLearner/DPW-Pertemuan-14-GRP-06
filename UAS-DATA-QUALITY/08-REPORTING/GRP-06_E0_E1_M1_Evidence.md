# GRP-06 — E0/E1 Evidence Addendum (M1 Sovia)

> Angka di bagian ini berasal dari `member_M1/results/GRP-06/experiment_summary.csv`.
> E1 gabungan kelompok belum final karena artefak Nicolaus (M2 R03–R05) belum tersedia di checkout ini.

## 5.1 E0 — Baseline

- **Fault rate:** 0%
- **Validation status:** `SUCCESS / VALID` untuk 5/5 run (R01–R05)
- **False positive:** `0`
- **Data valid:** `2500` total, atau `500` per run
- **Data quarantine:** `0` total, atau `0` per run

E0 menggunakan data normal tanpa kesalahan. Seluruh lima run diterima validator dan tidak ada record yang masuk quarantine, sehingga pada hasil M1 tidak terlihat false positive.

![E0 validation](evidence_screenshots/M1-Sovia/M1_E0_validation.png)

![Log E0](evidence_screenshots/M1-Sovia/M1_E0_log.png)

## 5.2 E1 — Accuracy (hasil M1 sementara)

Sovia menjalankan E1 R01–R02. Nilai berikut adalah agregat dua run M1, bukan matriks final lima run kelompok:

| Metrik | Nilai |
|---|---:|
| TP | 96 |
| FP | 0 |
| TN | 850 |
| FN | 54 |
| Recall | 0.6400 |
| Quarantine | 96 |

![E1 M1 validation](evidence_screenshots/M1-Sovia/M1_E1_validation.png)

![E1 confusion matrix M1 partial](evidence_screenshots/M1-Sovia/E1_confusion_matrix.png)

![E1 quarantine](evidence_screenshots/M1-Sovia/E1_quarantine.png)

**Bukti M2:** `M2_E1_validation.png` harus berasal dari Nicolaus setelah ia menjalankan E1 R03–R05 dan mengirim branch `member-m2`. Setelah itu angka TP/FP/TN/FN/Recall final harus dihitung ulang dari lima run E1.
