SELECT current_database(), current_user;
BEGIN;

DROP TABLE IF EXISTS public.dml_products;
DROP TABLE IF EXISTS public.product_categories;

CREATE TABLE public.product_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    category_description TEXT NOT NULL
);

INSERT INTO public.product_categories (category_id, category_name, category_description)
VALUES
    (1, 'Thời trang', 'Quần áo và phụ kiện'),
    (2, 'Văn phòng phẩm', 'Đồ dùng học tập và làm việc'),
    (3, 'Gia dụng', 'Đồ dùng trong nhà');

CREATE TABLE public.dml_products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES public.product_categories (category_id),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    note TEXT
);

INSERT INTO public.dml_products
    (product_id, product_name, category_id, unit_price, stock_quantity, note)
VALUES
    (1, 'Áo', 1, 100000, 5, NULL),
    (2, 'Túi', 1, 150000, 0, 'Mẫu mới'),
    (3, 'Bút', 2, 10000, 10, NULL),
    (4, 'Sổ', 2, 30000, 8, 'Bìa cứng'),
    (5, 'Mũ', 1, 80000, 3, NULL);

COMMIT;

SELECT product_id, product_name, category_id
FROM public.dml_products
ORDER BY product_id;

SELECT category_id, category_name, category_description
FROM public.product_categories
ORDER BY category_id;

SELECT p.product_name, p.stock_quantity, c.category_description
FROM public.dml_products AS p
INNER JOIN public.product_categories AS c
    ON p.category_id = c.category_id
WHERE c.category_name = 'Thời trang'
  AND p.stock_quantity > 0
ORDER BY p.product_id;

SELECT c.category_name, p.product_name
FROM public.product_categories AS c
INNER JOIN public.dml_products AS p ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_id;

SELECT c.category_name, p.product_name
FROM public.product_categories AS c
LEFT JOIN public.dml_products AS p ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_id;

SELECT c.category_name, p.product_name
FROM public.product_categories AS c
RIGHT JOIN public.dml_products AS p ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_id;


--Core 1: tạo bảng stock receipts với receipt id là PK
CREATE TABLE public.stock_receipts (
    receipt_id INT PRIMARY KEY,
    product_id INT NOT NULL REFERENCES public.dml_products(product_id),
    received_on DATE NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

--Core 2 nhập dữ liệu cho bảng & kiểm tra bảng sau khi nhập dữ liệu
INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);
SELECT *FROM public.stock_receipts
ORDER BY receipt_id;

-- Core 3 Sửa, xóa và đọc lại
-- sửa quantity id 102
SELECT *FROM public.stock_receipts
WHERE receipt_id = 102;
update public.stock_receipts
set quantity = 5
WHERE receipt_id = 102;
SELECT *FROM public.stock_receipts
WHERE receipt_id = 102;

-- xóa id 105
SELECT *FROM public.stock_receipts
WHERE receipt_id = 105;
DELETE FROM public.stock_receipts
WHERE receipt_id = 105;
SELECT *FROM public.stock_receipts
ORDER BY receipt_id;

--lấy 2 nhập gần nhất
SELECT *FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;

-- Core 4 Trả lời bằng JOIN
-- Q1 xem lịch sử nhập hàng
SELECT sr.receipt_id, sr.received_on, sr.quantity, p.product_name, c.category_description
FROM public.stock_receipts as sr
inner JOIN public.dml_products as p
ON sr.product_id = p.product_id
inner JOIN public.product_categories as c
ON p.category_id = c.category_id
ORDER by sr.receipt_id asc;

-- Q2 Xem tất cả sản phẩm
SELECT p.product_id, p.product_name, sr.receipt_id, sr.received_on
FROM public.dml_products as p
left JOIN public.stock_receipts as sr
ON p.product_id = sr.product_id
ORDER by p.product_id asc, sr.receipt_id asc;

-- Q3 Tìm sản phẩm chưa có lần nhập
SELECT p.product_id, p.product_name
FROM public.dml_products as p
left JOIN public.stock_receipts as sr
ON p.product_id = sr.product_id
WHERE sr.receipt_id is null
ORDER by p.product_id asc;

-- 5 stretch - một cách ghép khác
SELECT p.product_id, p.product_name, sr.receipt_id, sr.received_on
FROM public.stock_receipts as sr
RIGHT JOIN public.dml_products as p
ON p.product_id = sr.product_id
ORDER by p.product_id asc, sr.receipt_id asc;
