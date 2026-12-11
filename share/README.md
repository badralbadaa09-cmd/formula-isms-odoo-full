# Formula University ISMS: Odoo системийг хуваалцах багц (2026-12-11)

Энэ багцаар та Odoo 18.0 системийг яг ижил өгөгдөл, тохиргоотойгоор өөрийн компьютер дээр ажиллуулна.

## Шаардлага
- Linux эсвэл macOS, Docker болон docker compose, git, openssl

## Алхам
```bash
git clone https://github.com/badralbadaa09-cmd/formula-isms-odoo-full.git
cd formula-isms-odoo-full
./share/restore.sh
```
Дараа нь браузераар нээнэ: http://127.0.0.1:8069/web/login?db=orgil_isms

`setup.sh` нь өгөгдлийг анхдагчаар `/data/sembee/odoo-isms` дотор хадгална. Өөр газар хадгалах бол restore хийхээс өмнө `odoo/.env` доторх `ISMS_DATA_ROOT`-ийг өөрчилнө.

## Нэвтрэх
Бүх хэрэглэгч ижил нэг нууц үгтэй. Нууц үгийг repo-ийн эзэмшигчээс тусад нь асууна (энд нийтлээгүй).
Нэвтэрсний дараа нууц үгээ солиорой.

- `admin`
- `dorjsembe`
- `batdemberel`
- `badral`
- `erkhembayar`
- `telmuun`
- `rector`
- `registrar_approver`
- `lecturer_cs`
- `lab_head`
- `hr_officer`
- `student_demo`
- `student@formula-campus.example`
- `teacher@formula-campus.example`

## Анхны системээс ялгаатай зүйл
- Бүх хэрэглэгчийн нууц үг шинэ нийтлэг нууц үгээр солигдсон.
- `database.secret`, `database.uuid` шинэчлэгдсэн. API түлхүүр болон 2FA (TOTP) тохиргоо устгагдсан.
- `web.base.url` нь `http://127.0.0.1:8069` болсон. LAN-аар хандах бол `odoo/scripts/start-lan.sh`-ийг ажиллуулна.
- Бусад бүх өгөгдөл, суусан модулиуд (`installed_modules.txt`) болон хавсралтууд анхны системтэй ижил.
