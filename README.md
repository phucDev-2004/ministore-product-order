# Mini Store Product Order Management

Dự án mẫu **Hệ Thống Quản Lý Bán Hàng Mini** - Ứng dụng quản lý sản phẩm và đơn hàng

## Truy Cập Nhanh (Access Links)
Sau khi khởi chạy dự án, bạn có thể truy cập ngay vào các đường dẫn sau để trải nghiệm:
- **Trang Cửa Hàng (Dành cho Khách Hàng)**: [http://localhost:8080/](http://localhost:8080/)
- **Trang Quản Trị - Quản lý Sản Phẩm**: [http://localhost:8080/admin/products](http://localhost:8080/admin/products)
- **Trang Quản Trị - Quản lý Đơn Hàng**: [http://localhost:8080/admin/orders](http://localhost:8080/admin/orders)

---

## Tính năng nổi bật

### Giao diện Quản Trị (Admin Dashboard)
- **Quản lý sản phẩm**: 
  - Xem danh sách sản phẩm dạng bảng chuyên nghiệp.
  - Phân trang chuẩn xác (Offset-based pagination).
  - Tìm kiếm và lọc sản phẩm.
  - Thêm mới, chỉnh sửa thông tin sản phẩm (sử dụng Bootstrap Modal ngay trên trang).
  - Vô hiệu hóa sản phẩm (Soft-delete: không xóa cứng khỏi DB để giữ vẹn toàn dữ liệu lịch sử đơn hàng).
- **Quản lý đơn hàng**: 
  - Xem danh sách đơn hàng được đặt từ người dùng.
  - Xem chi tiết đơn hàng (các sản phẩm đã mua, tổng tiền).
  - Cập nhật trạng thái đơn hàng (PENDING, CONFIRMED, COMPLETED, CANCELLED).


## Công Nghệ Sử Dụng (Tech Stack)

- **Ngôn ngữ**: Java 17
- **Framework backend**: Spring Boot 3, Spring Web MVC
- **Database Access**: Spring Data JPA / Hibernate
- **Database**: PostgreSQL Database
- **View Engine**: JSP, JSTL (JavaServer Pages)
- **CSS Framework**: Bootstrap 5 + Icon Bootstrap
- **Công cụ build**: Maven

## Hướng Dẫn Chạy Dự Án

### Yêu cầu hệ thống
- Java 17 (JDK)
- Maven 3.6+

### Cài đặt và khởi chạy

1. Clone dự án:
```bash
git clone https://github.com/phucDev-2004/ministore-product-order.git
cd ministore-product-order
```

2. Build và chạy bằng Maven:
```bash
mvn spring-boot:run
```

3. Truy cập các đường dẫn sau trên trình duyệt:

- **Trang chủ Cửa hàng (User)**: [http://localhost:8080/](http://localhost:8080/)
- **Trang Quản lý Sản Phẩm (Admin)**: [http://localhost:8080/admin/products](http://localhost:8080/admin/products)
- **Trang Quản lý Đơn Hàng (Admin)**: [http://localhost:8080/admin/orders](http://localhost:8080/admin/orders)

### Kết Nối Database (PostgreSQL)
- **Host / Port**: `localhost` / `5432`
- **Database Name**: `ministore_db`
- **Username**: `postgres`
- **Password**: `postgres`
*(Tạo sẵn database `ministore_db` trong PostgreSQL trước khi chạy app)*
