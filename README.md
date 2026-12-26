# Sistem Pakar Diagnosa Penyakit (`prPakar`)

Aplikasi desktop **Sistem Pakar Diagnosa Penyakit** berbasis **Delphi 10.3 (Rio)**, **ZeosLib 8.0**, dan **MySQL 8.4** berdasarkan *Modul Praktikum Pemrograman Dasar* (BAB I–XI).

## Fitur yang Tersedia
- **Data Penyakit** (`uPenyakit`): CRUD data penyakit (`nm_penyakit`, `penyebab`, `diagnosa`, `pengobatan`, `pencegahan`).
- **Data Gejala** (`uGejala`): CRUD data gejala.
- **Basis Aturan** (`uAturan`): Pengaturan relasi penyakit dan gejala menggunakan `CheckListBox`.
- **Diagnosa Penyakit** (`uKonsult`): Pelacakan / eliminasi kemungkinan penyakit berdasarkan gejala yang dipilih secara bertahap dan pencatatan riwayat ke tabel `hasil_konsultasi`.
- **Laporan** (`uLaporan`): Menampilkan & mencetak (Preview HTML → Print / Save PDF) laporan Riwayat Hasil Diagnosa, Seluruh Data Penyakit, dan Seluruh Data Gejala.
- **Login & Otoritas Menu** (`uLogin` + `Session`): Pengaturan akses menu admin vs mode pasien menggunakan hash SHA-256 (`System.Hash`).
  - Akun default: **`admin`** / **`admin123`**
- **Installer Script** (`installer/prPakar.iss`): Script Inno Setup siap pakai untuk membungkus aplikasi menjadi `Setup_prPakar_v1.0.0.exe`.

## Kebutuhan
- Embarcadero **Delphi 10.3 (Rio)**
- **ZeosLib 8.0** (`ZComponentDesign260.bpl`)
- **MySQL 8.4** (berjalan di `localhost:3306`)
- **MariaDB Connector/C (32-bit / x86)** untuk `libmariadb.dll` dan plugin autentikasi (`caching_sha2_password.dll`, dll.)

## Cara Setup

### 1. Import Database
File dump database tersedia di [`database/pakar_db.sql`](database/pakar_db.sql) (mencakup struktur tabel dan data awal).

**Via HeidiSQL:**
1. Buka HeidiSQL dan koneksikan ke MySQL server.
2. Pilih menu **File → Load SQL file...** → pilih `database/pakar_db.sql`.
3. Tekan **F9** untuk menjalankan script.

**Via Command Line:**
```powershell
mysql -u root < database/pakar_db.sql
```

### 2. Salin DLL MariaDB Connector/C (32-bit)
Karena file `*.dll` diabaikan oleh `.gitignore`, salin file berikut dari instalasi **MariaDB Connector/C (x86)** (`C:\Program Files (x86)\MariaDB\MariaDB Connector C\lib\`):
- `libmariadb.dll`
- Seluruh file `*.dll` di folder `plugin\` (terutama `caching_sha2_password.dll`)

Tempelkan ke folder `lib/` dan folder output build (`Win32\Debug\`).

### 3. Buka & Jalankan di Delphi 10.3
1. Buka `prPakar.dproj` di Delphi 10.3.
2. Jika perlu, sesuaikan properti `LibraryLocation`, `User`, `Password`, dan `HostName` pada komponen `Koneksi` di `src/data/uDM.dfm`.
3. Tekan **F9** untuk menjalankan aplikasi.

## Struktur Folder
```text
prpakar/
├── database/
│   └── pakar_db.sql       # Export struktur & data database pakar_db
├── installer/
│   └── prPakar.iss        # Script Inno Setup (BAB XI)
├── lib/                   # Runtime DLL MariaDB Connector/C (diabaikan Git)
├── src/
│   ├── data/
│   │   └── uDM.pas / .dfm # DataModule koneksi ZeosLib (Koneksi, Q1-Q3)
│   ├── forms/
│   │   ├── UMain.pas / .dfm     # Form utama, menu navigasi & Session
│   │   ├── uPenyakit.pas / .dfm # Form CRUD penyakit
│   │   ├── uGejala.pas / .dfm   # Form CRUD gejala
│   │   ├── uAturan.pas / .dfm   # Form basis aturan
│   │   ├── uKonsult.pas / .dfm  # Form diagnosa penyakit
│   │   ├── uLaporan.pas / .dfm  # Form laporan & preview HTML (BAB IX)
│   │   └── uLogin.pas / .dfm    # Form login administrator (BAB X)
│   └── utils/
│       └── uLibrary.pas   # Helper SQL, UI & SHA-256 Enkripsi
├── prPakar.dpr / .dproj   # File project Delphi
├── prPakar.res
└── README.md
```
