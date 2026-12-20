🌐 English | [Tiếng Việt](README.vi.md)
# 🎓 TutorWeb: "Gia Sư Bá Đạo"

A platform connecting **parents** and **tutors**: find tutors, book lessons, pay online, chat, and administer the system.

![Java](https://img.shields.io/badge/Java-21-orange)
![Servlet](https://img.shields.io/badge/Jakarta_Servlet-6.1-blue)
![Tomcat](https://img.shields.io/badge/Tomcat-11-yellow)
![MySQL](https://img.shields.io/badge/MySQL%20%7C%20TiDB-compatible-4479A1)
![Docker](https://img.shields.io/badge/Deploy-Docker%20%2B%20Render-2496ED)

## 🔗 Demo

**https://tutor-web-b5bd.onrender.com**

Admin account: admin@gmail.com / 123456
> The app runs on a free plan and sleeps when idle. The first load may take about a minute.

## ✨ Features

| Role | Features |
|---|---|
| **Parent** | Search and view tutor profiles, save favorite tutors, booking cart, MoMo payment (sandbox), reviews, complaints |
| **Tutor** | Register and submit a profile, dashboard, schedule and lesson management, wallet and withdrawals |
| **Admin** | Approve tutors, manage students and bookings, handle complaints and withdrawals, reports |
| **Common** | Google/Facebook login, password recovery, realtime chat (WebSocket), AI-powered tutor advisor |

## 🛠 Tech Stack

- **Backend:** Jakarta Servlet, WebSocket, JDBI 3
- **Frontend:** JSP, JSTL, JavaScript
- **Database:** MariaDB/MySQL (local), TiDB Cloud (deployed)
- **External services:** Cloudinary, MoMo, Google & Facebook OAuth, Gemini/OpenAI
- **Build and deploy:** Maven, Docker, Render

## 📁 Project Structure

```
src/main/java/vn/edu/nlu/fit/tutorweb/
├── controller/   # Servlets handling requests
├── service/      # Business logic
├── dao/          # Data access
├── websocket/    # Realtime chat
└── db/           # Database connection
src/main/webapp/  # JSP, CSS, JS
```

## 🚀 Run Locally

**Requirements:** JDK 21, Maven, Tomcat 11, MariaDB or MySQL.

1. Clone the repo:
   ```bash
   git clone https://github.com/lqt247/tutor_web.git
   ```
2. Create a database named `tutor_web` and import the project's SQL file (not included in the repo).
3. In `src/main/resources/`, copy the two example files and fill in your own values:
   - `db.properties.example` → `db.properties`
   - `config.properties.example` → `config.properties`
4. Build:
   ```bash
   mvn clean package
   ```
5. Deploy `target/tutor-web.war` to Tomcat 11.

## ☁️ Deployment

The repo includes a `Dockerfile`. On Render:

1. Create a **Web Service** and choose **Docker** as the language.
2. Add the environment variable `PORT=8080`.
3. Add `db.properties` and `config.properties` as **Secret Files**.

> ⚠️ Never commit passwords, API keys, or database dumps to the repo.
