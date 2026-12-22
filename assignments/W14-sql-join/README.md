1. Cách chuẩn bị 2 bảng từ bài 01
- Bảng public.product_categories: dùng creat table tạo bảng với 3 cột category_id(PK), category_name, category_description => dùng insert into để nạp dữ liệu 3 dòng
- Bảng public.dml_products: dùng creat table tạo bảng với 3 cột product_id(PK), category_id(FK), product_name, unit_price, stock_quantity, note => dùng insert into để nạp dữ liệu 5 dòng

2. Số dòng và kết quả chính của Q1–Q3
Q1 xem lịch sử nhập hàng: 4 dòng, Hiển thị 4 lần nhập (101, 102, 103, 104) kèm tên sản phẩm, số lượng nhập và mô tả danh mục. Sản phẩm **Áo** xuất hiện 2 lần với mã 101 và 102
Q2 xem tất cả sản phẩm: 6 dòng, Gồm 4 dòng có thông tin nhập hàng và 2 dòng sản phẩm chưa từng nhập nên receipt_id và received_on = NULL
Q3 tìm sản phẩm chưa có lần nhập: 2 dòng, Trả về đúng 2 sản phẩm chưa từng có bản ghi nhập hàng là **Túi** và **Mũ** (sử dụng receipt_id để định nghĩa sản phẩm chưa có lần nhập nào)

3. Giải thích vì sao "Áo" xuất hiện hai lần trong Q1 mà không phải lỗi trùng dữ liệu.
Q1 là xem lịch sử nhập hàng, nghĩa là mỗi dòng trong bảng sẽ đại diện cho 1 lần nhập hàng
sản phẩm "Áo" có 2 lần nhập hàng có receipt_id là "101"&"102" và thời điểm received_on khác nhau
=> do vậy khi chạy lệnh xem lịch sử nhập hàng, kết quả trả ra sẽ có 2 "Áo" và không bị lỗi (hiển thị số lần nhập hàng)