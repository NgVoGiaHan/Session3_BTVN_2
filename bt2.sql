/* =============================================================================
   1. PHÂN TÍCH LỖI LOGIC:
      - Lỗi 1 (Dòng lệnh 2): Syntax Error do thiếu dấu nháy đơn (') đóng cho giá trị 
        'Giao Hàng Nhanh'. Cú pháp đúng phải là ('Giao Hàng Nhanh', '0901234567').
      - Lỗi 2 (Dòng lệnh 3): Dữ liệu bị NULL (trống) cột Phone. 
        => Nguyên nhân: Khi dùng INSERT INTO mà không liệt kê danh sách cột, máy sẽ 
           đưa giá trị vào theo thứ tự mặc định của bảng (ShipperID, ShipperName, Phone). 
           Vì 'Viettel Post' được hiểu là giá trị của cột ShipperID (kiểu INT), máy tự 
           ép kiểu/bỏ qua dẫn đến sai lệch và cột Phone không có dữ liệu đi kèm.

   2. GIẢI PHÁP THỰC THI (VIẾT LẠI LỆNH CHUẨN):
      - Cần liệt kê rõ danh sách cột để đảm bảo dữ liệu vào đúng vị trí.
   =============================================================================
*/

-- BƯỚC 1: KHỞI TẠO CẤU TRÚC (Để chạy thử nghiệm)
CREATE DATABASE IF NOT EXISTS supermarket_logistics;
USE supermarket_logistics;

CREATE TABLE IF NOT EXISTS SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);


-- BƯỚC 2: VIẾT LẠI CÁC CÂU LỆNH INSERT HOÀN CHỈNH (Nội dung chính)

-- Sửa lỗi 1: Thêm dấu nháy đơn bị thiếu
INSERT INTO SHIPPERS (ShipperName, Phone) 
VALUES ('Giao Hàng Nhanh', '0901234567');

-- Sửa lỗi 2: Liệt kê rõ cột để tránh bị NULL số điện thoại
INSERT INTO SHIPPERS (ShipperName, Phone) 
VALUES ('Viettel Post', '0987654321');


-- BƯỚC 3: KIỂM TRA DỮ LIỆU SAU KHI VÁ LỖI
SELECT * FROM SHIPPERS;

/* KẾT LUẬN: 
   Để tránh các lỗi cú pháp và mất mát dữ liệu, luôn luôn nên liệt kê danh sách 
   cột sau tên bảng khi sử dụng lệnh INSERT INTO.
*/