Core A — Hiểu dữ liệu và công cụ
1. Phân loại bảng sản phẩm, JSON sự kiện website, ảnh hóa đơn, ghi âm cuộc gọi thành có cấu trúc, bán cấu trúc hoặc phi cấu trúc. Nêu lý do cho từng trường hợp.
	- Phân loại bang sản phẩm: Có cấu trúc
	- JSON sự kiện website: Bán cấu trúc
	- Ảnh hóa đơn & ghi âm cuộc gọi: Phi cấu trúc

2. Muốn tổng hợp tiền từ ảnh hóa đơn, AI/OCR có thể hỗ trợ bước nào? Vì sao cần kiểm tra kết quả trước khi lưu thành bảng và dùng SQL?
	- AI/OCR có thể xử lý 4 công đoạn
		1. Tiền xử lý anh: tăng độ tương phản, khử nhiễu để ảnh rõ nét hơn, xoay ảnh về cùng 1 chiều ... (Gemini AI)
		2. Nhận diện chữ : Chuyển đổi dữ liệu anh sang text
		3. Trích xuất thông tin: Lấy thông tin cần thiết 
		4. Chuẩn hóa định dạng: đưa dữ liệu về cùng 1 quy chuẩn trước khi xuất ra (Gemini AI)
	- Vì sao cần kiểm tra kết quả trước khi lưu thành bảng và dùng SQL?
		Vì AI có thể trích xuất sai thông tin, do 1 số yếu tố ảnh hưởng như chất lượng ảnh, chữ viết ...

3. Phân biệt vai trò của DBeaver, JDBC driver, PostgreSQL và SQL trong môi trường đang dùng. Giải thích thêm dma_course là gì, dma là gì.
	- DBeaver: giao diện để viết , gửi SQL và xem kết quả
	- JDBC Driver: driver giúp giao tiếp với hệ quản trị tương ứng
	- Postgre SQL: Lưu giữ liệu, xử lý SQL và trả kết quả
	- SQL: Ngôn ngữ giao tiếp 
	- thêm dma_course là gì: tên của kho chứa dữ liệu
	- dma: tài khoản đăng nhập
4. Nêu bốn thao tác CRUD và lệnh SQL tương ứng. Vì sao chữ C trong CRUD không đồng nghĩa với CREATE TABLE?
	- CRUD: Create — Read — Update — Delete
		- Create: INSERT
		- Read: SELECT
		- Update: UPDATE
		- Delete: DELETE
	- Creat trong CRUD nghĩa là tạo 1 bản ghi mới, Creat table nghĩa là tạo bảng