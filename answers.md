# Lab L1 · answers

ชื่อ-สกุล: กฤษณะ ภิรมย์  
รหัสนักศึกษา: 67109116  
ลิงก์ repo: https://github.com/Kritsana29/lab01_profile

## Q1 · เครื่องมือ

`flutter doctor -v` ตรวจพบปัญหาใน Android toolchain เพราะ Android SDK อยู่ใน path ที่มีช่องว่าง (`C:\Users\windows 10\AppData\Local\Android\sdk`) จึงอาจทำให้เครื่องมือ NDK มีปัญหา ฉันใช้ `flutter doctor -v` และผลตรวจจาก Flutter เพื่อวิเคราะห์ปัญหา และทดสอบแอปผ่าน Windows/Chrome แทน Android emulator ในครั้งนี้

## Q2 · Reload

เมื่อกด Like จนเป็น 3 แล้วกด `r` (hot reload) ค่า Likes ยังเป็น 3 เพราะ hot reload สร้าง widget tree ใหม่แต่คง `State` เดิมไว้ ส่วน `R` (hot restart) เริ่มแอปและ `State` ใหม่ ทำให้ `_likes` กลับค่าเริ่มต้นเป็น 0

## Q3 · โค้ดและ Git

`_likes++` ต้องอยู่ใน `setState` เพื่อแจ้ง Flutter ว่าค่า state เปลี่ยนแล้ว และให้ framework เรียก `build()` ใหม่เพื่อแสดงค่า Likes ล่าสุดบนหน้าจอ

ตัวอย่าง commit: `Add like counter with setState`  
การเปลี่ยนแปลง: เปลี่ยน `HomePage` เป็น `StatefulWidget`, เพิ่ม `_likes`, เพิ่ม `_like()` ที่ใช้ `setState`, และเพิ่มปุ่ม Like กับข้อความแสดงจำนวน Likes

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | เปิดแอป | title มีรหัส ไอคอน ชื่อ “Likes: 0” | ผ่าน: `Lab L1 · 67109116`, `Icons.person`, `กฤษณะ ภิรมย์ - 67109116`, `Likes: 0` |
| Normal | กด Like หนึ่งครั้ง | “Likes: 1” | ผ่าน |
| Boundary | กด Like เร็ว ๆ 20 ครั้ง | “Likes: 20” ไม่มี error | ผ่าน |
| Boundary | หมุนจอเป็นแนวนอน | ยังอยู่กลางจอ ไม่ overflow | ผ่านจาก widget test |
| Reload | กด 3 ครั้ง แล้ว r แล้ว R | หลัง r ได้ 3 · หลัง R ได้ 0 | ผ่านจาก widget test: r คง 3 และ R reset เป็น 0 |
| Failure | ปิด emulator แล้ว `flutter run` | “No supported devices connected.” | ยังไม่ได้จำลอง เพราะเครื่องนี้ยังมี Windows, Chrome และ Edge เชื่อมต่ออยู่ |

## การใช้ AI

ใช้ OpenAI Codex เพื่อช่วยอ่านโจทย์จากเอกสาร, สร้างและปรับโค้ด Flutter ตามข้อกำหนด, และตรวจด้วย `flutter analyze`/`flutter test` จากนั้นตรวจสอบและทำความเข้าใจโค้ดก่อนใช้งาน

---

## English summary

Name: กฤษณะ ภิรมย์  
Student ID: 67109116  
Repo link: https://github.com/Kritsana29/lab01_profile

`flutter doctor -v` reported that the Android SDK path contains spaces, which may cause NDK tool problems. The app was verified on Windows/Chrome because no Android emulator was connected. Hot reload (`r`) keeps the existing `State`, so Likes stays at 3; hot restart (`R`) creates a new `State`, so Likes returns to 0. `_likes++` is inside `setState` so Flutter rebuilds the UI after the value changes.

AI use: OpenAI Codex was used to read the lab instructions, implement the Flutter UI and stateful Like button, and run the analyzer and widget tests. The code and test results were reviewed before submission.
