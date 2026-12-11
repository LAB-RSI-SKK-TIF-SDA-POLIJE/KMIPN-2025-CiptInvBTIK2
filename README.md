# SAFORA — Penyelamat Laka

**SAFORA** (*Smart Assistant for Safer Road Operations*) adalah proyek **KMIPN 2025 - Cipta Inovasi BTIK** yang berfokus pada keselamatan berkendara dan keamanan sepeda motor.

🏆 **Juara 1 Inovasi Kerjasama Tim** — Tim *Mas Nasi Padang 3 Porsi*  
**Dosen Pembimbing:** Rani Purbaningtyas, S.Kom., M.T

## Tentang Proyek
SAFORA adalah ekosistem IoT + mobile app yang menggabungkan perangkat berbasis **ESP32** pada kendaraan dengan aplikasi **Flutter**. Sistem ini dirancang untuk membantu mengurangi risiko kecelakaan, meningkatkan visibilitas berkendara, dan memberikan perlindungan keamanan kendaraan secara real-time.

## Fitur Utama

### 1. Perangkat IoT (`IoT/`)
- **Auto-Leveling Headlamp** — Menjaga arah sorot lampu tetap stabil saat motor miring, menanjak, atau menurun.
- **Auto-Hazard Braking** — Mengaktifkan hazard otomatis saat terdeteksi pengereman mendadak.
- **Crash Engine Cut-Off** — Memutus sistem/engine otomatis saat terdeteksi kemiringan ekstrem (indikasi jatuh/kecelakaan).
- **Anti-Theft Shock Alarm** — Memicu alarm saat terdeteksi guncangan pada mode siaga (sistem OFF + alarm aktif).
- **Smart Remote Control** — Kontrol cepat untuk ON/OFF sistem, engine start jarak jauh, find vehicle, dan mode alarm.
- **BLE Configuration** — Perangkat dapat menerima konfigurasi dari mobile app melalui koneksi Bluetooth (`SAFORA`).

### 2. Mobile App (`Mobile/`)
- **Dashboard Monitoring** — Menampilkan status koneksi device, lokasi, cuaca, dan Air Quality Index (AQI).
- **Headlamp & Hazard Control** — Mengatur Auto-Leveling, posisi headlamp (vertical/horizontal), Auto-Hazard, dan Hazard Flash Rate via BLE.
- **Maps & Route Preview** — Peta interaktif dengan pencarian lokasi dan tampilan rute perjalanan.
- **Account & Safety Module** — Login/register dengan Supabase, serta modul Crash Log & Emergency untuk dukungan kondisi darurat.

## Cara Penggunaan

### A. Perangkat IoT
1. Buka folder `IoT/` menggunakan **PlatformIO**.
2. Hubungkan board ESP32, lalu build dan upload firmware.
3. Saat perangkat pertama kali menyala, diamkan kendaraan beberapa detik untuk proses kalibrasi sensor.
4. Kontrol menggunakan remote:
   - **Tombol A**: Tekan singkat = System ON; tahan ±1 detik = System OFF.
   - **Tombol B** (saat System OFF): Tekan singkat = Find Vehicle / stop alarm; tahan ±1 detik = toggle Alarm.
   - **Tombol C** (saat System ON): Engine Start.

### B. Mobile App
1. Masuk ke folder `Mobile/`.
2. Siapkan environment **Flutter** dan file `.env` untuk konfigurasi Supabase.
3. Install dependency dan jalankan aplikasi:
   ```bash
   flutter pub get
   flutter run
   ```
4. Login ke aplikasi, lalu hubungkan ke device Bluetooth bernama **SAFORA** dari Dashboard.
5. Atur konfigurasi headlamp dan emergency hazard melalui halaman Settings.

## Struktur Repository
- `IoT/` — Firmware ESP32 (PlatformIO/Arduino) untuk sensor, kontrol aktuator, BLE, dan logika keselamatan.
- `Mobile/` — Source code aplikasi Flutter (`safora_app`) untuk monitoring, konfigurasi, dan fitur pendukung.
- `Sertificate/` — Dokumen sertifikat pencapaian lomba.

## Lisensi
Project ini menggunakan lisensi MIT. Lihat file [LICENSE](LICENSE) untuk detail.

## Dosen Pembimbing: 
Rani Purbaningtyas, S.Kom., M.T
