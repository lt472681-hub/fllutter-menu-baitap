# 📱 Flutter Front-End Menu Bài Tập (9 Bài)

## 👤 Thông tin sinh viên
- **Họ và tên**: Trần Đình Long  
- **Mã sinh viên**: 22T1020214  
- **Môn học**: Lập trình thiết bị di động  
- **Nền tảng**: Flutter (Front-end)

---

## 📌 Giới thiệu dự án
Đây là dự án **Front-end Flutter** tổng hợp **9 bài tập nhỏ**, được xây dựng dưới dạng **menu điều hướng**, cho phép người dùng lựa chọn và truy cập từng bài tập riêng biệt.

Dự án tập trung vào:
- Xây dựng giao diện Flutter
- Quản lý điều hướng (Navigator)
- Gọi và xử lý API
- Hiển thị dữ liệu động
- Thiết kế UI/UX theo chuẩn Material Design

---

## 🗂️ Danh sách bài tập

### 🔹 Bài tập 1
**Giao diện mô tả địa điểm (sa mạc)**
- Sử dụng layout cơ bản: Column, Row, Image, Text
- Thiết kế giao diện tĩnh

---

### 🔹 Bài tập 2
**Danh sách lớp học (Classroom)**
- Hiển thị danh sách bằng `ListView.builder`
- Card UI với màu sắc khác nhau
- Dữ liệu giả lập (local data)

---

### 🔹 Bài tập 3
**Giao diện ảnh du lịch**
- Hiển thị ảnh dạng lưới / danh sách
- Sử dụng `Image.network` / `Image.asset`

---

### 🔹 Bài tập 4
**Danh sách địa điểm du lịch**
- Card UI
- Bố cục linh hoạt
- Tối ưu hiển thị thông tin

---

### 🔹 Bài tập 5
**3 bài tập nhỏ**
1. Bộ đếm số  
2. Đồng hồ đếm thời gian  
3. Đếm ngược có nút **Đặt lại (Reset về 0)**  

➡️ Tập trung xử lý **StatefulWidget** và `setState()`

---

### 🔹 Bài tập 6
**Form Đăng nhập / Đăng ký**
- Giao diện chọn đăng nhập hoặc đăng ký
- Form nhập:
  - Tài khoản
  - Mật khẩu (ẩn/hiện mật khẩu)
- UI thân thiện người dùng

---

### 🔹 Bài tập 7
**Danh sách sản phẩm (Web sản phẩm)**
- Gọi API lấy danh sách sản phẩm
- Hiển thị:
  - Ảnh
  - Tên sản phẩm
  - Giá
- Nhấn vào sản phẩm → mở **link ngoài** (Shopee, website)

---

### 🔹 Bài tập 8
**Web tin tức / bài báo**
- Gọi API tin tức
- Hiển thị:
  - Thumbnail
  - Tiêu đề
  - Mô tả ngắn
- Nhấn bài viết:
  - Xem chi tiết
  - Mở link bài báo gốc trong trình duyệt

---

### 🔹 Bài tập 9
**Login & Profile (Authentication)**
- Gọi API đăng nhập (`POST`)
- Nhận và lưu **Access Token**
- Gọi API lấy thông tin người dùng (`GET`)
- Hiển thị:
  - Avatar
  - Username
  - Email
  - Thông tin cá nhân
- Có chức năng **Đăng xuất**

---

## 🛠️ Công nghệ sử dụng

- **Flutter SDK**
- **Dart**
- **Material Design**
- **HTTP package** (`package:http`)
- **RESTful API**
- **Navigator & Routing**
- **Stateful / Stateless Widget**
- **FutureBuilder**
- **JSON Parsing**
- **Git & GitHub**

---

## 📁 Cấu trúc thư mục chính
lib/
├── pages/
│ ├── baitap1.dart
│ ├── baitap2.dart
│ ├── baitap3.dart
│ ├── baitap4.dart
│ ├── baitap5.dart
│ ├── baitap6.dart
│ ├── baitap7.dart
│ ├── baitap8.dart
│ └── baitap9.dart
├── menu.dart
└── main.dart

## ▶️ Hướng dẫn chạy dự án

1. Clone project:
git clone https://github.com/your-username/flutter-menu-baitap.git

Cài thư viện:
flutter pub get

Chạy ứng dụng:
flutter run