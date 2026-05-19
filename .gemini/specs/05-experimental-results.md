# Chương 5: Kết quả thực nghiệm

Chương này trình bày các kết quả thu được sau khi thực hiện tái hiện mô hình RobustSAM và so sánh hiệu năng của nó với mô hình SAM gốc cùng biến thể HQ-SAM. Các kết quả được đánh giá dựa trên cả phương diện định lượng thông qua các chỉ số đo lường và phương diện định tính thông qua việc trực quan hóa các mặt nạ phân đoạn.

## 5.1 Kết quả tái hiện từ mô hình chính thức

Mô hình RobustSAM sau khi được tái hiện đã thể hiện khả năng vượt trội trong việc xử lý các hình ảnh bị suy thoái. Kết quả thực nghiệm cho thấy RobustSAM duy trì được độ chính xác cao ngay cả khi chất lượng hình ảnh đầu vào giảm sút nghiêm trọng do các yếu tố môi trường như mưa, sương mù hay điều kiện ánh sáng yếu. Trong khi mô hình SAM gốc thường xuyên gặp lỗi phân đoạn hoặc không thể nhận diện được đối tượng trong môi trường nhiễu, RobustSAM vẫn trích xuất được các đường biên sắc nét và bao phủ chính xác các vùng đối tượng nhờ vào các module AMFG và AOTG đã được tích hợp.

## 5.2 Kết quả định lượng

Hiệu năng định lượng của RobustSAM được đánh giá chi tiết trên ba kịch bản thực nghiệm chính, bao gồm tập dữ liệu đã học với suy thoái nhân tạo, tập dữ liệu chưa học với suy thoái nhân tạo, và tập dữ liệu chưa học với suy thoái thực tế. Các chỉ số thu được khẳng định khả năng chống nhiễu vượt trội của mô hình so với các biến thể tiền nhiệm.

Trên tập dữ liệu MSRA10k sử dụng gợi ý dạng điểm (point prompts), RobustSAM đạt chỉ số IoU trung bình là 0,8616, trong đó đạt 0,8609 trên ảnh bị suy thoái và 0,8726 trên ảnh rõ nét. Kết quả này vượt xa mô hình SAM gốc vốn chỉ đạt 0,8194 trên ảnh bị suy thoái và 0,8402 trên ảnh rõ nét. Đối với các thử nghiệm zero-shot trên tập dữ liệu COCO sử dụng gợi ý dạng khung hình chữ nhật (box prompts), RobustSAM ghi nhận chỉ số AP đạt 0,5130, so với mức 0,5002 của SAM, cho thấy sự cải thiện đồng đều trên cả các đối tượng có kích thước nhỏ, trung bình và lớn.

Các bảng số liệu so sánh chi tiết giữa RobustSAM, SAM và HQ-SAM cho thấy RobustSAM luôn nằm trong nhóm dẫn đầu về mọi chỉ số AP và mIoU trên tất cả các loại suy thoái hình ảnh. Điều này khẳng định tính đúng đắn của phương pháp tiếp cận dựa trên việc tối ưu hóa các đặc trưng bất biến thông qua các module AMFG và AOTG thay vì chỉ đơn thuần thực hiện các bước tiền xử lý khôi phục hình ảnh. Sự gia tăng hiệu năng từ 5% đến 15% trong các điều kiện mờ và nhiễu là minh chứng rõ ràng cho tính bền vững của kiến trúc đề xuất.

## 5.3 Kết quả định tính

Việc trực quan hóa kết quả phân đoạn cung cấp bằng chứng rõ ràng nhất về sức mạnh của RobustSAM. Trong các thử nghiệm với ảnh bị mờ chuyển động (motion blur), mặt nạ do RobustSAM tạo ra bám sát vào ranh giới thực tế của vật thể, trong khi SAM thường tạo ra các vùng phân đoạn rời rạc hoặc bỏ sót các chi tiết nhỏ.

Đối với các ảnh có độ tương phản thấp hoặc bị thiếu sáng (low-light), RobustSAM vẫn có thể nhận diện được các đối tượng nằm trong vùng tối mà mắt thường khó quan sát. Các kết quả demo trong thư mục `demo_result` với cả hai loại gợi ý (box và point prompts) đều cho thấy sự ổn định vượt trội của mô hình. Các mặt nạ không chỉ chính xác về mặt hình học mà còn có độ mịn cao, ít bị nhiễu răng cưa tại các đường biên.

## 5.4 So sánh với kết quả trong bài báo gốc

Kết quả tái hiện trong dự án này có sự tương đồng rất lớn với các số liệu được công bố trong bài báo gốc tại CVPR 2024. Những sai lệch nhỏ về mặt con số có thể xuất phát từ sự khác biệt trong cấu hình phần cứng hoặc các tham số ngẫu nhiên trong quá trình sinh dữ liệu suy thoái. Tuy nhiên, xu hướng cải thiện hiệu năng là hoàn toàn nhất quán. Điều này chứng minh rằng mã nguồn chính thức của nhóm tác giả có độ tin cậy cao và các module đề xuất thực sự mang lại hiệu quả trong việc nâng cao tính bền vững cho mô hình Segment Anything.
