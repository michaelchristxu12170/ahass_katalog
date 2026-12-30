# PROJECT BRIEF: Aplikasi Katalog & Belajar AHASS Dunia Motor

Android pribadi, Flutter (dev di Windows), offline-first. Keputusan di sini FINAL.

## Lingkup
- **A. Katalog (Tahap 1):** input manual, full CRUD sparepart & motor, hapus pakai konfirmasi. Sparepart: kode part (tombol 1-tap copy), nama resmi, nama pasaran (cari silang ketiganya), harga CDN DMS, harga jual, selisih Rp & %, Fast/Slow, catatan, foto opsional. Motor: nama, sub-varian, kode model, rentang tahun; many-to-many ke sparepart; hapus motor hanya memutus relasi.
- **B. Belajar (Tahap 2):** skill tree, 4 mini-game (tebak part & nama lokal, cocokkan motor/tahun, simulasi keluhan, flashcard), XP, streak, target harian, hearts, progress bar, mistake review. Part tanpa foto pakai soal teks/ikon. Bab & soal AI berformat JSON, disimpan lokal, berlabel AI vs terverifikasi.
- **C. Mentor AI & Buku Saku:** chat online dengan konteks data lokal terbaru dari detail sparepart. Buku Saku offline (Tahap 1): pola kode part, kedipan MIL, kamus istilah.
- **Dikecualikan:** Bank Data PKB, kalkulator estimasi, lokasi rak, PIN/sidik jari, import CSV/Excel DMS, scraping web Honda.

## Teknis
- DB: Drift + drift_flutter. `PRAGMA foreign_keys = ON`. Tanpa library state management di Tahap 1.
- `kode_part`: `.trim().toUpperCase()` sebelum simpan dan cari.
- `foto_file`: nama file saja; path penuh dibangun saat runtime.
- Foto: `maxWidth: 800`, `imageQuality: 70`. File lama dihapus setelah DB sukses disimpan.
- Selisih = jual - CDN; % = selisih / CDN. Tampil "-" jika CDN null/0 atau jual null.
- Backup: satu file JSON, foto base64, ada nomor versi, validasi, konfirmasi timpa, satu transaksi.
- Modul C: `harga_cdn` TIDAK dikirim ke AI. API key terenkripsi, tidak ikut backup, tidak di-hardcode.
- Tahap 2 (schemaVersion 3): ai_batches, chapters, questions, chapter_progress, mistakes, daily_activity, user_stats. `mistakes` pakai upsert (`jumlah_salah + 1`) dengan unique index pada `question_id` dan pada (`sparepart_id`, `tipe`).

- Motor (schemaVersion 2): `kategori` (matic/bebek/sport) dan `foto_file` opsional. Kompresi foto di Dart (paket `image`) karena Windows mengabaikan opsi `image_picker`.
- Backup wajib memuat `kategori` dan `foto_file` motor, isi foto (base64), dan `seedDimuat`; restore mengaktifkan penanda seed jika true.
- Tahap Belajar = schemaVersion 3.

- Seed sparepart fast moving: sekali pakai, penanda `seed_part_v1.done`, harga kosong. Backup memuat `seedPartDimuat`; restore mengaktifkan penandanya.

## UI
- Merah #CC0000–#E60012, putih, hitam arang; tombol/kartu 3D di area game.
- 4 tab: Katalog, Motor, Belajar (placeholder di Tahap 1), Setelan/Progres. Buku Saku lewat ikon di atas Katalog.
- SafeArea pada navigasi bawah dan dialog.

## Struktur
`lib/{app, core/{database,services,utils}, features/{katalog,motor,buku_saku,belajar,setelan,mentor}}`, `assets/buku_saku/`

## Status
- [x] Rancangan
- [x] Database & DAO Tahap 1 (belum dikompilasi)
- [ ] Tema & 4 tab, CRUD Motor, CRUD Sparepart, foto, Buku Saku, Backup/Restore, uji di HP
