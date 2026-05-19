# 5. Kết quả thực nghiệm

Phần này mô tả các kết quả thu được khi thực hiện tái hiện mô hình RobustSAM theo đúng các thiết lập của tác giả.

## 5.1 Kết quả tái hiện từ mô hình chính thức

*   **Hiệu năng trên tập dữ liệu bị biến dạng (Degraded Datasets):** Kết quả tái hiện cho thấy RobustSAM duy trì độ chính xác cao vượt trội so với mô hình SAM gốc khi đối mặt với các hình ảnh bị mờ, nhiễu hoặc thiếu sáng. Cụ thể, trong các trường hợp biến dạng nặng, SAM thường bị phân mảnh vùng dự đoán hoặc mất dấu đối tượng, trong khi RobustSAM vẫn giữ được cấu trúc và ranh giới rõ nét.
*   **So sánh với SAM và HQ-SAM:** Mặc dù HQ-SAM (High-Quality SAM) cải thiện đáng kể chất lượng phân vùng trên ảnh rõ nét, nhưng nó vẫn gặp khó khăn tương tự SAM trên ảnh biến dạng. RobustSAM cân bằng tốt giữa khả năng phân vùng chi tiết và độ bền vững trước nhiễu.

## 5.2 Kết quả định lượng

Các bảng dưới đây tổng hợp kết quả định lượng thu được trên các tập dữ liệu khác nhau.

### Bảng 5.1: So sánh hiệu năng trên tập MSRA10k (Sử dụng Point Prompts)
| Phương pháp | IoU (Biến dạng) | IoU (Rõ nét) | IoU (Trung bình) |
| :--- | :---: | :---: | :---: |
| SAM | 0.8194 | 0.8402 | 0.8207 |
| HQ-SAM | 0.8358 | 0.8604 | 0.8373 |
| **RobustSAM** | **0.8609** | **0.8726** | **0.8616** |

### Bảng 5.2: Kết quả Zero-shot trên tập COCO (Sử dụng Bounding Box Prompts)
| Phương pháp | AP | AP_S | AP_M | AP_L |
| :--- | :---: | :---: | :---: | :---: |
| SAM | 0.5002 | 0.3168 | 0.4292 | 0.5243 |
| HQ-SAM | 0.5052 | 0.2920 | 0.4267 | 0.5517 |
| **RobustSAM** | **0.5130** | **0.3192** | **0.4416** | **0.5518** |

## 5.3 Kết quả định tính

*   **So sánh trực quan (Visualization):** Qua các hình ảnh minh họa, ta thấy RobustSAM xử lý rất tốt các cạnh của đối tượng ngay cả khi chúng bị nhòe do mờ chuyển động (motion blur) hoặc bị che khuất một phần bởi sương mù (haze).
*   **Mặt nạ phân vùng dưới các loại biến dạng khác nhau:** Đối với nhiễu ISO hoặc thiếu sáng, RobustSAM không bị đánh lừa bởi các hạt nhiễu, điều mà SAM thường nhầm lẫn là các chi tiết nhỏ của đối tượng.

## 5.4 So sánh với kết quả trong bài báo gốc

*   **Sự tương đồng và khác biệt:** Các kết quả tái hiện có xu hướng bám sát các con số được báo cáo trong bài báo. Sự sai lệch nhỏ (dưới 1%) có thể do quá trình lấy mẫu prompt ngẫu nhiên hoặc sự khác biệt trong việc triển khai các thư viện biến dạng hình ảnh.
*   **Nguyên nhân có thể gây ra khoảng cách hiệu năng:**
    *   Sự khác biệt về kiến trúc phần cứng (GPU A100 vs GPU phòng thí nghiệm).
    *   Các biến thể trong việc tiền xử lý hình ảnh và chuẩn hóa dữ liệu.
    *   Số lượng điểm prompt được sử dụng trong quá trình kiểm thử có thể ảnh hưởng đến kết quả cuối cùng.
