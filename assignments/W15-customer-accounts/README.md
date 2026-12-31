2\. Core — Nhận diện vấn đề

&#x09;1. Một dòng trong bảng Excel đại diện cho gì? Cột nào giúp tìm đúng một dòng?

&#x09;- Mỗi dòng trong bang đại diện cho 1 tài khoản (kèm theo thông tin khách hang sở hữu tài khoản đó \& chi nhánh quản lý khách hang)

&#x09;- Cột account-id giúp tìm đúng 1 dòng duy nhất



&#x09;2. Những thông tin nào được lưu lặp lại? Nêu ví dụ cụ thể bằng mã trong bảng.

&#x09;- thông tin về khách hang (customer\_id \& customer\_name) \& chi nhánh (branch\_id \& branch\_name) bị lặp lại

&#x09;- Ví dụ: Khách hàng An có mã khách hàng là C01 lặp lại ở dòng số 1 \& số 2

&#x09;	Khách hàng Chi có mã khách hàng là C03 lặp lại ở dòng số 4 \& số 5

&#x09;

&#x09;3. Nếu An đổi tên, cần sửa những dòng nào? Điều gì xảy ra nếu chỉ sửa một dòng?

&#x09;- Nếu An đổi tên cần sửa đồng thời cả 2 dòng số 1 \& số 2

&#x09;- Nếu chỉ sửa 1 dòng, dữ liệu sẽ bị mâu thuẫn vì cùng 1 mã khách hàng C01 nhưng lại có 2 khách hàng khác nhau



&#x09;4. Nếu chi nhánh B03 mới mở và chưa có khách hàng, bạn có thể ghi nhận chi nhánh đó mà không tạo khách hàng hoặc tài khoản giả không? Vì sao?

&#x09;- Không thể ghi nhận chi nhanh B03 mà không tạo khách hàng giả

&#x09;- Vì kiểu dữ liệu nhập vào bang đều là text \& not null, nếu chỉ có mã chi nhánh mới mà không có thông tin khách hàng thì sẽ vi phạm logic bang



&#x09;5. Nếu xóa dòng A103 khi Bình đóng tài khoản, ngoài thông tin tài khoản, bảng còn mất thông tin gì?

&#x09;- Xóa dòng A103 thì sẽ mất hết các thông tin còn lại vì A103 là dòng duy nhất lưu trữ thông tin về tài khoản của Bình



3\. Core — Thiết kế lại dữ liệu

&#x09;- Chia làm 3 bang

&#x09;Bảng 1: chi nhánh (branch\_id, branch\_name)

&#x09;một dòng đại diện cho 1 chi nhánh ngân hàng

&#x09;Khóa chính(PK): branch\_id

&#x09;khóa ngoại(FK): không có

&#x09;tình huống thêm chi nhánh mới B03 \& chưa có khách hàng nào. tách bảng ra có thể thêm chi nhánh mới mà không cần tạo thông tin khách hàng giả



&#x09;Bảng 2: khách hàng (customer\_id, customer\_name, branch\_id)

&#x09;một dòng đại diện cho 1 khách hàng cùng chi nhánh đang quản lý khách hàng đó

&#x09;Khóa chính(PK): customer\_id

&#x09;khóa ngoại(FK): branch\_id tham chiếu đến branch\_id của bảng chi nhánh

&#x09;tình huống sửa đổi tên khách hàng An (C01), chỉ cần update 1 dòng duy nhất trong bảng khách hàng \& loại bỏ nguy cơ mâu thuẫn dữ liệu giữa tài khoản A101 \& A102

&#x09;

&#x09;Bảng 3: tài khoản (account\_id, account\_type, customer\_id)

&#x09;một dòng đại diện cho 1 tài khoản ngân hàng cùng khách hàng sở hữu tài khoản đó

&#x09;Khóa chính(PK): account\_id

&#x09;khóa ngoại(FK): customer\_id tham chiếu đến customer\_id của bảng khách hàng

&#x09;tình huống xóa A013 khi khách hàng Bình đóng tài khoản, hệ thống chỉ xóa thông tin A103 còn thông tin khách hàng vẫn giữ nguyên

4. Core — Triển khai trên PostgreSQL
![Sơ đồ ERD](images/ERD.png)

5. Core — Kiểm chứng bằng JOIN
kết quả tự kiểm tra Q1 - Q4
Q1: 3 dòng C01, C02, C03

Q2: 5 dòng từ A101 ~ A105

Q3: 5 dòng từ A101 ~ A105, khớp với dữ liệu ban đầu add vào bảng

Q4: 6 dòng, do có add thêm khách hàng Dung
- ở Q4 Dung có xuất hiện, vì sử dụng LEFT JOIN với bảng customers nằm bên trái, nên mọi khách hàng đều được hiển thị mặc dù khách hàng đó chưa có account_id
- cột account_id & account_type hiển thị NULL 
- vì mối quan hệ giữa khách hàng và tài khoản là 1-N(1 khách hàng có thể có nhiều tài khoản), do vậy số dòng kết quả có thể lớn hơn số khách hàng



