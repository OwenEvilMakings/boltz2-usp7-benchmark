# USP7 Boltz-2 T4 Benchmark (`usp7-benchmark`)

Reproducible **Boltz-2 (`2.2.1`)** structure and binding-affinity benchmark comparing three complexes of the human **USP7 catalytic domain** (UniProt `Q93009`, residues 208–560) on a Google Colab **NVIDIA Tesla T4** GPU (`15360 MiB` VRAM).

## Benchmark Runs

| Run | YAML | Complex | Affinity Enabled |
|---|---|---|---|
| 1 | `01_usp7_ubiquitin.yaml` | USP7 (208–560, 353 aa) + Ubiquitin (76 aa) | No (protein–protein) |
| 2 | `02_usp7_ft671.yaml` | USP7 (208–560) + **FT671** (PubChem CID `121457027`, USP7 inhibitor) | Yes (`binder: B`) |
| 3 | `03_usp7_aspirin.yaml` | USP7 (208–560) + **Aspirin** (PubChem CID `2244`, negative control) | Yes (`binder: B`) |

## Results Summary

All three predictions ran sequentially on a Colab Tesla T4 with `--model boltz2 --use_msa_server --no_kernels`:

| Target | Wall Time | `confidence_score` | `ptm` | `iptm` | `complex_plddt` | `complex_ipde` | `affinity_pred_value` ($\log_{10}\text{IC}_{50}\text{ in }\mu\text{M}$) | Implied $\text{IC}_{50}$ | `affinity_probability_binary` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **USP7 + Ubiquitin** | 367s | `0.9488` | `0.9545` | `0.9583` | `0.9464` | `0.6820` | — | — | — |
| **USP7 + FT671** | 375s | `0.9539` | `0.9570` | `0.9565` | `0.9532` | `0.8173` | `0.2645` | ~`1.84 μM` | `0.2452` |
| **USP7 + Aspirin** | 329s | `0.9237` | `0.9502` | `0.8287` | `0.9475` | `2.8067` | `2.5375` | ~`344.78 μM` | `0.3038` |

## Files

- `Q93009.fasta`, `usp7_208_560.fasta` — Full-length human USP7 UniProt sequence and extracted catalytic domain (residues 208–560).
- `01_usp7_ubiquitin.yaml`, `02_usp7_ft671.yaml`, `03_usp7_aspirin.yaml` — Boltz-2 input YAML configurations.
- `run_benchmark.sh`, `launch.py`, `payload.tgz` — Remote Colab T4 execution script and detached launcher.
- `job.log`, `remote_job.log` — Complete remote execution logs showing CUDA (`Tesla T4`), MSA generation, and per-run timings.
