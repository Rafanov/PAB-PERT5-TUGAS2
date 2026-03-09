![Flutter](https://img.shields.io/badge/Flutter-Framework-blue)
![License](https://img.shields.io/badge/License-MIT-green)

# PAB Pertemuan 5 - Registration App

Aplikasi registrasi event sederhana menggunakan Flutter dan Provider.

## Deskripsi

Project ini merupakan implementasi materi **Pertemuan 5 - Form Validasi dan Debugging** pada mata kuliah **Pemrograman Aplikasi Bergerak**.

Aplikasi memungkinkan pengguna untuk melakukan pendaftaran event melalui form yang memiliki beberapa jenis input seperti text field, radio button, dropdown, date picker, dan checkbox.

Data pendaftar disimpan menggunakan **Provider** sebagai state management sehingga dapat diakses oleh beberapa halaman.

Setelah melakukan pendaftaran, pengguna dapat melihat daftar peserta serta melihat detail informasi dari setiap peserta.

---

# Fitur Aplikasi

### 1. Form Registrasi

Form pendaftaran berisi beberapa field input:

- Nama lengkap
- Email
- Password
- Jenis kelamin
- Program studi
- Tanggal lahir
- Persetujuan syarat dan ketentuan

### 2. Validasi Form

Form memiliki validasi input seperti:

- Nama minimal 3 karakter
- Email harus memiliki format valid
- Password minimal 8 karakter
- Program studi wajib dipilih
- Tanggal lahir wajib diisi
- Checkbox persetujuan harus dicentang

### 3. Provider State Management

Provider digunakan untuk:

- Menyimpan daftar pendaftar
- Menambah pendaftar baru
- Menghapus pendaftar
- Mengambil data berdasarkan ID
- Mengecek email yang sudah terdaftar

### 4. Halaman Daftar Peserta

Halaman ini menampilkan seluruh pendaftar menggunakan ListView.

Fitur yang tersedia:

- Menampilkan nama peserta
- Menampilkan program studi dan email
- Menghapus peserta
- Navigasi ke halaman detail

### 5. Halaman Detail Peserta

Menampilkan informasi lengkap peserta:

- Nama
- Email
- Gender
- Program studi
- Tanggal lahir
- Umur peserta
- Waktu registrasi

---

# Struktur Direktori

```
registration_app
│
├── lib
│   │
│   ├── models
│   │   └── registrant_model.dart
│   │
│   ├── providers
│   │   └── registration_provider.dart
│   │
│   ├── pages
│   │   ├── registration_page.dart
│   │   ├── registrant_list_page.dart
│   │   └── registrant_detail_page.dart
│   │
│   └── main.dart
│
├── pubspec.yaml
└── README.md
```

---

# Teknologi yang Digunakan

- Flutter
- Dart
- Provider
- Material Design

---

# Cara Menjalankan Project

1. Install Flutter

2. Clone repository

```
git clone https://github.com/USERNAME/registration_app.git
```

3. Masuk ke folder project

```
cd registration_app
```

4. Install dependency

```
flutter pub get
```

5. Jalankan aplikasi

```
flutter run
```

---

# Tujuan Project

Project ini dibuat untuk mempelajari:

- Implementasi form pada Flutter
- Validasi input menggunakan TextFormField
- Penggunaan berbagai jenis input widget
- State management menggunakan Provider
- Navigasi antar halaman pada Flutter

---

# Dokumentasi
<img width="619" height="875" alt="image" src="https://github.com/user-attachments/assets/e6698e29-255b-4d43-b98d-a4892f6fb952" />

<img width="618" height="864" alt="image" src="https://github.com/user-attachments/assets/4ff5e8d5-4b46-4aba-b58d-93b665ccabba" />

<img width="617" height="878" alt="image" src="https://github.com/user-attachments/assets/aa4d1863-cba8-455e-9644-86267b4248d4" />

<img width="619" height="878" alt="image" src="https://github.com/user-attachments/assets/5a4c2d7a-f91c-4089-a89f-7e44fc6b85b5" />

<img width="628" height="878" alt="image" src="https://github.com/user-attachments/assets/20cdb6df-c22a-40b1-aff5-15d265a7b2b6" />


---

# Author

Raihan Fariz N 
2409116083
Program Studi Sistem Informasi  
Universitas Mulawarman
