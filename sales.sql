CREATE DATABASE "LibraryDB";

-- 2. Tạo schema có tên library
CREATE SCHEMA library;

-- 3 & 4a. Tạo bảng books với các cột theo yêu cầu
CREATE TABLE library.books (
    book_id SERIAL PRIMARY KEY,-- SERIAL giúp cột số nguyên tự động tăng
    title VARCHAR(100) NOT NULL,-- Chuỗi tối đa 100 ký tự, cấm để trống
    author VARCHAR(50) NOT NULL,-- Chuỗi tối đa 50 ký tự, cấm để trống
    published_year INTEGER,-- Kiểu số nguyên cho năm xuất bản
    price NUMERIC(10, 2)-- Kiểu số thực (NUMERIC rất phù hợp để lưu giá tiền chính xác)
);

ALTER TABLE library.books
ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

DROP TABLE library.books;
-- 1. Tạo schema sales
CREATE SCHEMA sales;
-- Tạo bảng Members trước 
CREATE TABLE public.Members (
    member_id SERIAL PRIMARY KEY
);
-- 2. Tạo bảng Products
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255),
    price NUMERIC(10, 2),
    stock_quantity INTEGER
);
-- 3. Tạo bảng Orders (Chạy mượt mà vì bảng Members ở trên đã tồn tại)
CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INTEGER REFERENCES public.Members(member_id)
);
-- 4. Tạo bảng OrderDetails
CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES sales.Orders(order_id),
    product_id INTEGER REFERENCES sales.Products(product_id),
    quantity INTEGER
);
-- Tạo lại bảng books
CREATE TABLE library.books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    published_year INTEGER,
    available BOOLEAN DEFAULT TRUE   
);
-- Cập nhật bảng member
ALTER TABLE public.Members
ADD COLUMN name VARCHAR(255),
ADD COLUMN email VARCHAR(255) UNIQUE,         
ADD COLUMN join_date DATE DEFAULT CURRENT_DATE; 