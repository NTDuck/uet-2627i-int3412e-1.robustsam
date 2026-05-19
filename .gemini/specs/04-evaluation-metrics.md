# Evaluation Metrics

The following metrics are used to evaluate the performance of RobustSAM and compare it with the baseline SAM.

## 1. Intersection over Union (IoU)
Measures the area of overlap between the predicted segmentation and the ground truth divided by the area of union.
$$IoU = \frac{|P \cap G|}{|P \cup G|}$$

## 2. Dice Coefficient (Dice)
A statistical tool that measures the similarity between two sets of data.
$$Dice = \frac{2|P \cap G|}{|P| + |G|}$$

## 3. Pixel Accuracy (PA)
Quantifies the proportion of correctly classified pixels in an image.
$$PA = \frac{\sum_{i=1}^{N} \mathbb{1}(p_i = g_i)}{N}$$

## 4. Average Precision (AP)
Measures the average of precision scores at different thresholds.
$$AP = \frac{1}{N_{thres}} \sum_{t=1}^{N_{thres}} Precision(t)$$
Sub-metrics include $AP_S$ (Small), $AP_M$ (Medium), and $AP_L$ (Large).
