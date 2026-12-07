# FirstApp - Flutter Education Project 🚀

โปรเจคนี้เป็นส่วนหนึ่งของการเรียนรู้ในหลักสูตร **วิทยาศาสตรบัณฑิต สาขาวิทยาการคอมพิวเตอร์ (Computer Science)** โดยมีวัตถุประสงค์หลักเพื่อศึกษาการพัฒนา Mobile Application ด้วย Flutter Framework และภาษา Dart

## 🎯 วัตถุประสงค์ (Educational Goals)
* **การจัดการโครงสร้างโปรเจค:** แยกโค้ดตามหน้าที่ภายใน `lib/src` (pages · models · services)
* **ระบบนำทาง (Navigation):** ใช้ Named Routes ที่รวมไว้ใน `AppRoute` จุดเดียว
* **UI Design:** Material Design, Custom Fonts และการจัดการ Assets
* **ข้อมูลแบบ Async:** โหลดข้อมูล JSON ด้วย `Future` + `FutureBuilder` พร้อมสถานะกำลังโหลด / ผิดพลาด / ว่าง
* **Testing:** Widget test และ Unit test ด้วย `flutter_test`

## ✨ คุณสมบัติของแอป (Features)
* **Home Page:** หน้าหลัก มี Side Drawer และ Bottom Navigation Bar สำหรับเปลี่ยนหน้า
* **My Info:** หน้าโปรไฟล์ของผู้พัฒนา ปรับแต่ง Typography ด้วย Pacifico และ SourceSans3
* **Upcoming Movies:** รายการภาพยนตร์ที่กำลังจะเข้าฉาย อ่านจากไฟล์ JSON (`assets/data/movies.json`) เรียงตามวันเข้าฉาย แสดงเป็นการ์ด (ชื่อ · ประเภท · วันเข้าฉาย · คะแนน · เรื่องย่อ) และมีปุ่มลองใหม่เมื่อโหลดไม่สำเร็จ
* **การนำทาง:** เปิดหน้าใหม่แทนหน้าเดิม หน้าจึงไม่ซ้อนกัน กดย้อนกลับครั้งเดียวก็กลับถึงหน้าหลัก

> ข้อมูลภาพยนตร์เป็น **ข้อมูลตัวอย่าง** ถ้าจะต่อ API จริง (เช่น TMDB) ให้แก้เฉพาะ `MovieService.loadUpcoming()` หน้าจอไม่ต้องเปลี่ยน

## 🛠️ เทคโนโลยีที่ใช้ (Tech Stack)
* **Framework:** Flutter
* **Language:** Dart (SDK `^3.8.1`)
* **Dependencies:** `cupertino_icons`
* **Dev:** `flutter_lints` (ตรวจคุณภาพโค้ด), `flutter_test`
* **Custom Fonts:** Pacifico, SourceSans3

## 📁 โครงสร้างไฟล์ที่สำคัญ
```text
lib/
├── main.dart                        # จุดเริ่มต้นของโปรแกรม (Entry Point)
└── src/
    ├── app.dart                     # MaterialApp และ Theme
    ├── models/
    │   └── movie.dart               # โมเดล Movie + fromJson
    ├── services/
    │   └── movie_service.dart       # โหลดและเรียงรายการภาพยนตร์
    └── pages/
        ├── configs/
        │   └── app_route.dart       # Named Routes + ฟังก์ชันเปิดหน้า/กลับหน้าหลัก
        ├── home/
        │   └── home_page.dart       # หน้าหลัก, Drawer, Bottom Navigation
        ├── info/
        │   └── info_page.dart       # หน้าโปรไฟล์
        └── movie/
            └── upcoming_movie_page.dart  # หน้ารายการภาพยนตร์
assets/
├── data/movies.json                 # ข้อมูลภาพยนตร์ตัวอย่าง
└── images/
test/
└── widget_test.dart                 # ทดสอบหน้าจอ การนำทาง และการโหลดข้อมูล
```

## 🚀 เริ่มต้นใช้งาน (Getting Started)
```bash
flutter pub get     # ติดตั้ง Dependencies
flutter analyze     # ตรวจคุณภาพโค้ด
flutter test        # รันชุดทดสอบ
flutter run         # รันแอป
```

หมายเหตุ: โปรเจคนี้จัดทำขึ้นเพื่อวัตถุประสงค์ทางการศึกษาเท่านั้น

ผู้พัฒนา: Thanesuan Phetnused · สาขาวิชาวิทยาการคอมพิวเตอร์ (Computer Science) · มหาวิทยาลัยราชภัฏสงขลา (SKRU)
