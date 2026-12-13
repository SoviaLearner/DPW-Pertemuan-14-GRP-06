# C02 — Pipeline Recovery — GRP-06

## Hasil aktual

| Run | Status |
|---|---|
| 1 | SKIPPED_ALREADY_COMPLETED |
| 2 | SKIPPED_ALREADY_COMPLETED |
| 3 | SKIPPED_ALREADY_COMPLETED |
| 4 | COMPLETED |
| 5 | SKIPPED_ALREADY_COMPLETED |

`--resume` dipakai untuk memulihkan run yang belum lengkap dan melewati run yang manifest-nya sudah valid. Dataset tetap immutable menurut `group_execution_summary.json`. Verifikasi `warehouse_db` dilaporkan apa adanya di [warehouse_verification.log](warehouse_verification.log); tidak ada klaim angka yang tidak tersedia pada environment.

## Bukti

- [Group execution summary](work/GRP-06/group_execution_summary.json)
- [Warehouse verification](warehouse_verification.log)

![Ringkasan recovery C02](evidence_c02_recovery.png)
