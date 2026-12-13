# C01 — Fault Diagnosis — GRP-06

## Identitas

- **Mahasiswa:** Sovia Wahyuningtyas (`3324600007`)
- **Member:** `M1`
- **Dataset:** `GRP-06` / canonical SHA-256 `8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42`
- **Folder terisolasi:** `INDIVIDUAL-CHALLENGES/C01-FAULT-DIAGNOSIS/work/`

## Hasil aktual

| Skenario | Quarantine | TP | FN | Recall | Pipeline |
|---|---|---|---|---|---|
| E1 Accuracy | 47 | 47 | 28 | 0.6267 | SUCCESS |
| E3 Consistency | 0 | 0 | 75 | 0.0 | SUCCESS |

E1 menunjukkan validator berhasil menangkap fault yang dapat diperiksa dari satu record, tetapi fault semantik dapat lolos sebagai false negative. E3 menghasilkan false negative lintas-record karena pemeriksaan konsistensi antar-record belum dilakukan oleh validator baris-tunggal. Dampaknya adalah duplikasi atau konflik relasional dapat diteruskan ke Bronze/Silver/Gold.

## Bukti

- [Combined experiment summary](work/GRP-06/combined_experiment_summary.csv)
- [E1 quarantine](work/GRP-06/SCN-E1-ACC/run_01/quarantine_output.json)
- [E3 result](work/GRP-06/SCN-E3-CONS/run_01/experiment_result.json)

![Ringkasan metrik C01](evidence_c01_metrics.png)
