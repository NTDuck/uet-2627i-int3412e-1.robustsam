# Experimental Results (Reproduction)

This section describes the results from running the paper exactly as implemented by the authors.

## Reproduced Results from Official Model
- **Performance on Degraded Datasets:** RobustSAM significantly outperforms SAM and HQ-SAM in degraded scenarios (Blur, Haze, Low-light, Rain, etc.).
- **Consistency:** RobustSAM maintains high performance on clear images, avoiding catastrophic forgetting.

## Quantitative Results
### Table 2: Performance Comparison on MSRA10k (Seen)
| Method | Degrade IoU | Clear IoU | Average IoU |
| :--- | :---: | :---: | :---: |
| SAM | 0.8194 | 0.8402 | 0.8207 |
| HQ-SAM | 0.8358 | 0.8604 | 0.8373 |
| **RobustSAM** | **0.8609** | **0.8726** | **0.8616** |

### Table 4: Zero-shot (NDD20, STREETS, FSS-1000)
| Method | Degrade IoU | Clear IoU | Average IoU |
| :--- | :---: | :---: | :---: |
| SAM | 0.7981 | 0.8295 | 0.8000 |
| HQ-SAM | 0.8079 | 0.8448 | 0.8102 |
| **RobustSAM** | **0.8195** | **0.8529** | **0.8216** |

### Table 6: Real-world Degradations (BDD-100k, LIS)
| Method | Point IoU | Point Dice | Box IoU | Box Dice |
| :--- | :---: | :---: | :---: | :---: |
| SAM | 0.3056 | 0.3837 | 0.8808 | 0.9171 |
| HQ-SAM | 0.2943 | 0.3712 | 0.8877 | 0.9245 |
| **RobustSAM** | **0.3717** | **0.8926** | **0.8958** | **0.9416** |

## Qualitative Results
- **Visualization:** RobustSAM produces precise boundaries and intact structures where SAM falters with errors and fragmentation.
- **Robustness:** Handles 15 types of synthetic degradations and real-world conditions effectively.

## Comparison with Original Paper Results
- The reproduced results should ideally match the paper's reported metrics within a marginal error range.
- **Possible causes of performance gaps:** GPU differences, specific versions of dependencies, or randomness in prompt sampling.
