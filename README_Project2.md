# Project 2 — Generative Design against SaDHFR

## Target protein and reference ligand

- **Target:** *Staphylococcus aureus* dihydrofolate reductase (SaDHFR)
- **Structure:** PDB **2W9G**, chain A, X-ray structure (1.95 Å)
- **Receptor:** Protein with the **NADPH** cofactor retained (ternary complex)
- **Reference ligand:** **Trimethoprim (TMP)**, co-crystallised in 2W9G
- **Key binding-site residue:** Asp27

## Workflow

The steps below follow the numbering of the Project2 folders.

| Folder | Workflow step | Result / status |
|---|---|---|
| `01_receptor` | Prepare SaDHFR structure (2W9G) with NADPH | ✓ 1,605-atom receptor (1,550 protein + 55 NADPH); 86 waters removed; Lys158 rebuilt |
| `02_reference_ligand` | Prepare crystal reference ligand (trimethoprim) | ✓ 21 heavy atoms, no altloc; docking input 40 atoms, charge +1 (N1 protonated) |
| `03_Self-Dock & LigRMSD` | Self-docking validation (LigRMSD) | Best pose here was pose 10 as it passed ≤ 2.0 Å criterion and having 1.94 Å at rank 10, score −6.70 kcal/mol (used as the score cutoff in step 11) |
| `04_known_actives` | Collect known SaDHFR active compounds | ✓ 161 records processed; 69 actives retained |
| `05_decoys` | Generate DeepCoy decoys | ✓ 3,150 decoys |
| `06_dock_active_decoy` | Dock actives and decoys; benchmark the docking/filtering approach | ✓ 54 actives + 1,890 decoys; Vina ROC-AUC 0.6551; Asp27 criterion EF 27.0× |
| `07_generation_reinvent4` | Generate molecules using REINVENT4 Mol2Mol | ✓ 32,587 generated; 27,783 retained after the Tanimoto 0.5–0.8 cut |
| `08_a_admet + SA filtering` | Apply ADMET-AI and synthetic-accessibility filters | ✓ 27,783 → 20,879 → 20,869 |
| `08_b_SilicoTox` | Apply SilicoTox toxicity filter | ✓ 20,869 → 20,731 (6 toxic + 132 moderate) |
| `09_pharmacophore tier + scaffold cap` | Apply pharmacophore tiers, then a maximum of five molecules per Bemis–Murcko scaffold | ✓ 20,731 → 20,298 → 5,893; full drop ledger for all 14,838 removed molecules |
| `10_docking` | Dock the 5,893 generated molecules against 2W9G + NADPH | ✓ 5,893 scored, 0 missing |
| `11a_Novelty` | Novelty check against ChemDiv and ChEMBL | ✓ ChemDiv 1,205 → 1,205; ChEMBL 1,205 → 1,200 (5 connectivity matches) |
| `11_final_filtering` | Interaction filtering, novelty, GNINA rescoring, candidate selection, protonation review | ✓ 5,893 → 577 → 10 → 5 |
| `12_md` | Molecular dynamics | ✓ 5 candidates × 2 replicas = 10 runs, complete (`MD_input`, `MD_Out`, `MD_plots_R1_R2`) |
| `13_fep` | Free-energy perturbation | ✓ 5 candidates, 20 λ windows each (`FEP_In`, `FEP_Out`) |
| `14_MM_GBSA` | MM-GBSA binding-energy analysis | ✓ 10 runs (5 candidates × 2 replicas) |

## Main filtering funnel

| Stage | In | Out | Removed |
|---|---|---|---|
| REINVENT4 Mol2Mol, Tanimoto 0.5–0.8 | 32,587 | 27,783 | 4,804 |
| ADMET-AI | 27,783 | 20,879 | 6,904 |
| Synthetic accessibility (SA ≤ 4.5) | 20,879 | 20,869 | 10 |
| SilicoTox | 20,869 | 20,731 | 138 |
| Pharmacophore tier (Tier 1 + 2 kept) | 20,731 | 20,298 | 433 |
| Scaffold cap (max 5 per Murcko scaffold) | 20,298 | 5,893 | 14,405 |
| Round-1 docking | 5,893 | 5,893 | 0 |
| Vina score ≤ −6.70 kcal/mol | 5,893 | 5,699 | 194 |
| Asp27 ≤ 3.5 Å **and** PLIP Asp27 salt bridge | 5,699 | 615 | 5,084 |
| Novelty (ChemDiv + ChEMBL) | 615 | 611 | 4 |
| Collapse exact duplicates | 611 | 577 | 34 |
| GNINA `--score_only` | 577 | 571 | 6 (macrocycle parse failures) |
| Quality gates (CNNscore, occupancy, ALA7/GLN19) | 571 | 399 | 172 |
| Vina score ≤ −8.00 kcal/mol | 399 | 318 | 81 |
| Diversity selection (scaffold / parent / Tanimoto 0.50) | 318 | 10 | 308 |
| Protonation validity + Asp27 geometry | 10 | 5 | 5 |

Overall: **32,587 → 5**.

The pharmacophore tier and scaffold cap are applied **sequentially**, not in parallel:
20,731 → (tier) → 20,298 → (cap) → 5,893. The 433 Tier-3 molecules never reach the
scaffold step and carry no scaffold assignment.

## Final five candidates

| Compound | MW | Net charge | Asp27 salt bridge | Vina (kcal/mol) | CNNscore |
|---|---|---|---|---|---|
| GEN010839 | 438 | −1 | 3.80 Å | −9.40 | 0.950 |
| GEN002214 | 454 | 0 | 3.64 Å | −8.14 | 0.936 |
| GEN021197 | 458 | 0 | 3.64 Å | −8.33 | 0.929 |
| GEN023501 | 424 | 0 | 3.65 Å | −8.46 | 0.920 |
| GEN026289 | 362 | 0 | 3.60 Å | −8.50 | 0.833 |



