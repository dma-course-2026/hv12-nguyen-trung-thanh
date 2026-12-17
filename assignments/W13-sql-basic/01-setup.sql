--3. Core B — Chuẩn bị môi trường và tạo bảng
select current_database(), current_user ;

CREATE table public.hw13_products (
product_id INTEGER PRIMARY KEY,
product_code VARCHAR(20) NOT NULL UNIQUE,
product_name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
note TEXT,
created_on DATE NOT NULL DEFAULT CURRENT_DATE,
is_active BOOLEAN NOT NULL DEFAULT TRUE
);
select * FROM public.hw13_products;

--4. Core C — Thêm dữ liệu mẫu
insert into public.hw13_products (product_id, product_code, product_name, category, unit_price, stock_quantity, note)
values 
(1, 'P001', 'Áo', 'Thời trang', 100000, 5, NULL),
(2, 'P002', 'Túi', 'Thời trang', 150000, 0, 'Mẫu mới'),
(3, 'P003', 'Bút', 'Văn phòng phẩm', 10000, 10, NULL),
(4, 'P004', 'Sổ', 'Văn phòng phẩm', 30000, 8, 'Bìa cứng'),
(5, 'P005', 'Mũ', 'Thời trang', 80000, 3, NULL),
(6, 'P006', 'Thước', 'Văn phòng phẩm', 5000, 20, NULL),
(7, 'P007', 'Bình nước', 'Gia dụng', 120000, 4, 'Giữ nhiệt'),
(8, 'P008', 'Kẹp giấy', 'Văn phòng phẩm', 10000, 0, NULL);
select * FROM public.hw13_products
ORDER BY product_id ASC;