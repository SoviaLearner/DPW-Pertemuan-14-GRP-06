# C03 — Data Quality Trade-off — GRP-06

## Gate 10 persen

| Scenario | Run | Invalid | Quarantine rate | Gate | Completeness |
|---|---|---|---|---|---|
| SCN-E2-COMP | 1 | 51 | 10.71% | INVALID_REJECT | 0.952 |
| SCN-E2-COMP | 2 | 55 | 11.46% | INVALID_REJECT | 0.96 |
| SCN-E2-COMP | 3 | 52 | 10.9% | INVALID_REJECT | 0.954 |
| SCN-E2-COMP | 4 | 47 | 9.958% | VALID_PASS | 0.944 |
| SCN-E2-COMP | 5 | 50 | 10.53% | INVALID_REJECT | 0.95 |
| SCN-E4-TIME | 1 | 0 | 0% | VALID_PASS | 1.0 |
| SCN-E4-TIME | 2 | 0 | 0% | VALID_PASS | 1.0 |
| SCN-E4-TIME | 3 | 0 | 0% | VALID_PASS | 1.0 |
| SCN-E4-TIME | 4 | 0 | 0% | VALID_PASS | 1.0 |
| SCN-E4-TIME | 5 | 0 | 0% | VALID_PASS | 1.0 |

Dengan threshold 10%, batch dengan quarantine rate di atas 10% ditolak, sedangkan batch di bawah atau sama dengan 10% diteruskan. Pada E4, quarantine dapat 0% tetapi fault timeliness tetap ada; artinya lolos validator bukan bukti bahwa data sudah memenuhi SLA bisnis.

## Bukti

- [Combined C03 summary](work/GRP-06/combined_experiment_summary.csv)
- [E2 result folder](work/GRP-06/SCN-E2-COMP/)
- [E4 result folder](work/GRP-06/SCN-E4-TIME/)

![Ringkasan trade-off C03](evidence_c03_tradeoff.png)
