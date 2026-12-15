# Observation Log - GRP-06 - E2 Completeness

## Identitas

- Group ID: `GRP-06`
- Dataset ID: `DS-GRP-06`
- Scenario: `SCN-E2-COMP`
- Pelaksana: M2 R01-R03 dan M3 R04-R05
- Mode: validation

## Hasil aktual

| Run | Member | Status | Input | Valid | Quarantine | Rate | Completeness |
|---:|---|---|---:|---:|---:|---:|---:|
| R01 | M2 | REJECTED | 476 | 425 | 51 | 10.7143% | 0.952 |
| R02 | M2 | REJECTED | 480 | 425 | 55 | 11.4583% | 0.960 |
| R03 | M2 | REJECTED | 477 | 425 | 52 | 10.9015% | 0.954 |
| R04 | M3 | SUCCESS | 472 | 425 | 47 | 9.9576% | 0.944 |
| R05 | M3 | REJECTED | 475 | 425 | 50 | 10.5263% | 0.950 |

Gate 10% terlihat jelas: run dengan quarantine rate di atas 10% ditolak, sedangkan R04 yang berada di bawah 10% diteruskan. Semua fault completeness pada run ini terdeteksi sebagai TP.

## Bukti

- `member_M2/results/GRP-06/SCN-E2-COMP`
- `member_M3/results/GRP-06/SCN-E2-COMP`
- `experiment_summary.csv` pada masing-masing folder anggota
