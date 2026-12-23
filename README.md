<h1 align="center">⚡ Data-Driven AC Microgrid Protection System using AOTG-Net</h1>

<p align="center">
  <b>Fault detection and classification in a 25 kV, 6-bus AC microgrid with a graph-temporal neural network on VMD-decomposed relay signals</b>
</p>

<p align="center">
  📄 <b>Paper:</b> <i>An Adaptive Operating Mode Aware Temporal Graph Network Based Approach for Intelligent AC Microgrid Protection</i><br>
  Submitted to the 2027 IEEE 3rd International Conference on Green Industrial Electronics and Sustainable Technologies (GIEST 2027), Paper ID 551 · under review
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Accuracy-98.92%25-2ea44f?style=for-the-badge" alt="Accuracy 98.92%">
  <img src="https://img.shields.io/badge/Macro--F1-98.47%25-1f6feb?style=for-the-badge" alt="Macro-F1 98.47%">
  <img src="https://img.shields.io/badge/Validation-10--fold%20leakage--controlled-8250df?style=for-the-badge" alt="10-fold leakage-controlled CV">
</p>
<p align="center">
  <img src="https://img.shields.io/badge/PSCAD-EMTDC-0a3069?style=flat-square" alt="PSCAD/EMTDC">
  <img src="https://img.shields.io/badge/MATLAB-signal%20processing-e16737?style=flat-square" alt="MATLAB">
  <img src="https://img.shields.io/badge/Python-PyTorch-ee4c2c?style=flat-square&logo=pytorch&logoColor=white" alt="PyTorch">
  <img src="https://img.shields.io/badge/scikit--learn-baselines-f7931e?style=flat-square&logo=scikit-learn&logoColor=white" alt="scikit-learn">
  <img src="https://img.shields.io/badge/Status-Completed%20(B.Tech%20Major%20Project)-success?style=flat-square" alt="Completed">
  <img src="https://img.shields.io/badge/Paper-Submitted%20to%20IEEE%20GIEST%202027-blue?style=flat-square" alt="Paper submitted to IEEE GIEST 2027">
</p>

<p align="center">
  <img src="Fig1_microgrid_SLD_colour_600dpi.png" width="820" alt="Single-line diagram of the 25 kV, 6-bus AC microgrid">
  <br><sub><i>Single-line diagram of the simulated 25 kV, 6-bus AC microgrid (fault injected at Bus 4).</i></sub>
</p>

---

## 📑 Contents

- [Overview](#-overview)
- [The Microgrid](#-the-microgrid)
- [Pipeline](#-pipeline)
- [AOTG-Net Architecture](#-aotg-net-architecture)
- [Fault Classes](#-fault-classes)
- [Results](#-results)
- [Ablation Study](#-ablation-study)
- [Limitations](#-limitations)
- [Waveform Gallery](#-waveform-gallery)
- [Repository Structure](#-repository-structure)
- [How to Reproduce](#-how-to-reproduce)
- [Not Included in This Repository](#-not-included-in-this-repository)
- [Authors](#-authors)

---

## 🔎 Overview

Conventional overcurrent relays use fixed thresholds. In a microgrid with distributed generators (DGs), fault currents change with the operating mode, so those thresholds become unreliable. This project replaces the fixed rule with a **data-driven classifier**:

1. A **25 kV, 6-bus AC microgrid** with three DGs is modelled in **PSCAD/EMTDC**, and eight phase-specific faults are simulated at Bus 4.
2. Relay signals are exported to **MATLAB**, converted to sequence components, and decomposed by **Variational Mode Decomposition (VMD)** into **8 Intrinsic Mode Functions (IMFs)**.
3. Each IMF becomes one node of a graph, and **AOTG-Net** — a graph-temporal neural network built in **PyTorch** — classifies the fault.

**Headline result:** **98.92 % accuracy** and **98.47 % macro-F1** over five fault categories under **leakage-controlled 10-fold stratified cross-validation**.

---

## 🔌 The Microgrid

| Item | Value |
|---|---|
| Nominal voltage | 25 kV, 50 Hz |
| Grid connection | 69 kV utility → T1 (69/25 kV, 20 MVA) → CB1 → Bus 1 |
| Buses | Bus 1 – Bus 6 (plus DG bus 3G) |
| DG1 | 1.15 MVA hydro, via T2 (6.6/11 kV, 2 MVA) and CB4 at Bus 3G |
| DG2 | 0.42 MVA hydro, via T3 (25/0.32 kV) at Bus 5 |
| DG3 | 0.42 MVA wind at Bus 6 |
| Lines | Lines 1–4 and 6: 2.0 km each; Line G: 1.0 km |
| Breakers | CB1 (grid), CB2, CB3 (tie, Bus 5 ↔ Bus 6), CB4 (DG1) |
| Fault | At **Bus 4**, fault resistance **R<sub>f</sub> = 10 Ω**, fault interval t ≈ 2.5–2.7 s |
| Sampling | **4 kHz**; FFT block at 50 Hz for sequence components |

The eight PDF reports (`Report1` … `Report8`) document every PSCAD subsystem: grid connection, middle network, lower row and tie breaker, generators/exciters/governors/wind, DG1 interconnection, measurement and FFT blocks, the fault block, and the machine-learning stage.

### PSCAD/EMTDC model (built by Sanjana Kumari)

I built the complete microgrid model in PSCAD/EMTDC block by block, placing every component from the PSCAD master library: the 69 kV utility source, transformers T1, T2 and T3, circuit breakers CB1 to CB4, the 2.0 km and 1.0 km feeders, the two hydro generators with their exciters and governors, the wind unit, the FFT and sequence-component measurement blocks, and the fault block at Bus 4. I then ran the simulations for all eight phase-specific faults and the no-fault case, sampling at 4 kHz, to produce the labelled waveforms this project is built on. Reports 1 to 8 in this repository walk through each subsystem of the model.

---

## 🧭 Pipeline

```mermaid
flowchart LR
    A["PSCAD/EMTDC<br/>25 kV 6-bus microgrid<br/>8 fault types at Bus 4"] --> B["MATLAB export<br/>.out / .csv / .mat"]
    B --> C["FFT @ 50 Hz<br/>sequence components<br/>(positive / negative / zero)"]
    C --> D["VMD<br/>K = 8 IMFs"]
    D --> E["Sliding windows<br/>W = 50 samples (12.5 ms)"]
    E --> F["Graph per window<br/>8 IMF nodes,<br/>Pearson |ρ| > 0.3 edges"]
    F --> G["AOTG-Net<br/>(PyTorch)"]
    G --> H["Fault class<br/>5 categories"]
```

---

## 🧠 AOTG-Net Architecture

```mermaid
flowchart TB
    IN["Window: 8 IMFs × 50 samples"] --> TE["TemporalEncoder<br/>2-layer GRU, one sequence per IMF"]
    TE --> GCN["GCNLayer<br/>binary adjacency, row-normalised D⁻¹Ã"]
    GCN --> MD["ModeDetector<br/>auxiliary 9-class head"]
    GCN --> AA["AdaptiveAttention<br/>mode-conditioned node gating"]
    MD --> AA
    AA --> CL["Classifier<br/>softmax head"]
    CL --> OUT["Fault class"]
    style GCN stroke-dasharray: 5 5
```

| Component | Role |
|---|---|
| **TemporalEncoder** | 2-layer GRU that learns the transient dynamics inside each IMF |
| **GCNLayer** | Graph convolution over an 8 × 8 **binary** adjacency matrix (Pearson correlation, threshold 0.3), **row-normalised** as D⁻¹Ã |
| **ModeDetector** | **Auxiliary 9-class classification head**; its loss regularises training and its output conditions the attention |
| **AdaptiveAttention** | Sigmoid gate that weights each IMF node according to the detected mode |
| **Classifier** | Final softmax head |

**Training:** Focal Loss (γ = 2) + 0.3 × auxiliary cross-entropy, Adam (lr = 10⁻³), cosine annealing with 5-epoch warm-up, batch size 32, early stopping on validation loss. SMOTE is applied **inside training folds only**, and scaling is fitted on each training fold only.

> **Proposed model = AOTG-Net without the GCN layer** (dashed box above). The ablation study showed empirically that removing graph convolution raised accuracy, so the final model drops it. See [Ablation Study](#-ablation-study).

---

## ⚠️ Fault Classes

Eight fault types plus the healthy state are simulated (nine labels). For evaluation they are grouped into **five categories**:

| Category | Labels |
|---|---|
| **LG** — single line-to-ground | LG-AG, LG-BG, LG-CG |
| **LLG** — double line-to-ground | LLG-ABG, LLG-BCG, LLG-CAG |
| **LLL** — three-phase | LLL-ABC |
| **LLLG** — three-phase-to-ground | LLLG-ABCG |
| **NF** — no fault | NO FAULT |

---

## 📊 Results

Leakage-controlled 10-fold stratified cross-validation, five categories:

| Model | Accuracy (%) | Macro-F1 (%) |
|---|:---:|:---:|
| **Proposed (AOTG-Net w/o GCN)** | **98.92** | **98.47** |
| Random Forest | 97.49 | 97.19 |
| Full AOTG-Net | 96.77 | 95.89 |
| KNN | 79.93 | — |
| SVM | 78.14 | — |

- Mean per-fold accuracy of the proposed model: **98.93 ± 2.29 %**.
- The proposed model and Random Forest are **statistically equivalent** (Δ = +1.43 %, p = 0.104). The case for AOTG-Net is its modular, analysable architecture, not a win over Random Forest.
- KNN and SVM, which have no temporal modelling, fall 19–21 points behind.

---

## 🔬 Ablation Study

Each component is removed in turn from the full AOTG-Net. p-values come from paired tests over the 10 folds.

| Configuration | Accuracy (%) | Macro-F1 (%) | ΔAcc (%) | p-value |
|---|:---:|:---:|:---:|:---:|
| Full AOTG-Net | 96.77 | 95.89 | — | — |
| w/o GCN (**proposed**) | 98.92 | 98.47 | +2.15 | 0.139 |
| w/o AdaptiveAttention | 97.49 | 97.18 | +0.72 | 0.633 |
| **w/o TemporalEncoder (GRU)** | **89.61** | **87.61** | **−7.17** | **0.004 ★** |
| w/o ModeDetector | 96.77 | 97.62 | +0.00 | 0.986 |

★ the only significant change at α = 0.05

- **The GRU carries the signal.** Removing it is the only statistically significant drop, so the temporal dynamics inside each IMF are what the classifier relies on.
- **Graph convolution hurt.** Removing it raised accuracy by 2.15 % (not significant, p = 0.139). A likely cause is over-smoothing: with only 8 densely connected nodes, message passing blurs the features that tell IMFs apart. This was an empirical finding, not a design choice made in advance.
- **ModeDetector and AdaptiveAttention** have no measurable effect on this dataset.

---

## 🚧 Limitations

- **Proof of concept.** Each fault class comes from a single simulated event, and the windows overlap. Results show feasibility on this system, not field-ready generalisation. Varying fault resistance, location, inception angle and loading is the next step.
- **Physics ceiling for LLL vs LLLG.** Positive-sequence active power carries no zero-sequence content, so a three-phase fault and a three-phase-to-ground fault look almost identical. Most of the residual confusion is between these two classes.
- **Earlier results superseded.** `AOTG_Net_Results_V2 (1).zip` holds an earlier training run whose split allowed near-duplicate windows into both train and test sets. Its numbers are **not** the reported results; the leakage-controlled figures above replace them.

---

## 🖼️ Waveform Gallery

### Phase-A voltage at the relay (E13a) — all eight faults

<table>
<tr>
<td align="center"><b>LG-AG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LG_AG_3ph_E13a.png" width="260"></td>
<td align="center"><b>LG-BG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LG_BG_3ph_E13a.png" width="260"></td>
<td align="center"><b>LG-CG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LG_CG_3ph_E13a.png" width="260"></td>
</tr>
<tr>
<td align="center"><b>LLG-ABG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLG_ABG_3ph_E13a.png" width="260"></td>
<td align="center"><b>LLG-BCG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLG_BCG_3ph_E13a.png" width="260"></td>
<td align="center"><b>LLG-CAG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLG_CAG_3ph_E13a.png" width="260"></td>
</tr>
<tr>
<td align="center"><b>LLL-ABC</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLL_ABC_3ph_E13a.png" width="260"></td>
<td align="center"><b>LLLG-ABCG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLLG_ABCG_3ph_E13a.png" width="260"></td>
<td></td>
</tr>
</table>

### VMD decomposition into 8 IMFs

<table>
<tr>
<td align="center"><b>LG-AG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/VMD_LG_AG_IMFs.png" width="260"></td>
<td align="center"><b>LLG-ABG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/VMD_LLG_ABG_IMFs.png" width="260"></td>
<td align="center"><b>LLLG-ABCG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/VMD_LLLG_ABCG_IMFs.png" width="260"></td>
</tr>
</table>

### Positive-sequence active power (P13p)

<table>
<tr>
<td align="center"><b>LG-AG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LG_AG_seq_P13p.png" width="260"></td>
<td align="center"><b>LLL-ABC</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLL_ABC_seq_P13p.png" width="260"></td>
<td align="center"><b>LLLG-ABCG</b><br><img src="ALL%20MATLAB%20WAVEFORMS/LLLG_ABCG_seq_P13p.png" width="260"></td>
</tr>
</table>

<sub>LLL-ABC and LLLG-ABCG are nearly indistinguishable in P13p — the physics ceiling described under Limitations.</sub>

All 48 plots (five signals per fault: E13a, i14a, E13p, i14p, P13p, plus VMD IMFs) are in [`ALL MATLAB WAVEFORMS/`](ALL%20MATLAB%20WAVEFORMS/).

---

## 🗂️ Repository Structure

```text
.
├── README.md
├── ALL MATLAB WAVEFORMS/                 # 48 PNG plots: 3-phase, sequence and VMD for all 8 faults
├── Microgrid_Fault_Results/
│   └── Microgrid_Fault_Results/
│       ├── 01_LG_AG/ … 08_LLL_ABC/       # one folder per fault type, each containing:
│       │   ├── *_01.out … *_13.out       #   raw PSCAD channel output
│       │   ├── *.inf                     #   PSCAD channel index
│       │   ├── <FAULT>.csv / .mat        #   exported time series
│       │   ├── *_3ph_*.fig/.png          #   three-phase plots
│       │   ├── *_seq_*.fig/.png          #   sequence-component plots
│       │   ├── VMD_*.m / .xlsx / _IMFs.png   VMD script, IMFs, plot
│       │   └── plot_fault_graphs.m       #   plotting script
│       ├── Tools/                        # EMD / ICEEMDAN helper functions
│       ├── Build_All_Datasets.m          # builds every dataset format
│       ├── Combine_VMD_Datasets.m        # merges per-fault VMD outputs
│       ├── Format_Labeled_Dataset.m      # attaches fault labels
│       ├── Format_C_SlidingWindow.m      # sliding-window features
│       ├── Format_B_ICEEMDAN.m           # ICEEMDAN comparison
│       ├── ML_Classifier_Compare.m       # RF / KNN / SVM in MATLAB
│       ├── Professor_Format_Script.m     # dataset in supervisor's review format
│       ├── *.xlsx                        # labelled, VMD-combined and windowed datasets
│       └── RF_/KNN_/SVM_ConfusionMatrix.png
├── Report1 … Report8_*.pdf               # PSCAD subsystem walkthroughs
├── LG_AG_NEW (3).psc                     # PSCAD case file
├── Fig1_microgrid_SLD_{colour,mono}*     # single-line diagram (PDF + 600 dpi PNG)
├── Data_Driven_AC_Microgrid_Protection_System.pptx      # project presentation
├── Data_Driven_AC_Microgrid_Protection_System_Transcript.pdf
├── IEEE_Literature_Review_Data_Driven_AC_Microgrid_Protection.md.pdf
├── Data-Driven AC Microgrid Protection_ Literature Verification and Novelty Assessment.pdf
├── AOTG_Net_Results_V2 (1).zip           # earlier (superseded) training run
├── new.pdf
├── Screenshot 2026-08-13 *.png           # PSCAD build screenshots
└── WhatsApp Image 2026-*.jpeg            # project photos / notes
```

> The raw simulation data (`.out`, `.csv`, `.mat`) is about 1 GB. Clone with `git clone --depth 1` for a faster download.

---

## ▶️ How to Reproduce

1. **Simulate** — open `LG_AG_NEW (3).psc` in PSCAD/EMTDC, set the fault type in the fault block, and run. Outputs are written as `.out` files with an `.inf` index.
2. **Export and plot** — in each `0X_<FAULT>/` folder, run `plot_fault_graphs.m` to load the outputs and draw the three-phase and sequence plots.
3. **Decompose** — run `VMD_<FAULT>.m` (K = 8) in each folder to produce the IMFs and `VMD_<FAULT>.xlsx`.
4. **Build datasets** — run `Combine_VMD_Datasets.m`, then `Build_All_Datasets.m` / `Format_Labeled_Dataset.m` / `Format_C_SlidingWindow.m`.
5. **Classical baselines** — run `ML_Classifier_Compare.m` for Random Forest, KNN and SVM.
6. **AOTG-Net** — train in PyTorch on the windowed VMD dataset with the settings listed under [Architecture](#-aotg-net-architecture).

Requires PSCAD/EMTDC, MATLAB (Signal Processing Toolbox for `vmd`), and Python with PyTorch and scikit-learn.

---

## 🚫 Not Included in This Repository

| Item | Reason |
|---|---|
| Conference manuscript and draft paper text | Not yet published; will be added after publication |
| Prof. T. Biswal *et al.*, “Data-Driven Protection Strategy for AC Microgrid Using Bidirectional LSTM Networks” | Third-party copyright — the baseline study this project extends (6 fault categories → 8 phase-specific faults) |
| Prior DWT + Decision Tree microgrid protection paper from the same research group | Third-party copyright |
| Conference paper template | Publisher's template |
| `Microgrid_Fault_Results.zip` (345 MB), `ALL MATLAB WAVEFORMS.zip` | Over GitHub's file-size limit / duplicates of the folders above |

---

## 👥 Authors

| Name | Role | GitHub |
|---|---|---|
| **Sanjana Kumari** | B.Tech, Electrical Engineering, KIIT University · built the PSCAD/EMTDC microgrid model | [@sk150905](https://github.com/sk150905) |
| **Ankit Raj** | B.Tech, Electrical Engineering, KIIT University · signal processing, AOTG-Net and evaluation | [@AR0714](https://github.com/AR0714) |
| **Prof. Tapaswini Biswal** | Supervisor, School of Electrical Engineering, KIIT University | — |
| **Sanhita Mishra** | Co-author, School of Electrical Engineering, KIIT University | — |

B.Tech Major Project, School of Electrical Engineering, KIIT University, Bhubaneswar.

---

## 📄 License

Shared for academic and research reference. Please contact the authors before reusing the data or figures, and cite the project when you do.

<p align="center"><sub>⚡ School of Electrical Engineering · KIIT University · Bhubaneswar ⚡</sub></p>
