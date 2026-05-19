# Experimental Setup

## Experimental Environment
- **Hardware:**
  - Training: 8x Nvidia A100 GPUs.
  - Inference: Optimized for typical research laboratories (e.g., single GPU).
- **GPU Setup:** Distributed training using 8 GPUs for large-scale dataset.
- **Training Time:** Approximately 30 hours for 130,000 iterations (40 epochs).
- **Frameworks and Libraries:**
  - PyTorch (implied by SAM and typical CV research).
  - Segment Anything Model (SAM) as the foundation.
  - Albumentations and imgaug for synthetic degradations.

## Implementation Details
- **Hyperparameters:**
  - Learning Rate: 0.0005.
  - Epochs: 40.
  - Iterations: 130,000.
  - Batch Size: 8 (per 8 GPUs, total batch size 64?).
- **Prompt Settings:**
  - Point-based prompts (randomly sampled from ground truth).
  - Bounding box prompts (generated from ground truth corners).
- **Training Strategy:**
  - Frozen original SAM parameters.
  - Trainable modules: AOTG, AMFG, Robust Output Token (ROT), and a three-layer MLP.

## Installation and Dependencies
- Core SAM dependencies.
- `albumentations`, `imgaug` for Robust-Seg.
- `opencv-python`, `matplotlib`, `numpy`, `torch`, `torchvision`.
