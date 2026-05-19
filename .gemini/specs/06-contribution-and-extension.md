# Contribution and Extended Experiments

This section describes the student's own contributions beyond the reproduction of the original paper.

## 6.1 Applying RobustSAM on Another Dataset
- **New Dataset Selection:**
  - **Option 1: Medical Imaging (e.g., Kvasir-SEG).** Evaluate if RobustSAM's anti-degradation modules help in medical scans with noise or low contrast.
  - **Option 2: Underwater Images (e.g., SUIM).** Underwater images often suffer from specific degradations (color cast, haze) that are not fully covered by synthetic Robust-Seg.
- **Goal:** Evaluate the generalizability of RobustSAM to specialized domains.

## 6.2 Modifications or Improvements
- **Different Degradation Types:** Introduce new degradations like "salt and pepper noise" or "motion blur" with varying kernels.
- **Prompt Variations:** Test with extremely sparse prompts (e.g., single point far from center) or ambiguous boxes to see if RobustSAM is more stable than SAM.
- **Hyperparameter Tuning:** Experiment with different learning rates or weighting factors ($\lambda_1, \lambda_2, \lambda_3$) in the loss function.
- **Backbone Version:** Compare ViT-B, ViT-L, and ViT-H backbones (if resources allow).

## 6.3 Experimental Results on New Setting
*(To be populated after execution)*
- Quantitative comparison table (Baseline SAM vs. RobustSAM on new dataset).
- Qualitative visualization (Segmentation masks on new dataset).

## 6.4 Analysis of Results
- Does RobustSAM generalize well to the new dataset?
- Which degradations remain difficult?
- Impact of the proposed modifications on overall performance.
