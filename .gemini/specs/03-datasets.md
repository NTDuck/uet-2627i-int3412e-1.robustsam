# Datasets

## Robust-Seg Dataset
Robust-Seg is a comprehensive collection of 688K image-mask pairs with 15 types of synthetic degradations.
- **Source Datasets:** LVIS, ThinObject-5k, MSRA10K, NDD20, STREETS, FSS-1000, and COCO.
- **Synthetic Degradations (15 types):** Blur, haze, low-light, rain, snow, Gaussian noise, ISO noise, impulse noise, re-sampling blur, motion blur, zoom blur, color jitter, compression artifacts, elastic transformation, frosted glass blur, and contrast adjustments.
- **Data Split:**
  - Training: MSRA10K, ThinObject-5k, LVIS (and their augmentations).
  - Validation/Test (Seen): MSRA10K, LVIS.

## Datasets for Zero-Shot Testing
- **Synthetic Degradations:** NDD20, STREETS, FSS-1000, COCO.
- **Real-World Degradations:**
  - **BDD-100k:** Real-world driving scenarios with various weather and lighting.
  - **LIS:** Real-world low-light images.

## Student Selected Additional Dataset
*(To be determined during the project extension phase)*
- Potential candidates: Medical imaging (e.g., Kvasir-SEG) or Underwater images (e.g., SUIM).
