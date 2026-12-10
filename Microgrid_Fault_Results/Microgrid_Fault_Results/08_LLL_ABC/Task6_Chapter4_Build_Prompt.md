# TASK 6 — BUILD PROMPT: Chapter 4: Design Approach and Details

## YOUR ROLE
You are building Chapter 4 of a B.Tech annual project report as a **DOCX file** using the `docx` npm package (docx-js) in Node.js. This is the **largest chapter** (~14 pages) and contains all equations, architecture details, and theoretical foundations.

---

## PROJECT CONTEXT

**Project Title:** A Data-Driven Protection Strategy for AC Microgrid Using AOTG-Net Neural Network

**Authors (this order EVERYWHERE):**
1. Sanjana Kumari (Roll No: 2303031)
2. Ankit Raj (Roll No: 2303009)

**University:** KIIT University (Kalinga Institute of Industrial Technology), Bhubaneswar

**Date:** 19 November, 2026

**System:** 25 kV, 6-bus AC microgrid simulated in PSCAD/EMTDC. Bus 4 is the fault injection point. Fault resistance Rf = 10 Ω. Sampling frequency = 4 kHz.

**9 fault classes:** LG-AG, LG-BG, LG-CG, LLG-ABG, LLG-BCG, LLG-CAG, LLL-ABC, LLLG-ABCG, NO FAULT

**5 collapsed fault categories (for evaluation):** LG, LLG, LLL, LLLG, NF

**Input signal:** P13p (positive-sequence active power at Bus 1→3 measurement point), with ×10⁶ scaling factor to convert from PSCAD internal units to watts.

**Residual current concept:** i14 = i1 − i4 (Bus 1 to Bus 4 differential current)

---

## AOTG-NET ARCHITECTURE (5 Components)

**AOTG-Net = Adaptive Over-smoothing Tolerant Graph Network**

The architecture has 5 sequential components:

### 1. TemporalEncoder — 2-layer GRU
- Input: Each IMF's 50-timestep window → 1D time series
- GRU: input_size=1, hidden_size=64, num_layers=2, dropout=0.15
- Output: 8 nodes × 64-dim learned temporal embeddings
- Captures time-series dynamics per IMF independently

### 2. GCNLayer — Graph Convolution
- Input: 8 nodes × 64-dim embeddings + 8×8 adjacency matrix
- Adjacency: Pearson correlation between IMF pairs, threshold=0.3, self-loops added
- Normalization: D⁻¹A (row normalization — NOT symmetric Kipf & Welling)
- 2 GCN layers: 64→128→128 with ReLU activation
- Output: 8 nodes × 128-dim graph-enriched features

### 3. ModeDetector — Auxiliary classifier
- Input: Mean-pooled graph features (128-dim)
- Architecture: Linear(128→9) with softmax
- Purpose: Classifies operating mode (provides auxiliary loss signal)
- Dropout: 0.3 (hardcoded, NOT using the main dropout)
- Loss weight: 0.3 × auxiliary CE loss

### 4. AdaptiveAttention — Mode-conditioned node gating
- Input: GCN output (8×128) + ModeDetector logits (9-dim)
- Mechanism: Concatenates mode logits with each node's features → sigmoid gate
- Gate: g = σ(W_a · [h_node; mode_logits] + b_a)
- Output: h' = g ⊙ h (element-wise gating per node)
- Purpose: Weights each IMF's contribution based on detected operating mode

### 5. Classifier — Final classification head
- Input: Flattened gated features (8 × 128 = 1024-dim) through BatchNorm
- Architecture: FC(1024→256→64→9) with ReLU, dropout=0.15
- Output: 9-class softmax probabilities

---

## VMD (Variational Mode Decomposition)

**What it does:** Decomposes the P13p signal into K=8 band-limited Intrinsic Mode Functions (IMFs). Each IMF captures a different frequency band of the fault transient.

**VMD Parameters:**
| Parameter | Value | Source |
|-----------|-------|--------|
| Number of Modes (K) | 8 | User-specified |
| Penalty Factor (α) | 1000 | MATLAB default |
| Lagrangian Update Rate (τ) | 0.01 | MATLAB default |
| Centre Frequency Initialisation | Peaks | MATLAB default |
| Absolute Tolerance (ε) | 5 × 10⁻⁶ | MATLAB default |
| Maximum Iterations | 500 | MATLAB default |

**VMD is applied offline** to the full 5.0-second signal — this is an acausal analysis (must be disclosed).

**VMD Equations (for Chapter 4):**
- Eq 4.1: Constrained optimization problem — min Σ_k ||∂_t[(δ(t) + j/(πt)) * u_k(t)] · e^{-jω_k t}||²₂
- Eq 4.2: Augmented Lagrangian — L({u_k},{ω_k},λ) = α Σ_k ||∂_t[...]||² + ||f(t) - Σ_k u_k(t)||² + ⟨λ(t), f(t) - Σ_k u_k(t)⟩
- Eq 4.3: Mode update (ADMM step 1) — û_k^{n+1}(ω) = [f̂(ω) - Σ_{i≠k} û_i(ω) + λ̂(ω)/2] / [1 + 2α(ω - ω_k)²]
- Eq 4.4: Center frequency update (ADMM step 2) — ω_k^{n+1} = ∫₀^∞ ω|û_k(ω)|² dω / ∫₀^∞ |û_k(ω)|² dω
- Eq 4.5: Lagrange multiplier update — λ̂^{n+1}(ω) = λ̂^n(ω) + τ[f̂(ω) - Σ_k û_k^{n+1}(ω)]

---

## GRAPH CONSTRUCTION

- 8 IMFs = 8 graph nodes
- Edge weight between nodes i,j = |ρ(IMF_i, IMF_j)| (absolute Pearson correlation)
- Threshold τ = 0.3: A_ij = |ρ_ij| if |ρ_ij| > 0.3, else 0
- Self-loops: Ã = A + I
- Row normalization: D̃⁻¹Ã (NOT the symmetric D^{-1/2}ÃD^{-1/2})

**Equations:**
- Eq 4.6: Pearson correlation — ρ(X,Y) = Σ(x_i - x̄)(y_i - ȳ) / √[Σ(x_i - x̄)² · Σ(y_i - ȳ)²]
- Eq 4.7: Thresholded adjacency — A_ij = { |ρ_ij| if |ρ_ij| > τ; 0 otherwise }
- Eq 4.8: Normalized adjacency — Â = D̃⁻¹Ã where Ã = A + I_N

---

## GRU EQUATIONS

- Eq 4.9: Update gate — z_t = σ(W_z · [h_{t-1}, x_t] + b_z)
- Eq 4.10: Reset gate — r_t = σ(W_r · [h_{t-1}, x_t] + b_r)
- Eq 4.11: Candidate hidden state — h̃_t = tanh(W · [r_t ⊙ h_{t-1}, x_t] + b)
- Eq 4.12: Final hidden state — h_t = (1 - z_t) ⊙ h_{t-1} + z_t ⊙ h̃_t

---

## GCN EQUATION

- Eq 4.13: Graph convolution — H^{(l+1)} = σ(Â · H^{(l)} · W^{(l)})

---

## MODEDETECTOR, ATTENTION, CLASSIFIER EQUATIONS

- Eq 4.14: Mode classification — m = softmax(W_m · h_pooled + b_m)
- Eq 4.15: Attention gate — g_i = σ(W_a · [h_i; m] + b_a) for each node i
- Eq 4.16: Gated features — h'_i = g_i ⊙ h_i
- Eq 4.17: Final classification — ŷ = softmax(W_c · h_flat + b_c) where h_flat = flatten([h'_1, ..., h'_8])

---

## TRAINING STRATEGY

| Parameter | Value |
|-----------|-------|
| Sliding window size (W) | 50 timesteps (12.5 ms at 4 kHz) |
| Fault stride | 1 (overlapping windows) |
| NO FAULT stride | 25 (reduced overlap) |
| Samples per fault class | ~151 windows (before SMOTE) |
| SMOTE augmentation | 500 samples per class (train folds only) |
| Cross-validation | 10-fold stratified CV |
| Loss function | Focal Loss (γ = 2.0) + 0.3 × Auxiliary CE |
| Optimizer | Adam (lr = 1e-3, no weight decay) |
| LR scheduler | Cosine annealing with 5-epoch warmup |
| Batch size | 32 |
| Max epochs | 200 |
| Early stopping patience | 30 (on validation loss) |
| Dropout (main) | 0.15 |
| Dropout (ModeDetector) | 0.3 |
| Gradient clipping | max_norm = 1.0 |
| Random seed | 42 |
| Validation split | 15% of training fold (before SMOTE) |
| Normalization | StandardScaler fit on training fold only |

**Focal Loss Equation:**
- Eq 4.18: FL(p_t) = -α_t (1 - p_t)^γ log(p_t), where γ = 2

**Cosine Annealing Equation:**
- Eq 4.19: η_t = η_min + ½(η_max - η_min)(1 + cos(πt/T))

---

## VERIFIED LOCKED RESULTS (MUST NOT BE CHANGED)

| Model | Accuracy (%) | Macro-F1 (%) | ΔAcc vs Full | p-value |
|-------|-------------|-------------|-------------|---------|
| Full AOTG-Net | 96.77 | 95.89 | — | — |
| w/o GCN (Proposed) | 98.92 | 98.47 | +2.15 | 0.139 |
| w/o AdaptiveAttention | 97.49 | 97.18 | +0.72 | 0.633 |
| w/o TemporalEncoder (GRU) | 89.61 | 87.61 | −7.17 | 0.004 ★ |
| w/o ModeDetector | 96.77 | 97.62 | +0.00 | 0.986 |
| Random Forest | 97.49 | 97.19 | — | 0.104 vs Proposed |
| KNN | 79.93 | 81.13 | — | — |
| SVM (RBF) | 78.14 | 67.25 | — | — |

**CONSTRAINTS (MUST/MUST NOT):**
- ★ ONLY GRU removal is statistically significant (p = 0.004)
- MUST NOT claim proposed model beats RF (p = 0.104, NOT significant — statistical tie)
- MUST frame GCN removal as empirical discovery, not design choice
- MUST report all p-values honestly
- MUST acknowledge the physics ceiling: P13p has no zero-sequence info → LLL/LLLG confusion is physically inevitable
- The "proposed model" is AOTG-Net WITHOUT GCN (the w/o GCN variant that scored 98.92%)

---

## CHAPTER 4 STRUCTURE (6 Sub-sections)

### Section 4.1: Signal Acquisition and Pre-processing (~2 pages)
**Content:**
- Three-phase voltage/current measurement at Bus 4
- Symmetrical component transformation (Fortescue, 1918): positive, negative, zero sequences
- Selection of P13p as the classifier input signal
- Justification: P13p captures fault transient signatures because power quantities amplify the product of voltage depression × current surge during faults
- The residual current concept: differential measurement between Bus 1 and Bus 4
- Signal flow: PSCAD raw output → FFT → sequence components → P13p extraction → ×10⁶ scaling

**Figure:**
- Fig 4.1: Signal processing pipeline diagram (PSCAD → MATLAB → Python)
  - You may create this as a simple text-described flow or embed the block diagram image

### Section 4.2: Variational Mode Decomposition (VMD) (~3 pages)
**Content:**
- VMD theory: constrained variational optimization problem
- Augmented Lagrangian formulation
- ADMM (Alternating Direction Method of Multipliers) solution
- Equations 4.1–4.5 (all provided above)
- K=8 mode selection justification: 8 IMFs provide sufficient spectral resolution to capture both low-frequency fundamental and high-frequency transient content
- Offline VMD disclosure: applied to full 5-second signal (acausal)
- Each IMF is one graph node

**Figures:**
- Fig 4.2: VMD decomposition of LG-AG fault (8 IMFs stacked) → image file `VMD_LG_AG_IMFs.png` is attached
- Fig 4.3: VMD decomposition of LLG-ABG fault → image file `VMD_LLG_ABG_IMFs.png` is attached

### Section 4.3: Graph Construction (~2 pages)
**Content:**
- Each sliding window of 50 timesteps produces 8 IMF sub-signals
- Pearson correlation computed between all pairs → 8×8 matrix
- Threshold at 0.3: weak correlations pruned to zero
- Self-loops added for feature preservation
- Row normalization (D⁻¹Ã) used instead of symmetric normalization
- Equations 4.6–4.8

**Figures:**
- Fig 4.4: Graph construction visualization — 8 nodes (IMF1–IMF8) with edges showing correlations above threshold
- Fig 4.5: Sample adjacency matrix heatmap (8×8 Pearson correlation matrix with threshold line)
  - For Fig 4.4 and 4.5: You may describe these conceptually OR create simple diagrams. If creating, use a representative adjacency matrix.

### Section 4.4: AOTG-Net Architecture (~4 pages)
**Content organized as Step 1 through Step 5:**

**Step 1: TemporalEncoder (GRU)**
- GRU theory and equations (Eq 4.9–4.12)
- Why GRU over LSTM: fewer parameters, comparable performance on shorter sequences
- 2-layer stacked GRU with hidden_size=64
- Each IMF processed independently → 8 temporal embeddings
- GRU removal causes the LARGEST accuracy drop (−7.17%, p=0.004) — confirming temporal encoding is critical

**Step 2: GCNLayer**
- Graph convolution equation (Eq 4.13)
- Kipf & Welling (2017) formulation adapted with row normalization
- 2 layers: 64→128→128
- IMPORTANT: GCN removal IMPROVES accuracy (+2.15%, p=0.139). Frame this as:
  - "An empirical finding that merits further investigation"
  - Possible explanation: with K=8 nodes and dense connectivity, the GCN may cause over-smoothing, blurring distinctive IMF features
  - The proposed model (the one reported as the primary result) EXCLUDES the GCN layer
  - This is NOT a design failure — it is a principled ablation finding

**Step 3: ModeDetector**
- Auxiliary classification head (Eq 4.14)
- Provides 9-class mode probabilities that condition the attention mechanism
- Auxiliary loss (0.3 weight) provides gradient signal about operating conditions
- Removal has zero effect on accuracy (Δ=0.00, p=0.986)

**Step 4: AdaptiveAttention**
- Mode-conditioned gating mechanism (Eq 4.15–4.16)
- Concatenates mode logits with node features → sigmoid gate per node
- Learns which IMFs are important for each fault type
- Removal: +0.72%, p=0.633 (not significant)

**Step 5: Classifier**
- Flatten 8×128 → 1024-dim → BatchNorm → FC(1024→256→64→9) → softmax (Eq 4.17)
- Dropout=0.15 between FC layers

**Figures:**
- Fig 4.6: Complete AOTG-Net block diagram → image file `AOTG_Net_Block_Diagram_4x.png` is attached (7200×2560 px, scale to fit page width)

### Section 4.5: Training Strategy (~2 pages)
**Content:**
- Sliding window segmentation: W=50, stride=1 for faults, stride=25 for NO FAULT
- 10-fold stratified cross-validation protocol
- SMOTE augmentation applied ONLY to training folds (500 samples/class)
- Focal Loss (γ=2) addresses residual class imbalance — Eq 4.18
- Adam optimizer with cosine annealing + 5-epoch warmup — Eq 4.19
- Early stopping with patience=30 on validation loss
- StandardScaler fit on training fold only (no data leakage)
- Table 4.1: Complete hyperparameter settings table (use all values from Training Strategy section above)

### Section 4.6: Constraints, Alternatives, and Tradeoffs (~1 page)
**Content:**
- **P13p limitation:** Positive-sequence active power contains NO zero-sequence information. Therefore, LLL (3-phase, no ground) and LLLG (3-phase-to-ground) produce nearly identical P13p signatures. This is a physics ceiling, not a model failure. Confusion between LLL↔LLLG is physically inevitable with this input signal.
- **Single-event-per-class data limitation:** Only one fault event per type was simulated (at Bus 4, Rf=10Ω). Real-world variability (different fault locations, impedances, inception angles) is not captured.
- **GCN paradox:** Removing the GCN layer improves accuracy by +2.15%. This is an empirical discovery — with only 8 densely connected nodes, graph convolution may cause over-smoothing that blurs discriminative features. The finding motivates future research into adaptive graph topology.
- **RF comparison:** The proposed model achieves +1.43% over Random Forest, but this difference is NOT statistically significant (p=0.104). The advantage of AOTG-Net lies in its architectural interpretability (ablation-friendly modular design) and potential for transfer to larger, more varied datasets — not in raw accuracy superiority on this dataset.

---

## DOCX FORMATTING SPECIFICATIONS

Use these EXACT settings to match Chapters 1–3:

```javascript
const FONT = "Times New Roman";
const BODY_SIZE = 24;    // 12pt
const H1_SIZE = 32;      // 16pt (Chapter title)
const H2_SIZE = 28;      // 14pt (Section headings: 4.1, 4.2, etc.)
const H3_SIZE = 26;      // 13pt (Sub-section headings: Step 1, Step 2, etc.)
const LINE_SPACING = 360; // 1.5 line spacing

// Page: US Letter
page: { size: { width: 12240, height: 15840 } }  // DXA units
margin: { top: 1440, bottom: 1440, left: 1440, right: 1440 }  // 1-inch all sides

// Header: right-aligned, italic
"Chapter 4: Design Approach and Details" — font size 18

// Footer: centered page number, font size 20

// Body text: justified alignment, first-line indent 720 DXA (0.5 inch)

// Tables: dark blue header (#1F4E79, white text), alternating row shading (#F2F2F2)
```

**Equation formatting:**
- Equations should be centered paragraphs
- Equation number right-aligned on same line, in parentheses: (4.1), (4.2), etc.
- Use Unicode math symbols where possible (σ, Σ, ∂, ⊙, etc.)
- For complex expressions that Unicode can't render well, describe the equation in a formatted text approximation

**Figure embedding:**
- For figures with attached image files (Fig 4.2, 4.3, 4.6): embed using `ImageRun` with the attached PNG/JPEG
- For figures without images (Fig 4.1, 4.4, 4.5, 4.7, 4.8): write descriptive placeholder text in italic noting "[Figure to be inserted]" or create a text-based representation
- Figure captions: centered, bold "Fig 4.X:" followed by description, font size 22

---

## REFERENCES FOR THIS CHAPTER

Include these references at the end of Chapter 4 (numbered sequentially within the chapter):

[1] K. Dragomiretskiy and D. Zosso, "Variational mode decomposition," IEEE Trans. Signal Process., vol. 62, no. 3, pp. 531–544, Feb. 2014.
[2] T. N. Kipf and M. Welling, "Semi-supervised classification with graph convolutional networks," in Proc. Int. Conf. Learn. Represent. (ICLR), 2017, pp. 1–14.
[3] K. Cho et al., "Learning phrase representations using RNN encoder-decoder for statistical machine translation," in Proc. Conf. Empir. Methods Nat. Lang. Process. (EMNLP), 2014, pp. 1724–1734.
[4] C. L. Fortescue, "Method of symmetrical co-ordinates applied to the solution of polyphase networks," Trans. AIEE, vol. 37, no. 2, pp. 1027–1140, Jul. 1918.
[5] T. Biswal, S. P. Parida, and K. P. Panda, "Fault classification in a microgrid using multi-resolution analysis and BiLSTM neural network," in Proc. IEEE Int. Conf. Power Electron. IoT Appl. Renew. Energy its Control (PARC), 2025, pp. 1–6.
[6] S. Kumari, A. Raj, and T. Biswal, "A data-driven protection strategy for AC microgrid using AOTG-Net neural network," in Proc. IEEE Int. Conf., 2026. [Manuscript under preparation].
[7] T.-Y. Lin, P. Goyal, R. Girshick, K. He, and P. Dollár, "Focal loss for dense object detection," in Proc. IEEE Int. Conf. Comput. Vis. (ICCV), 2017, pp. 2980–2988.
[8] N. V. Chawla, K. W. Bowyer, L. O. Hall, and W. P. Kegelmeyer, "SMOTE: Synthetic minority over-sampling technique," J. Artif. Intell. Res., vol. 16, pp. 321–357, Jun. 2002.
[9] D. P. Kingma and J. Ba, "Adam: A method for stochastic optimization," in Proc. Int. Conf. Learn. Represent. (ICLR), 2015, pp. 1–15.
[10] T. Biswal and S. P. Parida, "Fault classification of a 6-bus AC microgrid using discrete wavelet transform and decision tree," in Proc. IEEE Int. Conf. Sustain. Energy Technol. (ICSET), 2022, pp. 1–6.
[11] I. Loshchilov and F. Hutter, "SGDR: Stochastic gradient descent with warm restarts," in Proc. Int. Conf. Learn. Represent. (ICLR), 2017, pp. 1–16.
[12] F. Scarselli, M. Gori, A. C. Tsoi, M. Hagenbuchner, and G. Monfardini, "The graph neural network model," IEEE Trans. Neural Netw., vol. 20, no. 1, pp. 61–80, Jan. 2009.
[13] Z. Wu, S. Pan, F. Chen, G. Long, C. Zhang, and P. S. Yu, "A comprehensive survey on graph neural networks," IEEE Trans. Neural Netw. Learn. Syst., vol. 32, no. 1, pp. 4–24, Jan. 2021.
[14] P. Veličković, G. Cucurull, A. Casanova, A. Romero, P. Liò, and Y. Bengio, "Graph attention networks," in Proc. Int. Conf. Learn. Represent. (ICLR), 2018, pp. 1–12.

---

## WRITING STYLE

Follow Prof. Tapaswini Biswal's IEEE paper style:
- Formally precise, compact sentences
- Step 1/2/3 methodology structure for the architecture description
- Numbered equations with proper referencing ("as given in (4.3)")
- Zero padding words — every sentence carries information
- Academic synthesis, NOT paraphrase
- Plagiarism target: 0–2%

---

## OUTPUT

Generate a single Node.js script called `build_chapter4.js` that:
1. Creates the complete Chapter 4 DOCX with all 6 sections
2. Embeds the attached VMD and block diagram images (Fig 4.2, 4.3, 4.6)
3. Creates Table 4.1 (Hyperparameter settings) with the dark blue header style
4. Formats all 19 equations as centered paragraphs with right-aligned equation numbers
5. Includes the 14 references in IEEE format
6. Saves to `/home/claude/AOTG_Net_Report_Chapter4.docx`

After generating the DOCX, convert to PDF and render page images for visual QA:
```bash
python scripts/office/soffice.py --headless --convert-to pdf AOTG_Net_Report_Chapter4.docx
pdftoppm -jpeg -r 150 AOTG_Net_Report_Chapter4.pdf ch4page
```

Then Read each page image to visually verify formatting, tables, figures, and equation rendering.
