# PROJECT BRIEF: Aplikasi Katalog & Belajar AHASS Dunia Motor

Android pribadi, Flutter (dev di Windows), offline-first. Keputusan di sini FINAL.

## Lingkup
- **A. Katalog (Tahap 1):** input manual, full CRUD sparepart & motor, hapus pakai konfirmasi. Sparepart: kode part (tombol 1-tap copy), nama resmi, nama pasaran (cari silang ketiganya), harga CDN DMS, harga jual, selisih Rp & %, Fast/Slow, catatan, foto opsional. Motor: nama, sub-varian, kode model, rentang tahun; many-to-many ke sparepart; hapus motor hanya memutus relasi.
- **B. Belajar (Tahap 2):** skill tree, 4 mini-game (tebak part & nama lokal, cocokkan motor/tahun, simulasi keluhan, flashcard), XP, streak, target harian, hearts, progress bar, mistake review. Part tanpa foto pakai soal teks/ikon. Bab & soal AI berformat JSON, disimpan lokal, berlabel AI vs terverifikasi.
- **C. Asisten AHASS Global & Buku Saku:** lihat bagian Asisten. Buku Saku offline (Tahap 1): pola kode part, kedipan MIL, kamus istilah.
- **Dikecualikan:** Bank Data PKB, kalkulator estimasi, lokasi rak, PIN/sidik jari, import CSV/Excel DMS, scraping web Honda.

## Teknis
- DB: Drift + drift_flutter. `PRAGMA foreign_keys = ON`. Tanpa library state management di Tahap 1.
- `kode_part`: `.trim().toUpperCase()` sebelum simpan dan cari.
- `foto_file`: nama file saja; path penuh dibangun saat runtime.
- Foto: `maxWidth: 800`, `imageQuality: 70`. File lama dihapus setelah DB sukses disimpan.
- Selisih = jual - CDN; % = selisih / CDN. Tampil "-" jika CDN null/0 atau jual null.
- Aplikasi berdiri sendiri, tidak terintegrasi dengan CDN DMS.
- Tahap 2 (schemaVersion 3): ai_batches, chapters, questions, chapter_progress, mistakes, daily_activity, user_stats. `mistakes` pakai upsert (`jumlah_salah + 1`) dengan unique index pada `question_id` dan pada (`sparepart_id`, `tipe`).

- Motor (schemaVersion 2): `kategori` (matic/bebek/sport) dan `foto_file` opsional. Kompresi foto di Dart (paket `image`) karena Windows mengabaikan opsi `image_picker`.
- Tahap Belajar = schemaVersion 3.

- Seed sparepart fast moving: sekali pakai, penanda `seed_part_v1.done`, harga kosong.
- Backup `ahass_backup_YYYYMMDD_HHmm.json` (versi 1): motors, spareparts, sparepart_motors, foto base64. Tanpa API key. Restore: validasi, konfirmasi, satu transaksi, lalu aktifkan KEDUA penanda seed.

## UI
- Merah #CC0000–#E60012, putih, hitam arang; tombol/kartu 3D di area game.
- 4 tab: Katalog, Motor, Belajar (placeholder di Tahap 1), Setelan/Progres. Buku Saku lewat ikon di atas Katalog.
- SafeArea pada navigasi bawah dan dialog.

## Asisten AHASS Global (sebelum tab Belajar, belum dibuat)
Hanya di dalam aplikasi ini, bukan overlay OS. Menggantikan chat di Modul C.
- **Tombol:** dipasang lewat `MaterialApp.builder` (+ `navigatorKey`), di kanan atas pada area AppBar, sehingga tampil di 4 tab dan form tanpa menabrak FAB atau navigasi bawah. Aksi AppBar lain (ikon Buku Saku) digeser ke kirinya.
- **Konteks layar:** tiap halaman mendaftarkan teks terstruktur berisi seluruh datanya (bukan hanya yang terlihat), termasuk harga CDN & jual, selisih, catatan, relasi motor, dan isian form yang belum disimpan. Tanpa sensor atau saklar privasi (keputusan pemilik).
- **Screenshot opsional:** "Lampirkan screenshot layar" lewat `RepaintBoundary` yang membungkus Navigator (tombol asisten tidak ikut).
- **Tool baca-saja:** `ringkasan_data`, `cari_sparepart`, `cari_motor`, `part_per_motor`, `part_belum_berharga`, `part_tanpa_motor`, `part_belum_verifikasi` (catatan memuat "Verifikasi kode ke DMS").
- **Read-only:** tool hanya SELECT lewat DAO; tidak ada SQL bebas. Saran/draf isian tetap user yang menekan Simpan.
- **API key:** diinput di Setelan, disimpan dengan `flutter_secure_storage`; tidak di repo, tidak di backup.
- **Offline-first:** fitur inti tanpa internet; jaringan dipakai hanya saat user mengirim pertanyaan. Gagal/offline ditampilkan sebagai pesan.
- **Android:** tambahkan izin `INTERNET` di manifest utama.
- **Belum diputuskan:** penyedia dan model AI.

## Struktur
`lib/{app, core/{database,services,utils}, features/{katalog,motor,buku_saku,belajar,setelan,mentor}}`, `assets/buku_saku/`

## Status
- [x] Database, tema & 4 tab, CRUD Motor & Sparepart, foto, seed
- [ ] Backup/Restore (kode dibuat, belum diuji)
- [ ] Buku Saku, uji di HP Android
- [ ] Asisten AHASS Global, lalu tab Belajar
