# Observation Log - GRP-06 - E1 Accuracy

## Identitas

- Group ID: `GRP-06`
- Dataset ID: `DS-GRP-06`
- Scenario: `SCN-E1-ACC`
- Pelaksana: M1 R01-R02 dan M2 R03-R05
- Mode: validation

## Hasil aktual

| Run | Member | Status | Quarantine | TP | FP | TN | FN | Recall |
|---:|---|---|---:|---:|---:|---:|---:|---:|
| R01 | M1 | SUCCESS | 47 (9.4%) | 47 | 0 | 425 | 28 | 0.6267 |
| R02 | M1 | SUCCESS | 49 (9.8%) | 49 | 0 | 425 | 26 | 0.6533 |
| R03 | M2 | SUCCESS | 45 (9.0%) | 45 | 0 | 425 | 30 | 0.6000 |
| R04 | M2 | SUCCESS | 38 (7.6%) | 38 | 0 | 425 | 37 | 0.5067 |
| R05 | M2 | SUCCESS | 45 (9.0%) | 45 | 0 | 425 | 30 | 0.6000 |

Agregat deskriptif lima run: TP=224, FP=0, TN=2125, FN=151, recall=0.5973. Nilai ini belum menjadi quality-score final karena konsolidasi provenance belum lolos.

## Diagnosis

Validator menangkap kesalahan aritmetika, range, dan enum yang terlihat pada record. Sebagian fault semantik masih dapat lolos sebagai FN karena pemeriksaan katalog atau aturan lintas-record tidak dilakukan pada boundary validator.

## Bukti

- `member_M1/results/GRP-06/SCN-E1-ACC/run_01` dan `run_02`
- `member_M2/results/GRP-06/SCN-E1-ACC/run_03` sampai `run_05`
- `08-REPORTING/evidence_screenshots/M1-Sovia/M1_E1_validation.png`
- `08-REPORTING/evidence_screenshots/M1-Sovia/E1_quarantine.png`
- Matriks gabungan final: `PENDING - menunggu regenerasi M2 dengan matrix checksum yang sama`
