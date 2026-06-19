# Laravel 13 + MySQL + phpMyAdmin Docker Starter Template

เทมเพลตเริ่มต้นสำหรับการพัฒนา Laravel 13 ร่วมกับฐานข้อมูล MySQL และเครื่องมือจัดการ phpMyAdmin ผ่าน Docker Compose โดยแยกส่วนของโค้ดโปรเจกต์ออกจากโครงสร้างหลักเพื่อความสะดวกในการจัดการบน GitHub

---

## 📂 สิ่งที่มีอยู่ใน Repository นี้ (สำหรับ Push ขึ้น GitHub)
1. [docker-compose.yml](file:///c:/Users/Admin/Desktop/dacker/docker-compose.yml) — ไฟล์ตั้งค่าความสัมพันธ์ของแต่ละ Container
2. [Dockerfile](file:///c:/Users/Admin/Desktop/dacker/Dockerfile) — สูตรการประกอบร่าง Image สำหรับรัน Laravel (PHP 8.4-Apache)
3. [.gitignore](file:///c:/Users/Admin/Desktop/dacker/.gitignore) — ป้องกันไม่ให้โฟลเดอร์รหัสผ่านและโค้ดของ Laravel ถูกอัปโหลดขึ้น GitHub (ให้ติดตั้งใหม่ทีหลังตามขั้นตอนด้านล่าง)

---

## 🚀 ขั้นตอนการติดตั้งและรันใช้งานหลังจาก Clone Repository

หากคุณหรือเพื่อนร่วมทีม Clone โปรเจกต์นี้มาจาก GitHub ให้ทำตามขั้นตอนดังนี้เพื่อเริ่มพัฒนาแอปพลิเคชัน:

### ขั้นตอนที่ 1: ติดตั้ง Laravel 13 ใหม่ลงในโฟลเดอร์ src
เปิด Terminal (PowerShell หรือ CMD) แล้วรันคำสั่งด้านล่างนี้ในโฟลเดอร์หลักของโปรเจกต์ เพื่อติดตั้ง Laravel 13 โดยรันผ่าน Docker (ไม่จำเป็นต้องมี PHP/Composer ในเครื่องจริง):

* **สำหรับ Windows (PowerShell):**
  ```powershell
  docker run --rm -v "${PWD}:/app" -w /app composer create-project laravel/laravel src
  ```
* **สำหรับ macOS / Linux / Windows (Git Bash):**
  ```bash
  docker run --rm -v "$(pwd):/app" -w /app composer create-project laravel/laravel src
  ```

---

### ขั้นตอนที่ 2: ตั้งค่าไฟล์ .env ของ Laravel
เมื่อติดตั้งสำเร็จแล้ว จะได้โฟลเดอร์ `src/` เกิดขึ้นในโปรเจกต์ ให้เข้าไปเปิดไฟล์ `src/.env` แล้วทำการเปลี่ยนค่าการเชื่อมต่อฐานข้อมูลดังนี้:

```env
DB_CONNECTION=mysql
DB_HOST=db
DB_PORT=3306
DB_DATABASE=my_database
DB_USERNAME=my_user
DB_PASSWORD=my_password
```

---

### ขั้นตอนที่ 3: สั่งรันระบบ Docker Compose
เริ่มต้นสร้าง Container และรันเซิร์ฟเวอร์จำลองทั้งหมดขึ้นมา:
```bash
docker-compose up -d --build
```

---

### ขั้นตอนที่ 4: ตั้งค่าสิทธิ์โฟลเดอร์และรันการจำลองฐานข้อมูล
เนื่องจากระบบความปลอดภัยของ Linux ใน Docker ให้เรากำหนดสิทธิ์การเขียนไฟล์ให้กับโฟลเดอร์งาน และสั่งสร้างตารางเริ่มต้นสำหรับ Laravel ด้วยคำสั่งต่อไปนี้:

1. **เปิดสิทธิ์ในการจัดเก็บไฟล์ (Cache/Logs/Views) สำหรับ Laravel:**
   ```bash
   docker-compose exec app chmod -R 777 storage bootstrap/cache
   ```
2. **รันคำสั่งสร้างตารางฐานข้อมูลใน MySQL:**
   ```bash
   docker-compose exec app php artisan migrate
   ```

---

## 🎨 วิธีการติดตั้งและใช้งาน Bootstrap 5 (ในภายหลัง)

เมื่อสร้างโปรเจกต์ Laravel เสร็จสิ้น หากคุณต้องการใช้ **Bootstrap 5** ให้ทำตามขั้นตอนดังนี้:

### 1. คำสั่งดาวน์โหลด Bootstrap 5 เข้ามาในระบบ
รันคำสั่งเพื่อติดตั้ง `bootstrap` และ `@popperjs/core` เข้าสู่โฟลเดอร์ Laravel (ผ่านคอนเทนเนอร์ Node):

* **สำหรับ Windows (PowerShell):**
  ```powershell
  docker run --rm -v "${PWD}/src:/app" -w /app node:20 npm install bootstrap @popperjs/core
  ```
* **สำหรับ macOS / Linux / Git Bash:**
  ```bash
  docker run --rm -v "$(pwd)/src:/app" -w /app node:20 npm install bootstrap @popperjs/core
  ```

### 2. ตั้งค่าการนำเข้าในไฟล์ CSS และ JS
* เปิดไฟล์ [src/resources/css/app.css](file:///c:/Users/Admin/Desktop/dacker/src/resources/css/app.css) แล้วเพิ่มบรรทัดนี้ลงไป:
  ```css
  @import 'bootstrap/dist/css/bootstrap.min.css';
  ```
* เปิดไฟล์ [src/resources/js/app.js](file:///c:/Users/Admin/Desktop/dacker/src/resources/js/app.js) แล้วเพิ่มบรรทัดนี้ลงไป:
  ```javascript
  import 'bootstrap';
  ```

### 3. สั่งคอมไพล์โค้ดด้วย Vite เพื่อใช้งาน
รันคำสั่งสั่งงานให้ Vite จัดเตรียมไฟล์ให้พร้อมรันหน้าเว็บ:

* **สำหรับ Windows (PowerShell):**
  ```powershell
  docker run --rm -v "${PWD}/src:/app" -w /app node:20 npm run build
  ```
* **สำหรับ macOS / Linux / Git Bash:**
  ```bash
  docker run --rm -v "$(pwd)/src:/app" -w /app node:20 npm run build
  ```

---

## 🌐 ลิงก์ช่องทางการเข้าใช้งาน
* 💻 **Laravel 13 Application:** [http://localhost:8000](http://localhost:8000)
* 🗃️ **phpMyAdmin:** [http://localhost:8080](http://localhost:8080) (Username: `root` / Password: `rootpassword`)

---

## 🛑 คำสั่งสำหรับปิดการรันระบบ
* หยุดคอนเทนเนอร์ (ข้อมูลไม่หาย): `docker-compose down`
* ลบข้อมูลในฐานข้อมูลทั้งหมด (ล้าง Volume): `docker-compose down -v`
