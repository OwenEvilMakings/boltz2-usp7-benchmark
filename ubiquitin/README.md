# Ubiquitin (Boltz-2 on Colab T4)

Predicted 3D structure and per-residue/pairwise confidence outputs for human **ubiquitin** (76 residues, chain A) generated with **Boltz-2 (`2.2.1`)** on a Google Colab **NVIDIA Tesla T4** GPU (`--model boltz2 --use_msa_server --no_kernels`).

## Input Sequence

```text
MQIFVKTLTGKTITLEVEPSDTIENVKAKIQDKEGIPPDQQRLIFAGKQLEDGRTLSDYNIQKESTLHLVLRLRGG
```

## Scores (`confidence_ubiquitin_model_0.json`)

| Metric | Value |
|---|---|
| `confidence_score` | `0.9356` |
| `ptm` | `0.9212` |
| `complex_plddt` | `0.9392` |
| `complex_pde` | `0.3254` |

## Files

- `ubiquitin_model_0.cif` — Predicted atomic structure in mmCIF format (viewable in UCSF ChimeraX, PyMOL, or [Mol\* Viewer](https://molstar.org/viewer/)).
- `confidence_ubiquitin_model_0.json` — Summary confidence metrics (`confidence_score`, `ptm`, `complex_plddt`, `complex_pde`).
- `plddt_ubiquitin_model_0.npz` — Per-residue pLDDT array (`plddt`, shape `(76,)`).
- `pae_ubiquitin_model_0.npz` — Pairwise Predicted Aligned Error matrix (`pae`, shape `(76, 76)`).
- `pde_ubiquitin_model_0.npz` — Pairwise Predicted Distance Error matrix (`pde`, shape `(76, 76)`).
