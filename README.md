# Task2:

1. `nginx/default.conf` ให้ Reverse Proxy HTTPS ที่ port 443 ส่งไปที่ `myapp:3000`
2. `docker-compose.yml` run `myapp` คู่กับ `nginx:alpine` พร้อม mount `./certbot` เข้า `/etc/letsencrypt`
3. ผูก `127.0.0.1 got.ceboostup.com` ใน `/etc/hosts` เพื่อทดสอบ HTTPS บนเครื่องโดยไม่ใช้ Public IP
4. ใช้ `certbot/dns-cloudflare` (Let's Encrypt DNS-01) ผ่าน Cloudflare API Token (`~/.secrets/cloudflare.ini`) เพื่อขอและเปลี่ยน SSL Certificate โดยไม่ต้องเปิด port 80
5. **Task 2.1 (Script)**: `scripts/replace-ssl.sh` ขอ/เปลี่ยน cert แล้ว reload Nginx
	```sh
	./scripts/replace-ssl.sh
	```
6. **Task 2.2 (Ansible)**: `ansible/replace-ssl.yml` automate การเปลี่ยน cert แล้ว reload Nginx ผ่าน handler
	```sh
	ansible-playbook -i ansible/inventory.ini ansible/replace-ssl.yml
	```
7. เช็ก Serial Number ก่อน/หลังเปลี่ยน
	```sh
	openssl s_client -connect got.ceboostup.com:443 -servername got.ceboostup.com </dev/null 2>/dev/null | openssl x509 -noout -serial -dates
	```
8. ทดสอบ HTTPS
	```sh
	curl https://got.ceboostup.com
	```