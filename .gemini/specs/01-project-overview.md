# Project Overview: RobustSAM

## Introduction
RobustSAM (Robust Segment Anything Model) is an enhancement of the Segment Anything Model (SAM) designed to handle image degradations (blur, haze, low-light, rain, etc.) while preserving its zero-shot segmentation capabilities and promptability.

## Context
- **Course:** INT3412E 1 - Computer Vision (Thị giác máy)
- **Lecturer:** PGS. TS. Lê Thanh Hà
- **Group:** 7
- **Students:**
  - Nguyễn Tư Đức (23021534)
  - Phạm Trung Hiếu (23021554)
  - Vũ Thùy Linh (23021612)

## Goal
Reproduction of the RobustSAM paper and extending it with new experiments on additional datasets and modifications to evaluate its generalization and robustness.

## Key Contributions of RobustSAM
1. **Anti-Degradation Output Token Generation (AOTG):** Refines the output token to be resilient to degradation.
2. **Anti-Degradation Mask Feature Generation (AMFG):** Extracts degradation-invariant features aligned with clear image features.
3. **Robust-Seg Dataset:** A large-scale dataset of 688K image-mask pairs with 15 types of synthetic degradations.
