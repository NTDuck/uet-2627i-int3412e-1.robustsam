# 4. Thiết lập thực nghiệm và Tái hiện

## 4.1 Môi trường thực nghiệm

Trong quá trình tái hiện và phát triển RobustSAM, môi trường thực nghiệm được thiết lập nhằm đảm bảo khả năng tính toán cho việc huấn luyện và kiểm thử mô hình.

*   **Thông số phần cứng:** Việc huấn luyện mô hình RobustSAM đòi hỏi hiệu năng tính toán cao. Theo bài báo gốc, mô hình được huấn luyện trên hệ thống sử dụng 8 GPU NVIDIA A100. Trong điều kiện phòng thí nghiệm thông thường, việc thực thi (inference) có thể thực hiện trên các GPU dòng tiêu dùng như RTX 3090 hoặc RTX 4090.
*   **Thiết lập GPU:** Sử dụng CUDA phiên bản 11.8 trở lên để tối ưu hóa hiệu năng tính toán trên các nhân Tensor.
*   **Thời gian huấn luyện:** Quá trình huấn luyện RobustSAM trên tập dữ liệu Robust-Seg mất khoảng 30 giờ cho 130.000 lần lặp (tương đương 40 epoch) trên hệ thống 8 GPU A100.
*   **Framework và thư viện:**
    *   **PyTorch:** Framework chính để xây dựng và huấn luyện mô hình.
    *   **Segment Anything Model (SAM):** Thư viện gốc từ Meta AI được sử dụng làm nền tảng.
    *   **Albumentations & imgaug:** Các thư viện hỗ trợ tạo các biến dạng hình ảnh (degradations) tổng hợp.

## 4.2 Dữ liệu sử dụng trong tái hiện

Dữ liệu là thành phần cốt lõi để RobustSAM đạt được khả năng chống chịu các biến dạng hình ảnh.

*   **Dữ liệu từ bài báo gốc (Robust-Seg):** Tập dữ liệu này bao gồm 688.000 cặp hình ảnh-mặt nạ, được tổng hợp từ 7 tập dữ liệu nổi tiếng như LVIS, COCO, MSRA10K... Mỗi hình ảnh được áp dụng 15 loại biến dạng khác nhau như nhiễu (noise), mờ (blur), thiếu sáng (low-light), mưa (rain), tuyết (snow)...
*   **Dữ liệu bổ sung do sinh viên lựa chọn:** Để đánh giá khả năng tổng quát hóa, nhóm lựa chọn tập dữ liệu **Kvasir-SEG** (nội soi y tế) hoặc **SUIM** (hình ảnh dưới nước). Các tập dữ liệu này có đặc thù về nhiễu và chất lượng hình ảnh khác biệt so với dữ liệu tự nhiên, giúp kiểm chứng độ bền vững của RobustSAM trong các lĩnh vực chuyên biệt.

## 4.3 Chi tiết cài đặt

*   **Siêu tham số (Hyperparameters):**
    *   Tốc độ học (Learning rate): 0.0005.
    *   Số epoch: 40.
    *   Kích thước lô (Batch size): 8 (trên mỗi GPU).
*   **Cài đặt Prompt:**
    *   Sử dụng cả point prompts (điểm được lấy ngẫu nhiên từ ground truth) và bounding box prompts (khung bao quanh đối tượng).
    *   Mô hình được tối ưu hóa để xử lý các prompt này một cách ổn định ngay cả khi hình ảnh đầu vào bị biến dạng nặng.

## 4.4 Thực thi mã nguồn chính thức

*   **Quy trình cài đặt:**
    1.  Cài đặt các thư viện phụ thuộc: `torch`, `torchvision`, `opencv-python`.
    2.  Cài đặt SAM từ repository chính thức của Meta.
    3.  Tích hợp các module chống biến dạng (AOTG, AMFG) vào kiến trúc SAM.
*   **Các thư viện quan trọng:** `segment-anything`, `albumentations`, `pycocotools`.
*   **Pipeline thực thi (Inference):** Hình ảnh đầu vào -> Image Encoder -> AMFG -> Mask Decoder (kết hợp AOTG cho Output Token) -> Kết quả phân vùng.
*   **Thách thức trong quá trình tái hiện:**
    *   Yêu cầu tài nguyên GPU lớn cho việc huấn luyện lại từ đầu.
    *   Việc quản lý và xử lý tập dữ liệu Robust-Seg với dung lượng lớn.
    *   Đảm bảo sự nhất quán giữa các phiên bản thư viện (PyTorch, CUDA).

## 4.5 Các chỉ số đánh giá

Hiệu năng của mô hình được đánh giá qua các chỉ số tiêu chuẩn trong bài toán phân vùng hình ảnh:
*   **IoU (Intersection over Union):** Tỷ lệ giữa phần giao và phần hợp của vùng dự đoán với ground truth.
*   **Dice Coefficient:** Chỉ số tương đồng Dice, đánh giá độ khớp của mặt nạ.
*   **Pixel Accuracy:** Độ chính xác ở mức pixel.
*   **AP (Average Precision):** Độ chính xác trung bình tại các ngưỡng IoU khác nhau, đặc biệt quan trọng khi đánh giá trên tập dữ liệu COCO.
