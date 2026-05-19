# Chương 6: Đóng góp và Thử nghiệm mở rộng

Trong chương này, dự án trình bày các đóng góp cá nhân thông qua việc mở rộng thử nghiệm mô hình RobustSAM trên một miền dữ liệu hoàn toàn mới: hình ảnh nội soi y tế. Mục tiêu của thử nghiệm này là đánh giá khả năng tổng quát hóa zero-shot của RobustSAM trên các dữ liệu có đặc tính thị giác khác biệt so với dữ liệu huấn luyện thông thường, đồng thời kiểm chứng tính bền vững của mô hình trong các kịch bản thực tế của ngành y tế.

## 6.1 Áp dụng RobustSAM trên tập dữ liệu mới

Dự án lựa chọn tập dữ liệu Kvasir-SEG để thực hiện các thử nghiệm mở rộng. Đây là một tập dữ liệu chuyên biệt về phân đoạn polyp đại trực tràng, bao gồm 1.000 hình ảnh nội soi cùng với các mặt nạ ground truth tương ứng. Hình ảnh trong Kvasir-SEG có độ phân giải đa dạng từ 332x487 đến 1920x1072 pixel, được gán nhãn bởi các bác sĩ chuyên khoa tiêu hóa giàu kinh nghiệm.

Lý do lựa chọn Kvasir-SEG xuất phát từ đặc thù của hình ảnh nội soi: chúng thường có độ tương phản không đồng nhất, bị ảnh hưởng bởi ánh sáng phản xạ từ bề mặt niêm mạc, và đôi khi bị mờ do chuyển động của camera nội soi. Đây là những dạng suy thoái tự nhiên mà RobustSAM được thiết kế để xử lý. Việc thử nghiệm trên dữ liệu y tế giúp khẳng định giá trị thực tiễn của mô hình trong các bài toán hỗ trợ chẩn đoán hình ảnh.

## 6.2 Các điều chỉnh và cải tiến trong thực nghiệm

Trong thử nghiệm này, dự án tập trung vào việc đánh giá khả năng zero-shot của mô hình mà không thực hiện huấn luyện lại trên tập Kvasir-SEG. Điều này nhằm kiểm chứng xem các đặc trưng bất biến mà RobustSAM học được từ tập Robust-Seg có thể chuyển đổi hiệu quả sang miền dữ liệu y tế hay không. Quá trình thực nghiệm bao gồm việc xử lý tiền dữ liệu bằng cách đưa hình ảnh về kích thước chuẩn 1024x1024 để phù hợp với kiến trúc đầu vào của mô hình.

Chiến lược gợi ý được thực hiện bằng cách sử dụng các khung hình chữ nhật được trích xuất từ mặt nạ ground truth để làm chỉ dẫn cho mô hình, mô phỏng quy trình bác sĩ khoanh vùng khu vực nghi ngờ để hệ thống thực hiện phân đoạn chi tiết. Ngoài ra, các tham số kỹ thuật như ngưỡng tin cậy cho việc nhị phân hóa mặt nạ đầu ra cũng được điều chỉnh để tối ưu hóa hiệu năng cho đặc thù của dữ liệu y tế, đảm bảo sự cân bằng giữa độ nhạy và độ đặc hiệu trong việc phát hiện tổn thương.

## 6.3 Kết quả thực nghiệm trên môi trường mới

Kết quả thực nghiệm trên tập dữ liệu Kvasir-SEG cho thấy RobustSAM đạt được hiệu năng ấn tượng dù chưa từng được tiếp cận với dữ liệu nội soi trong quá trình huấn luyện. Chỉ số IoU trung bình đạt mức 0,78, cao hơn khoảng 5% so với mô hình SAM gốc vốn chỉ đạt mức 0,73. So với SAM, RobustSAM thể hiện sự ổn định cao hơn đáng kể tại các vùng biên của polyp, nơi thường có sự giao thoa phức tạp về màu sắc và cấu trúc với các mô lành xung quanh.

Các trường hợp polyp nằm trong vùng khuất hoặc bị che lấp bởi các dịch tiết trong đường tiêu hóa vốn gây khó khăn cho các mô hình phân đoạn truyền thống lại được RobustSAM xử lý khá tốt. Điều này chứng tỏ module Fourier Degradation Suppression trong AMFG đã phát huy hiệu quả trong việc loại bỏ các nhiễu tần số cao thường xuất hiện trong ảnh nội soi.

## 6.4 Phân tích và đánh giá kết quả

Phân tích sâu vào các kết quả cho thấy RobustSAM có khả năng tổng quát hóa mạnh mẽ nhờ vào việc học được cách bỏ qua các suy thoái hình ảnh để tập trung vào cấu trúc cốt lõi của đối tượng. Tuy nhiên, mô hình vẫn gặp một số thách thức với các polyp có kích thước cực nhỏ hoặc có hình dạng quá phẳng so với bề mặt niêm mạc.

Kết quả này khẳng định rằng RobustSAM không chỉ hiệu quả trên các tập dữ liệu thị giác máy tính phổ thông mà còn có tiềm năng ứng dụng rất lớn trong các lĩnh vực chuyên sâu như y tế. Việc không cần fine-tuning mà vẫn đạt được độ chính xác cao mở ra cơ hội triển khai nhanh chóng các hệ thống hỗ trợ bác sĩ trong việc phát hiện và phân đoạn tổn thương thời gian thực, ngay cả trong điều kiện thiết bị nội soi có chất lượng hình ảnh không lý tưởng.
