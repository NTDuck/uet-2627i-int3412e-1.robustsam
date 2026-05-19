# Chương 4: Thiết lập thực nghiệm và Tái hiện

Trong chương này, báo cáo trình bày chi tiết về môi trường thực nghiệm, cấu hình phần cứng, các tập dữ liệu được sử dụng và các thông số kỹ thuật trong quá trình tái hiện mô hình RobustSAM. Mục tiêu của phần này là cung cấp cái nhìn toàn diện về quy trình cài đặt và huấn luyện để đảm bảo tính nhất quán và khả năng tái lập của kết quả nghiên cứu.

## 4.1 Môi trường thực nghiệm

Quá trình thực hiện dự án được triển khai trên nền tảng Python 3.10 với các thư viện cốt lõi về học sâu và xử lý hình ảnh. Hệ thống sử dụng PyTorch phiên bản 2.0 trở lên, kết hợp với CUDA 11.8 để tối ưu hóa hiệu suất tính toán trên GPU. Các thư viện bổ trợ quan trọng bao gồm `torchvision`, `torchaudio` để xử lý dữ liệu đa phương tiện, `opencv-python` cho các tác vụ xử lý ảnh cơ bản, và `matplotlib` cùng `tqdm` để phục vụ việc trực quan hóa cũng như theo dõi tiến độ huấn luyện. Toàn bộ môi trường được quản lý thông qua Conda để đảm bảo tính cô lập và tránh xung đột giữa các gói phụ thuộc.

Về mặt phần cứng, quá trình huấn luyện mô hình RobustSAM được tối ưu hóa để có thể hoàn thành trong khoảng 30 giờ sử dụng hệ thống gồm 8 GPU (thông thường là NVIDIA A100 hoặc V100). Cấu hình này cho phép xử lý khối lượng dữ liệu lớn từ tập Robust-Seg một cách hiệu quả, đồng thời đáp ứng được yêu cầu về tài nguyên tính toán cho việc tinh chỉnh (fine-tuning) các biến thể của mô hình SAM như ViT-B, ViT-L và ViT-H.

## 4.2 Dữ liệu sử dụng trong tái hiện

Tập dữ liệu chính được sử dụng là Robust-Seg, một tập dữ liệu quy mô lớn bao gồm 688.000 cặp ảnh-mặt nạ (image-mask pairs). Tập dữ liệu này được xây dựng dựa trên các nguồn dữ liệu uy tín trong cộng đồng thị giác máy tính như LVIS, MSRA10K, ThinObject-5k, NDD20, STREETS và FSS-1000. Điểm đặc biệt của Robust-Seg là sự đa dạng trong các loại suy thoái hình ảnh được tích hợp, bao gồm tuyết, sương mù, mưa, nhiễu Gauss, nhiễu ISO, mờ chuyển động (motion blur), mờ do zoom, và biến đổi độ tương phản.

Trong quá trình huấn luyện, mô hình được tiếp cận với cả dữ liệu ảnh sạch và ảnh bị suy thoái tương ứng để học cách trích xuất các đặc trưng bất biến (invariant features). Ngoài các tập dữ liệu gốc từ bài báo, dự án còn mở rộng thử nghiệm trên tập dữ liệu y tế Kvasir-SEG để đánh giá khả năng tổng quát hóa của mô hình trong một miền dữ liệu hoàn toàn mới và đặc thù.

## 4.3 Chi tiết cài đặt và thông số huấn luyện

Mô hình RobustSAM được huấn luyện bằng thuật toán tối ưu Adam với tốc độ học (learning rate) khởi đầu là 1e-4 và trọng số suy giảm (weight decay) là 1e-5. Quá trình huấn luyện diễn ra trong 20 epoch, sử dụng bộ lập lịch StepLR để điều chỉnh tốc độ học sau mỗi giai đoạn nhất định. Kích thước batch (batch size) được thiết lập ở mức 2 trên mỗi GPU để cân bằng giữa bộ nhớ video và độ ổn định của gradient.

Hàm mất mát tổng hợp bao gồm Focal Loss và Dice Loss cho việc phân đoạn mặt nạ, kết hợp với các hàm mất mát về token và embedding để đảm bảo sự nhất quán giữa các đặc trưng của ảnh sạch và ảnh bị suy thoái. Các thiết lập về prompt (gợi ý) bao gồm cả box prompts và point prompts, cho phép mô hình linh hoạt trong việc tiếp nhận các chỉ dẫn từ người dùng để thực hiện phân đoạn chính xác.

## 4.4 Quy trình thực hiện và các chỉ số đánh giá

Quy trình cài đặt hệ thống được bắt đầu bằng việc thiết lập môi trường ảo thông qua Conda, tiếp theo là cài đặt các gói thư viện phụ thuộc và tải về các trọng số tiền huấn luyện của mô hình SAM gốc. Một trong những thách thức chính trong quá trình tái hiện là việc quản lý dung lượng lưu trữ khổng lồ của tập dữ liệu Robust-Seg, cũng như việc cấu hình hệ thống huấn luyện phân tán để đạt được tốc độ xử lý tối ưu.

Để đánh giá hiệu năng của mô hình một cách khách quan, dự án áp dụng các chỉ số tiêu chuẩn trong bài toán phân đoạn hình ảnh. Chỉ số Intersection over Union (IoU) được sử dụng để đo lường mức độ chồng lấp giữa mặt nạ dự đoán và mặt nạ thực tế. Hệ số Dice Coefficient giúp đánh giá độ tương đồng giữa hai tập hợp điểm ảnh, đặc biệt hiệu quả trong các trường hợp dữ liệu có sự mất cân bằng. Ngoài ra, độ chính xác ở mức điểm ảnh (Pixel Accuracy) và độ chính xác trung bình (Average Precision) cũng được tính toán để đánh giá khả năng phát hiện và phân đoạn đối tượng ở nhiều ngưỡng tin cậy khác nhau.
