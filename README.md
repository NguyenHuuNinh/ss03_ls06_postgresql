ĐỀ BÀI
Yêu cầu:

Tạo một database có tên LibraryDB
Trong database, tạo một schema library
Trong schema library, tạo bảng Books với các cột:
book_id (số nguyên, khóa chính)
title (chuỗi ký tự)
author (chuỗi ký tự)
published_year (năm xuất bản, kiểu integer)
available (boolean, mặc định là TRUE)
Tạo bảng Members với các cột:
member_id (số nguyên, khóa chính)
name (chuỗi ký tự)
email (chuỗi ký tự, không được trùng)
join_date (ngày, mặc định ngày hiện tại)
