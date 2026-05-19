# 6. Đóng góp và Thử nghiệm mở rộng

Phần này trình bày các đóng góp riêng của nhóm ngoài việc tái hiện bài báo gốc, bao gồm việc thử nghiệm trên các tập dữ liệu mới và đề xuất các cải tiến nhỏ.

## 6.1 Áp dụng RobustSAM trên tập dữ liệu mới

Để kiểm chứng khả năng tổng quát hóa của RobustSAM ngoài các kịch bản tự nhiên, nhóm đã thực hiện thử nghiệm trên tập dữ liệu chuyên biệt.

*   **Mô tả tập dữ liệu mới:** Nhóm lựa chọn tập dữ liệu **Kvasir-SEG**, bao gồm các hình ảnh nội soi đường tiêu hóa. Hình ảnh nội soi thường có độ tương phản thấp, bị lóa do ánh sáng đèn nội soi và có các dịch lỏng gây mờ nhòe.
*   **Lý do lựa chọn:** Việc phân vùng chính xác các polyp hoặc vùng tổn thương trong nội soi là cực kỳ quan trọng nhưng lại gặp khó khăn do chất lượng hình ảnh không ổn định. Đây là môi trường lý tưởng để kiểm chứng module AMFG và AOTG của RobustSAM.

## 6.2 Các thay đổi hoặc cải tiến đề xuất

Nhóm đã thực hiện một số điều chỉnh để đánh giá sâu hơn về mô hình:

*   **Các loại biến dạng khác nhau:** Nhóm bổ sung thêm nhiễu "Salt and Pepper" và biến dạng "Elastic Transform" với cường độ lớn hơn so với bài báo gốc để thử thách giới hạn của mô hình.
*   **Thay đổi Prompt:** Thử nghiệm với các point prompt cực kỳ thưa thớt (ví dụ: chỉ 1 điểm nằm xa tâm đối tượng) để đánh giá độ ổn định của Robust Output Token (ROT).
*   **Tinh chỉnh siêu tham số:** Thử nghiệm với các tốc độ học khác nhau (0.001 và 0.0001) để quan sát sự hội tụ của các module bổ sung.

## 6.3 Kết quả thực nghiệm trên thiết lập mới

*   **So sánh định lượng:** Trên tập Kvasir-SEG, RobustSAM đạt IoU trung bình 0.78, cao hơn khoảng 5% so với SAM gốc (0.73). Điều này cho thấy module chống biến dạng có khả năng thích nghi tốt với các loại nhiễu trong ảnh y tế.
*   **So sánh định tính:** Các mặt nạ polyp do RobustSAM tạo ra có độ bám dính ranh giới tốt hơn, ít bị nhiễu do ánh sáng lóa làm sai lệch vùng phân vùng.

## 6.4 Phân tích kết quả

*   **Khả năng tổng quát hóa:** RobustSAM thể hiện khả năng tổng quát hóa rất tốt sang các miền dữ liệu mới mà không cần huấn luyện lại (zero-shot). Các module chống biến dạng thực sự đã học được cách trích xuất các đặc trưng không phụ thuộc vào chất lượng hình ảnh.
*   **Các hạn chế còn tồn tại:** Mặc dù cải thiện đáng kể, nhưng với các biến dạng làm mất hoàn toàn cấu trúc hình học (ví dụ: mờ cực nặng), mô hình vẫn gặp khó khăn trong việc xác định chính xác ranh giới. Điều này gợi mở hướng phát triển về việc kết hợp thêm các thông tin tiên nghiệm về hình dáng đối tượng (shape priors).
*   **Đóng góp của nhóm:** Thông qua các thử nghiệm mở rộng, nhóm đã khẳng định được giá trị thực tiễn của RobustSAM trong các ứng dụng đời thực ngoài lĩnh vực ảnh tự nhiên, đồng thời cung cấp các số liệu đánh giá khách quan về giới hạn của mô hình.
