# Observation Log - GRP-06 - E3 Consistency

## Identitas

- Group ID: `GRP-06`
- Dataset ID: `DS-GRP-06`
- Scenario: `SCN-E3-CONS`
- Pelaksana: M3 R01-R04 dan M4 R05
- Mode: validation

## Hasil aktual

Seluruh lima run berstatus `SUCCESS`, menerima 500 record, dan memiliki quarantine rate 0.0%. Metrik agregat yang teramati adalah TP=0, FP=0, TN=2125, FN=375, sehingga recall=0.0.

## Diagnosis

Hasil ini menunjukkan keterbatasan validator stateless pada pemeriksaan konsistensi antar-record atau relasi lintas entitas. Data dapat lolos validasi baris-tunggal walaupun fault consistency berada pada hubungan antar-record.

## Bukti

- `member_M3/results/GRP-06/SCN-E3-CONS`
- `member_M4/results/GRP-06/SCN-E3-CONS`
- `experiment_summary.csv` pada masing-masing folder anggota
