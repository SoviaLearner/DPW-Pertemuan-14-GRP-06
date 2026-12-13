# C01 — Fault Diagnosis GRP-06

## Identitas percobaan

- Kelompok: `GRP-06`
- Dataset: `DS-GRP-06`
- Member evidence teknis: `M1` — Sovia Wahyuningtyas (`3324600007`)
- Dataset canonical SHA-256: `8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42`
- Mode: `validation`, `run_01`, 500 record

> Catatan: C01 adalah challenge individual. Hasil ini merupakan trial M1 di workspace kelompok. M2, M3, dan M4 tetap perlu menjalankan perintah yang sama di komputer masing-masing untuk evidence individual.

## Ringkasan hasil

| Skenario | Injected fault | Valid | Quarantine | TP | FN | Recall | Kesimpulan |
|---|---:|---:|---:|---:|---:|---:|---|
| E1 Accuracy | 75 | 453 | 47 | 47 | 28 | 0.6267 | Error aritmetika, enum, dan quantity tertangkap; fault semantik katalog masih lolos. |
| E3 Consistency | 75 | 500 | 0 | 0 | 75 | 0.0000 | Semua konflik lintas-record lolos karena validator hanya memeriksa satu baris. |

## Analisis E1 — Accuracy

Pada E1, validator mengkarantina 47 dari 75 record fault. Confusion matrix menunjukkan `TP=47`, `FN=28`, `FP=0`, dan `TN=425`. Precision dan specificity bernilai 1.0, sehingga record yang ditolak memang fault; masalahnya adalah sebagian fault tidak terdeteksi.

Fault yang tertangkap adalah kesalahan yang dapat diperiksa dari satu record, seperti `total_amount` tidak sama dengan `quantity * unit_price`, nilai enum tidak valid, dan quantity di luar batas. Contoh bukti quarantine:

```json
{
  "transaction_id": "TXN-20261127-D338Y",
  "quantity": 1,
  "unit_price": 10000.0,
  "total_amount": 22500.0,
  "error": "total_amount ... does not match quantity * unit_price"
}
```

Sebanyak 28 fault lolos karena berupa kesalahan semantik, misalnya `E1_SEMANTIC_UNKNOWN_ITEM` dan `E1_SEMANTIC_PRICE_MISMATCH`. Nilai tersebut masih memenuhi tipe data dan kontrak dasar, tetapi tidak sesuai katalog menu/harga bisnis. Jika diteruskan ke Bronze/Silver/Gold, data dapat terlihat valid secara teknis tetapi menghasilkan laporan penjualan dan analisis harga yang salah.

## Analisis E3 — Consistency

Pada E3, terdapat 75 fault dan tidak ada satupun yang masuk quarantine. Hasilnya `TP=0`, `FN=75`, `quarantine=0`, dan `recall=0.0`.

Penyebabnya adalah fault E3 memerlukan perbandingan antar-record atau referensi relasional: duplicate conflict, ketidaksesuaian nama stall, ketidaksesuaian mahasiswa-major, dan ketidaksesuaian menu-stall. `BatchValidator` yang digunakan pada percobaan ini hanya melakukan validasi per-record, sehingga setiap baris yang dilihat sendirian masih tampak memenuhi schema.

Contoh false negative: `transaction_id` `TXN-20261127-3G1SD` muncul lebih dari sekali dengan kombinasi mahasiswa, stall, menu, dan nilai transaksi yang berbeda. Karena pemeriksaan duplikasi dan konsistensi relasional belum dilakukan, kedua baris tetap masuk `valid_output.json`.

Dampak hilirnya adalah jumlah transaksi dapat terhitung ganda, agregasi pendapatan dapat berubah, relasi mahasiswa–jurusan dan menu–stall menjadi tidak dapat dipercaya, serta dashboard Gold dapat menyajikan insight yang keliru.

## Kesimpulan diagnosis

Komponen `BatchValidator` dan quarantine writer bekerja untuk fault yang terlihat dari satu record. Namun, coverage validasi belum mencakup business rule dan hubungan antar-record. Perbaikan yang tepat adalah menambahkan tahap validasi dataset-level setelah validasi schema, meliputi pemeriksaan uniqueness `transaction_id`, referensi katalog menu/harga/stall, dan konsistensi mahasiswa–major. File validator utama tidak diubah selama percobaan.

## Evidence

- [Execution log E1](work/GRP-06/SCN-E1-ACC/run_01/execution_log.txt)
- [Combined experiment summary CSV](work/GRP-06/combined_experiment_summary.csv)
- [Quarantine E1](work/GRP-06/SCN-E1-ACC/run_01/quarantine_output.json)
- [Experiment result E1](work/GRP-06/SCN-E1-ACC/run_01/experiment_result.json)
- [Execution log E3](work/GRP-06/SCN-E3-CONS/run_01/execution_log.txt)
- [Quarantine E3](work/GRP-06/SCN-E3-CONS/run_01/quarantine_output.json)
- [Experiment result E3](work/GRP-06/SCN-E3-CONS/run_01/experiment_result.json)
- [Valid output E3](work/GRP-06/SCN-E3-CONS/run_01/valid_output.json)

Log, JSON hasil, confusion matrix, dan quarantine adalah evidence utama C01. Screenshot terminal ditambahkan sebagai bukti proses eksekusi.

## Screenshot evidence

![Validasi Dataset A dan test Layer 1](evidence_data_batch_validation.png)

![Metrik diagnosis C01](evidence_c01_metrics.png)
