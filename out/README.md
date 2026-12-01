# USP7 Benchmark Outputs (`out/`)

Boltz-2 (`2.2.1`) prediction outputs downloaded from the Google Colab **NVIDIA Tesla T4** benchmark runs (`--model boltz2 --use_msa_server --no_kernels`).

## Contents

- `01_usp7_ubiquitin/` — USP7 catalytic domain (`Q93009` residues 208–560) + ubiquitin (76 aa) protein–protein complex.
- `02_usp7_ft671/` — USP7 catalytic domain + **FT671** (known selective USP7 inhibitor, PubChem CID `121457027`), with affinity prediction enabled.
- `03_usp7_aspirin/` — USP7 catalytic domain + **aspirin** (negative control, PubChem CID `2244`), with affinity prediction enabled.
- `02_usp7_ft671_pred.tgz`, `03_usp7_aspirin_pred.tgz` — Compressed result archives downloaded from Colab.

## Per-Target Subdirectory Layout

Each `boltz_results_<target>/` folder contains:

- `predictions/<target>/<target>_model_0.cif` — Predicted 3D complex structure (mmCIF).
- `predictions/<target>/confidence_<target>_model_0.json` — Structure and interface confidence metrics (`confidence_score`, `ptm`, `iptm`, `complex_plddt`, `complex_iplddt`, `complex_ipde`).
- `predictions/<target>/affinity_<target>.json` — Binding affinity outputs (`affinity_pred_value`, `affinity_probability_binary`) for the two ligand runs.
- `predictions/<target>/{plddt,pae,pde}_*.npz` — Per-residue and pairwise error/confidence arrays.
- `msa/` & `processed/` — ColabFold MMseqs2 alignments and preprocessed Boltz-2 inputs.

## Score Summary

| Target | `confidence_score` | `ptm` | `iptm` | `complex_plddt` | `complex_ipde` | `affinity_pred_value` ($\log_{10}\text{IC}_{50}\text{ in }\mu\text{M}$) | Implied $\text{IC}_{50}$ | `affinity_probability_binary` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `01_usp7_ubiquitin` | `0.9488` | `0.9545` | `0.9583` | `0.9464` | `0.6820` | — | — | — |
| `02_usp7_ft671` | `0.9539` | `0.9570` | `0.9565` | `0.9532` | `0.8173` | `0.2645` | ~`1.84 μM` | `0.2452` |
| `03_usp7_aspirin` | `0.9237` | `0.9502` | `0.8287` | `0.9475` | `2.8067` | `2.5375` | ~`344.78 μM` | `0.3038` |
