# Task1:

1. สร้าง `public/index.html` สำหรับหน้า page ของเว็บไซต์
2. สร้าง `package.json` เพื่อให้ `npm install` ติดตั้ง dependency และ `npm start` run คำสั่งเปิด `http-server` ของ Node.js เพื่อ serve ไฟล์ใน `public/`
3. เขียน `Dockerfile` โดยเลือกใช้ `node:24-slim` เป็น Base Image เพราะตัด package ที่ไม่จำเป็นออกทำให้ขนาดเล็กกว่า `node:24` แต่ยังใช้ Debian (`glibc`) จึงมีปัญหา compatibility น้อยกว่า `alpine`
4. Build Image ด้วยคำสั่ง:
   ```bash
   docker build -t myapp:v1 .
   ```
   - `-t myapp:v1`: กำหนดชื่อและ tag ของ Image
   - `.`: ใช้ directory ปัจจุบันเป็น build context
5. Run Container ด้วยคำสั่ง:
   ```bash
   docker run -d -p 3000:3000 --name myapp myapp:v1
   ```
   - `-d`: run Container แบบ detached mode
   - `-p 3000:3000`: map port 3000 ของ host เข้ากับ port 3000 ของ Container
   - `--name myapp`: กำหนดชื่อ Container เป็น `myapp`
