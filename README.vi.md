🌐 [English](README.md) | Tiếng Việt
# 🎓 TutorWeb — Gia Sư Bá Đạo

Nền tảng kết nối **phụ huynh** và **gia sư**: tìm gia sư, đặt lịch học, thanh toán, nhắn tin và quản trị.

![Java](https://img.shields.io/badge/Java-21-orange)
![Servlet](https://img.shields.io/badge/Jakarta_Servlet-6.1-blue)
![Tomcat](https://img.shields.io/badge/Tomcat-11-yellow)
![MySQL](https://img.shields.io/badge/MySQL%20%7C%20TiDB-compatible-4479A1)
![Docker](https://img.shields.io/badge/Deploy-Docker%20%2B%20Render-2496ED)

## 🔗 Demo

**https://tutor-web-b5bd.onrender.com**

tài khoản admin: admin@gmail.com - 123456
> Web chạy trên gói miễn phí nên sẽ ngủ khi không có người truy cập. Lần mở đầu tiên có thể mất khoảng 1 phút.

## ✨ Tính năng

| Vai trò | Chức năng |
|---|---|
| **Phụ huynh** | Tìm kiếm và xem hồ sơ gia sư, lưu gia sư yêu thích, giỏ đặt lịch, thanh toán MoMo (sandbox), đánh giá, khiếu nại |
| **Gia sư** | Đăng ký và nộp hồ sơ, bảng điều khiển, quản lý lịch và buổi học, ví và rút tiền |
| **Quản trị** | Duyệt gia sư, quản lý học viên và lượt đặt lịch, xử lý khiếu nại và rút tiền, báo cáo |
| **Chung** | Đăng nhập Google/Facebook, quên mật khẩu, chat realtime (WebSocket), tư vấn bằng AI |

## 🛠 Công nghệ

- **Backend:** Jakarta Servlet, WebSocket, JDBI 3
- **Giao diện:** JSP, JSTL, JavaScript
- **Cơ sở dữ liệu:** MariaDB/MySQL (local), TiDB Cloud (deploy)
- **Dịch vụ ngoài:** Cloudinary, MoMo, Google & Facebook OAuth, Gemini/OpenAI
- **Build và deploy:** Maven, Docker, Render

## 📁 Cấu trúc

```
src/main/java/vn/edu/nlu/fit/tutorweb/
├── controller/   # Servlet xử lý request
├── service/      # Nghiệp vụ
├── dao/          # Truy vấn dữ liệu
├── websocket/    # Chat realtime
└── db/           # Kết nối database
src/main/webapp/  # JSP, CSS, JS
```

## 🚀 Chạy trên máy

**Yêu cầu:** JDK 21, Maven, Tomcat 11, MariaDB hoặc MySQL.

1. Clone repo:
   ```bash
   git clone https://github.com/lqt247/tutor_web.git
   ```
2. Tạo database `tutor_web` và import file SQL của dự án (không đi kèm repo).
3. Trong `src/main/resources/`, sao chép hai file mẫu rồi điền thông tin của bạn:
   - `db.properties.example` → `db.properties`
   - `config.properties.example` → `config.properties`
4. Build:
   ```bash
   mvn clean package
   ```
5. Deploy file `target/tutor-web.war` lên Tomcat 11.

## ☁️ Deploy

Repo có sẵn `Dockerfile`. Trên Render:

1. Tạo **Web Service**, chọn ngôn ngữ **Docker**.
2. Thêm biến môi trường `PORT=8080`.
3. Thêm `db.properties` và `config.properties` vào **Secret Files**.

> ⚠️ Không commit mật khẩu, API key hay file dump database lên repo.
