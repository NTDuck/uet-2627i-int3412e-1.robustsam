# Technical Requirements

## 1. Environment Setup
- **Python:** 3.8+ (recommended 3.10).
- **CUDA:** 11.7+ (recommended 11.8 or 12.1).
- **PyTorch:** 2.0+ with CUDA support.

## 2. Core Dependencies
- `torch`, `torchvision`, `torchaudio`.
- `opencv-python`, `matplotlib`, `numpy`, `pillow`.
- `pycocotools`.
- `tqdm`, `pyyaml`.
- `segment-anything` (official SAM implementation).

## 3. RobustSAM Specific Dependencies
- `albumentations`: For synthetic degradation augmentation.
- `imgaug`: Alternative augmentation library.
- `scipy`, `scikit-image`.

## 4. Installation Steps
1. Clone the RobustSAM repository (or use official code if provided).
2. Install base SAM: `pip install git+https://github.com/facebookresearch/segment-anything.git`.
3. Install other requirements: `pip install -r requirements.txt`.
4. Download pre-trained weights for SAM (e.g., `sam_vit_h_4b8939.pth`).
5. Download RobustSAM weights (if available) or prepare for training.

## 5. Dataset Preparation
- Organize Robust-Seg and other test datasets into a structured folder (e.g., `data/`).
- Ensure masks are in the correct format (usually binary images or COCO-style JSON).
