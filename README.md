# Sistem Pakar Diagnosa Penyakit (`prPakar`)

Aplikasi desktop **Sistem Pakar Diagnosa Penyakit** berbasis **Delphi 10.3 (Rio)**, **ZeosLib 8.0**, dan **MySQL 8.4** berdasarkan *Modul Praktikum Pemrograman Dasar* (BAB I–XI).

## Versi & Branch
| Versi | Branch | Deskripsi |
| :--- | :--- | :--- |
| **`v1.0.0`** | `main` | Fitur inti sesuai modul (BAB I–XI) |
| **`v1.1.0`** | `feat/complete-menus` | Menu lengkap (`Pengguna`, `Registrasi`, `Pasien`, `Laporan Pasien`), search gejala, auto-fit semua tabel, **80 penyakit / 70 gejala / 260 aturan** |

## Fitur (`v1.1.0`)
- **Login & Otoritas Menu** (`uLogin` + `Session`): Pengaturan akses menu admin vs mode pasien dengan hash **SHA-256** (`System.Hash`).
  - Akun default: **`admin`** / **`admin123`**
  - Shortcut: **F1** (Login), **F2** (Logout)
- **Kelola Pengguna** (`uPengguna`): CRUD akun administrator.
- **Data Penyakit** (`uPenyakit`): CRUD data penyakit (80 penyakit umum di pemukiman).
- **Data Gejala** (`uGejala`): CRUD data gejala (70 gejala nyata).
- **Basis Aturan** (`uAturan`): Pengaturan relasi penyakit–gejala (260 aturan) memakai `CheckListBox`.
- **Data Pasien & Registrasi** (`uPasien`): CRUD data pasien sekaligus mode **Registrasi** sebelum diagnosa agar nama pasien asli tercatat.
- **Diagnosa Penyakit** (`uKonsult`): Pelacakan / eliminasi kemungkinan penyakit bertahap, kotak **Cari gejala...** *real-time*, tombol **Simpan & Detail**, dan pencatatan riwayat ke `hasil_konsultasi`.
- **Laporan** (`uLaporan`): 4 jenis laporan (**Riwayat Hasil Diagnosa**, **Seluruh Data Penyakit**, **Seluruh Data Gejala**, **Seluruh Data Pasien**) + **Cetak / Preview HTML** (Print / Save as PDF).
- **Tabel Otomatis Rapi** (`AutoFitListView`): Semua tabel `TListView` menyesuaikan lebar kolom dengan isi tanpa *horizontal scrollbar*.
- **Installer Script** (`installer/prPakar.iss`): Script Inno Setup 6 untuk membuat `Setup_prPakar_v1.1.0.exe`.

## Kebutuhan
- **MySQL 8.4** atau **MariaDB** (berjalan di `localhost:3306`)
- *(Opsional untuk develop/compile)* **Delphi 10.3 (Rio)**, **ZeosLib 8.0**, **MariaDB Connector/C (32-bit)**, dan **Inno Setup 6**

## Cara Setup

### 1. Import Database
File dump database tersedia di [`database/pakar_db.sql`](database/pakar_db.sql) — berisi **80 penyakit**, **70 gejala**, **260 aturan**, akun default **`admin` / `admin123`**, dan tabel `pasien`/`hasil_konsultasi` yang kosong bersih.

**Via HeidiSQL:**
1. Buka HeidiSQL dan koneksikan ke MySQL server.
2. Pilih menu **File → Load SQL file...** → pilih `database/pakar_db.sql`.
3. Tekan **F9** untuk menjalankan script.

**Via Command Line:**
```powershell
mysql -u root < database/pakar_db.sql
```

### 2. Menjalankan Aplikasi
- **Cara cepat (User):** Download & install `Setup_prPakar_v1.1.0.exe` dari halaman **Releases** GitHub (DLL & `database/pakar_db.sql` sudah ikut terpasang).
- **Dari source (Developer):**
  1. Salin `libmariadb.dll` dan seluruh `*.dll` di folder `plugin\` dari **MariaDB Connector/C (x86 32-bit)** ke folder `lib/`. *(Path DLL dideteksi otomatis di `uDM.pas`.)*
  2. Buka `prPakar.dproj` di Delphi 10.3 → tekan **F9**.

## Struktur Folder
```text
prpakar/
├── database/
│   └── pakar_db.sql           # Dump database default (80 penyakit, 70 gejala, 260 aturan)
├── installer/
│   └── prPakar.iss            # Script Inno Setup 6 (BAB XI)
├── lib/                       # Runtime DLL MariaDB Connector/C (diabaikan Git)
├── src/
│   ├── data/
│   │   └── uDM.pas / .dfm     # DataModule ZeosLib & deteksi DLL portabel
│   ├── forms/
│   │   ├── UMain.pas / .dfm     # Form utama, menu navigasi & Session
│   │   ├── uLogin.pas / .dfm    # Form login administrator (BAB X)
│   │   ├── uPengguna.pas / .dfm # Form CRUD pengguna/admin
│   │   ├── uPenyakit.pas / .dfm # Form CRUD penyakit
│   │   ├── uGejala.pas / .dfm   # Form CRUD gejala
│   │   ├── uAturan.pas / .dfm   # Form basis aturan
│   │   ├── uPasien.pas / .dfm   # Form data pasien & registrasi
│   │   ├── uKonsult.pas / .dfm  # Form diagnosa + search gejala
│   │   └── uLaporan.pas / .dfm  # Form laporan & preview HTML (BAB IX)
│   └── utils/
│       └── uLibrary.pas       # Helper SQL, SHA-256, EscapeHTML & AutoFitListView
├── prPakar.dpr / .dproj       # File project Delphi
├── prPakar.res
└── README.md
```
