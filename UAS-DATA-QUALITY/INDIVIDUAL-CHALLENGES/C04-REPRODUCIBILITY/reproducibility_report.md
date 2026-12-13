# C04 — Reproducibility — GRP-06

| Run | Generation seed | Canonical SHA-256 | Raw SHA-256 | Records |
|---|---|---|---|---|
| run_seedA_1 | 202601 | 8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42 | 4f11b1c6ff6be9497d8cbf116c1195b0094f873d4d305091bccb3860f8cb8c22 | 500 |
| run_seedA_2 | 202601 | 8ad1bc9822c99614f1385cd2797dfb633ac3ab2c39569d1ae66bbee3ff30ac42 | 4f11b1c6ff6be9497d8cbf116c1195b0094f873d4d305091bccb3860f8cb8c22 | 500 |
| run_seedB | 202701 | 09b07ca52d66f5829f693d31745367dde1811b1cf34ce8f91eb43d07324c5119 | 4cdac471aea01bac34dc8a707cd921e640e940bcaceb62cd25f17d39b1d04f37 | 500 |

`generation_seed` mengontrol determinisme Dataset B. `fault_injection_seed` hanya digunakan pada eksperimen fault C01–C03 dan tidak boleh menggantikan seed generator dataset. Hasil `run_seedA_1` dan `run_seedA_2` harus identik, sedangkan `run_seedB` harus berbeda dari Seed A.

## Bukti

- [Seed A 1](run_seedA_1/)
- [Seed A 2](run_seedA_2/)
- [Seed B](run_seedB/)
- [Seed B config](seedB_config.json)

![Perbandingan SHA-256 C04](evidence_c04_sha256_comparison.png)
