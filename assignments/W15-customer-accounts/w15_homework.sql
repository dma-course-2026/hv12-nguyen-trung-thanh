BEGIN ;

CREATE SCHEMA IF NOT EXISTS w15_homework;
-- Tạo bảng branchs
CREATE TABLE w15_homework.branches (
    branch_id   VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL
);

-- Tạo bảng khách hàng
CREATE TABLE w15_homework.customers (
    customer_id   VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    branch_id     VARCHAR(10) NOT NULL,
    CONSTRAINT fk_customers_branch
        FOREIGN KEY (branch_id)
        REFERENCES w15_homework.branches (branch_id)
);

-- Tạo bảng tài khoản
CREATE TABLE w15_homework.accounts (
    account_id   VARCHAR(10) PRIMARY KEY,
    account_type VARCHAR(50) NOT NULL,
    customer_id  VARCHAR(10) NOT NULL,
    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id)
        REFERENCES w15_homework.customers (customer_id)
);

-- Nạp dữ liệu bảng branches
INSERT INTO w15_homework.branches (branch_id, branch_name)
VALUES
    ('B01', 'Hà Nội'),
    ('B02', 'Đà Nẵng');
-- Nạp dữ liệu bảng customers
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES
    ('C01', 'An', 'B01'),
    ('C02', 'Bình', 'B01'),
    ('C03', 'Chi', 'B02');
-- Nạp dữ liệu bảng accounts
INSERT INTO w15_homework.accounts (account_id, account_type, customer_id)
VALUES
    ('A101', 'Thanh toán', 'C01'),
    ('A102', 'Tiết kiệm', 'C01'),
    ('A103', 'Thanh toán', 'C02'),
    ('A104', 'Thanh toán', 'C03'),
    ('A105', 'Tiết kiệm', 'C03');
-- Kiểm tra bảng sau khi nạp data
SELECT * FROM w15_homework.branches;
SELECT * FROM w15_homework.customers;
SELECT * FROM w15_homework.accounts;
-- Core 5 Kiểm chứng bằng JOIN
-- Q1 Liệt kê mã khách, tên khách và tên chi nhánh quản lý. Mỗi khách hàng xuất hiện một lần.
SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name
FROM w15_homework.customers AS c
INNER JOIN w15_homework.branches AS b
    ON c.branch_id = b.branch_id
ORDER BY c.customer_id;

-- Q2 Liệt kê mã tài khoản, loại tài khoản và tên chủ tài khoản.
SELECT
    a.account_id,
    a.account_type,
    c.customer_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c
    ON a.customer_id = c.customer_id
ORDER BY a.account_id;

-- Q3 Dùng JOIN để khôi phục đủ sáu cột theo đúng thứ tự của bảng Excel. Sắp xếp theo mã tài khoản và đối chiếu từng dòng với dữ liệu đầu vào.
SELECT
    a.account_id,
    a.account_type,
    c.customer_id,
    c.customer_name,
    b.branch_id,
    b.branch_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c
    ON a.customer_id = c.customer_id
INNER JOIN w15_homework.branches AS b
    ON c.branch_id = b.branch_id
ORDER BY a.account_id;

-- Q4 Thêm khách hàng C04 tên Dung, do B02 quản lý, chưa mở tài khoản. Sau đó liệt kê tất cả khách hàng cùng mã tài khoản và loại tài khoản nếu có. Sắp xếp theo mã khách rồi mã tài khoản.
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES ('C04', 'Dung', 'B02');
SELECT
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type
FROM w15_homework.customers AS c
LEFT JOIN w15_homework.accounts AS a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id, a.account_id;