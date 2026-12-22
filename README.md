# G'Okeyboard (`go.okeyboard.prerelease`)

Repositori khusus untuk **decompile, audit menyeluruh, perbaikan otomatis, dan build APK otomatis di GitHub Actions** untuk aplikasi **G'Okeyboard** (basis `v2.0.1-alpha`, build `193`).

## Identitas package

Package aplikasi hasil build adalah **`go.okeyboard.prerelease`**, diganti dari package asli build 193 `go.okeyboard.alpha` oleh patch di `patches/apply_patches.py`. Konsekuensinya, Android menganggapnya aplikasi baru: tidak bisa update in-place di atas instalasi `go.okeyboard.alpha`, data dan pengaturan lama tidak bermigrasi otomatis, dan keyboard harus diaktifkan ulang di pengaturan sistem. Kedua versi bisa terpasang berdampingan. Laporan audit (`AUDIT_REPORT.md`) adalah catatan historis build 193 dengan package alpha, jadi isinya tetap menyebut package lama.

> **Branch `decompiled`** (dibuat otomatis oleh GitHub Actions) berisi hasil decompile lengkap yang bisa langsung dijelajahi di GitHub:
> - `java/` — source Java yang mudah dibaca (hasil `jadx v1.5.7`)
> - `res/`, `AndroidManifest.xml`, `smali/`, `assets/`, `lib/` — hasil `Apktool v2.12.1` (sudah termasuk patch perbaikan)

## Struktur Repositori

```text
.
├── .github/workflows/build-apk.yml   # Pipeline CI: decompile, patch, rebuild, align 16KB, verify (unsigned)
├── original/G_Okeyboard_193.apk.b64  # APK asli (base64, SHA-256 112d432f45c2626ec20ca7ecb5d059e44fcaf1416cab656d7a969ce97e110874); CI memulihkannya menjadi .apk
├── patches/apply_patches.py          # Script patch otomatis & idempoten untuk perbaikan bug terverifikasi
├── scripts/verify_apk.sh             # Script verifikasi badging, 16KB zipalign, dan apksigner
├── AUDIT_REPORT.md                   # Laporan audit lengkap (bug, privasi, performa, saran & ide)
└── README.md
```

## Ringkasan Perbaikan Otomatis di CI

Saat workflow **Decompile, Patch & Build APK** berjalan:
1. **Decompile** `original/G_Okeyboard_193.apk` menggunakan `Apktool v2.12.1` dan `jadx v1.5.7`.
2. **Patch otomatis** (`patches/apply_patches.py`):
   - Mengganti package name `go.okeyboard.alpha` → `go.okeyboard.prerelease` (lihat "Identitas package" di atas).
   - Memperbaiki crash potensial Android 14+ (`registerReceiver` tanpa flag `RECEIVER_EXPORTED`) di `VoiceRecognitionTrigger.register()` dan `kl.ime.oh.I.onCreate()`.
   - Menambahkan guard null/`IllegalArgumentException` pada `unregisterReceiver()` di `kl.ime.oh.I.onDestroy()`.
   - Menambahkan modifier `volatile` pada `ExpandableDictionary.mUpdatingDictionary` untuk mencegah race condition/ANR.
   - Memperbaiki mismatch ID notifikasi `cancel(1)` → `cancel(11)` di `kl.ime.oh.M.noti1()`.
   - Menghapus apostrof pada nama file export log (`crashlog_g'okeyboard_` → `crashlog_gokeyboard_`).
   - Menghapus tag `<border>` yang tidak valid di `res/drawable/bg.xml`.
   - Merapikan trailing spaces di `app_name`, `title_activity_m`, `se`, serta memperbaiki typo `"Toggle langauges"` → `"Toggle languages"`.
3. **Rebuild** APK dengan `Apktool`.
4. **16KB Page-Size Alignment** dengan `zipalign -f -P 16 4` (memperbaiki error alignment `libjni_ime.so` pada Android 15/16).
5. **Verify** APK **unsigned** (mentah, tanpa tanda tangan) dengan `scripts/verify_apk.sh`. Pemilik menandatanganinya sendiri dengan keystore rilisnya.
6. **Upload Artifacts** (`G-Okeyboard-193-unsigned-apk` dan `G-Okeyboard-decompiled-source`) serta memperbarui branch `decompiled`.

Detail lengkap semua temuan dan saran pengembangan ada di **[AUDIT_REPORT.md](./AUDIT_REPORT.md)**.

## Perbaikan P0 (keamanan & privasi)

Selain patch di atas, `patches/apply_patches.py` juga menerapkan perbaikan P0 hasil audit:

- **P0-1 Clipboard** — riwayat dibatasi 20 item terbaru secara default (opsi "Limit Clipboard Tak Terbatas" mati secara default; hanya bila pengguna mengaktifkannya sendiri batasnya naik ke plafon aplikasi 9999 dan pilihan itu kini persisten setelah restart), clip sensitif (`EXTRA_IS_SENSITIVE`, Android 13+) tidak pernah masuk riwayat, penyimpanan hanya di SharedPreferences internal aplikasi (`greo_clipboard_store`), file plaintext `clipboard.txt` di penyimpanan eksternal dihapus dan tidak dibuat lagi, "bersihkan riwayat" menghapus semua salinan, dan riwayat dikecualikan dari cloud backup maupun transfer perangkat (`res/xml/backup_rules.xml` + `data_extraction_rules.xml`).
- **P0-2 Plugin handwriting** — kode `klye.hanwriting` hanya dimuat bila ditandatangani sertifikat yang sama dengan G'Okeyboard (flag `IGNORE_SECURITY` dicabut; framework yang memverifikasi). Plugin resmi Honso (CN=Kwan Lye) kini diizinkan lewat pin fingerprint sertifikatnya (lihat P1-7 di bawah); plugin bersigner lain tetap ditolak.
- **P0-3 Impor pengaturan** — activity `IESet` tidak lagi exported dan filter deep-link/EDIT dari luar dihapus, sehingga aplikasi/web lain tidak bisa menimpa pengaturan secara diam-diam; crash URI pendek (`charAt(3)`) diperbaiki. Impor dari dalam aplikasi (Pengaturan → Import/Export) tetap berfungsi; membuka link tema/layout dari web dan "open with" file pengaturan tidak lagi didukung.
- **P0-4 Native** — kegagalan memuat `libjni_ime.so` (perangkat non-arm64, page size 16 KB) tidak lagi membuat proses keluar diam-diam (`System.exit` dihapus); keyboard tetap hidup tanpa kamus biner utama, saran kata pengguna tetap berjalan. ABI tambahan (armeabi-v7a/x86_64) belum bisa dibuat dari `.so` yang ada.
- **P0-5 Mode privat** — `IME_FLAG_NO_PERSONALIZED_LEARNING` dihormati (tidak ada pembelajaran kata/next-word, prediksi & saran mati di field incognito) dan field password numerik kini ditandai sebagai password.

Catatan: riwayat clipboard lama di atas 20 item terpotong (20 terbaru dipertahankan) dan isi lama `clipboard.txt` dihapus tanpa migrasi, agar riwayat yang pernah dihapus pengguna tidak hidup lagi. Halaman "Saved Copy History" menjadi kosong karena file-nya sudah tidak dipakai.

## Revisi P1 batch pertama

- **P1-1 Subtype bahasa** — `ime_method.xml` kini mendeklarasikan subtype keyboard Indonesia (`in_ID`/`id-ID`), sesuai bahasa default aplikasi (`lc::in`). Bahasa plugin kamus tetap dikelola internal dan tidak diklaim sebagai subtype sistem.
- **P1-2 Exported & launcher** — hanya launcher utama (`M`) dan IME service (`I`, dilindungi `BIND_INPUT_METHOD`) yang exported. `BQS`/`VO`/`SP`/`IESet`/`IEAT`/`IEUD`/`IENW` menjadi non-exported dan ikon launcher tambahannya dihapus; pemanggilan internal dari dalam aplikasi tetap berfungsi.
- **P1-3 Lifecycle** — `onDestroy` melepas sensor shake dan meng-guard state statis; sensor, `InputConnection`, hasil voice, dan `SP.onPause` diberi guard null/panjang untuk mencegah crash acak.
- **P1-4 Notifikasi** — dibuat `NotificationChannel` `gokeyboard` (Android 8+) dan permission `POST_NOTIFICATIONS` ditambahkan serta diminta sekali dari activity launcher (Android 13+), agar notifikasi update/error benar-benar muncul. Permission total kini 4. Menolak permission hanya mematikan notifikasi.
- **P1-5 Logging** — `Log.v` produksi mati secara default, default log file menjadi crash-only, dan penulisan log file berjalan async di executor (tidak lagi sinkron di thread IME).
- **P1-6 commit() → apply()** — 63 call site SharedPreferences diubah ke `apply()`; 16 tetap sinkron untuk impor/reset/hapus clipboard/inisialisasi dan kedua toggle clipboard (agar pilihan tersimpan sebelum restart).
- **P1-7 Plugin Honso** — plugin handwriting resmi Honso (`klye.hanwriting`, CN=Kwan Lye) diizinkan lewat pin fingerprint sertifikat SHA-256 `30a18300be41ea12b82e6f4abf65661993342081b42c5ca8685b5523ae4f42c6`, selain signer aplikasi sendiri. Plugin palsu bersigner lain tetap ditolak sebelum kodenya dimuat. Plugin kamus `klye.*` lain hanya dibaca sebagai data/resource (tanpa pemuatan kode) dan tidak diubah.

## Penandatanganan

CI sengaja menghasilkan APK **unsigned**. Keystore rilis tidak disimpan di GitHub; pemilik menandatangani APK hasil build sendiri.

## Build Manual Secara Lokal

```bash
java -jar apktool.jar d -f original/G_Okeyboard_193.apk -o build/apktool_src
python3 patches/apply_patches.py build/apktool_src
java -jar apktool.jar b build/apktool_src -o build/unsigned.apk
zipalign -f -P 16 4 build/unsigned.apk build/aligned.apk
cp build/aligned.apk dist/G_Okeyboard_193_unsigned.apk
./scripts/verify_apk.sh dist/G_Okeyboard_193_unsigned.apk
# Tandatangani sendiri dengan keystore rilis, contoh:
# apksigner sign --ks release.keystore --out dist/G_Okeyboard_193_signed.apk dist/G_Okeyboard_193_unsigned.apk
```

## Perbaikan opsi clipboard permanen/tak terbatas

Opsi **"Limit Clipboard Tak Terbatas"** (`modern_cb_unlimited`) sebelumnya tidak bisa dipertahankan aktif: normalisasi P0 menulis ulang kunci itu menjadi `false` setiap `initClipboard`, sehingga toggle selalu mati lagi setelah restart. Kini normalisasi hanya mengisi default (`false`, limit 20) bila kunci belum ada dan tidak pernah menimpa pilihan pengguna; semua pembaca/UI/reset memakai default yang sama (mati), dan toggle ditulis dengan `commit()` sinkron.

Perilaku akhir: default mati = riwayat persisten maks 20 item. Pengguna mengaktifkan sendiri = riwayat persisten dengan plafon 9999 item (batas internal asli aplikasi), tetap aktif setelah restart, sampai pengguna mematikannya lagi (kembali maks 20, item terlama terpotong). Perlindungan P0 tidak berubah di kedua mode: clip sensitif tetap ditolak masuk riwayat, "bersihkan riwayat" menghapus semua salinan, dan riwayat tetap dikecualikan dari backup/transfer. Opsi terpisah **"Save Clipboard Permanently"** (`modern_cb_keep_permanent`, default aktif) tidak diubah.

## Revisi 1, 2, 5, 8 (satu build gabungan dengan perbaikan clipboard permanen)

Sesuai permintaan pengguna, revisi di tengah jalan digabung menjadi satu build: perbaikan opsi clipboard permanen/tak terbatas di atas **dan** item 1, 2, 5, 8 berikut ini masuk dalam build yang sama, bukan build terpisah.

- **Item 1 — Kamus biner** — `BinaryDictionary.loadDictionary` kini membaca setiap raw resource sampai EOF dan mengukur buffer dari byte aktual (bukan `available()`/satu kali `read()`); kegagalan baca meninggalkan kamus kosong, bukan buffer setengah terisi. `alc()` selalu mengalokasikan direct buffer baru per instans (buffer statis bersama yang saling menimpa dihapus dari jalur pakai). Hasil native dibatasi ke 0–80 saran sebelum diindeks, kata masukan >87 karakter dilewati, scan output dibatasi satu slot 88 karakter, kedua `getWords` menjadi synchronized (buffer output statis), dan `getFreq("")` tidak lagi mengakses `charArray[0]`. Format kamus tidak berubah.
- **Item 2 — Impor user dictionary transaksional** — seluruh file divalidasi dulu (3 field per baris non-kosong, kata tidak kosong, frekuensi integer dibatasi 0–255); hanya setelah valid, hapus+insert diterapkan sebagai satu batch provider (`applyBatch` authority `user_dictionary`). File rusak atau kegagalan provider meninggalkan kamus lama utuh, bukan kosong/separuh.
- **Item 5 — Target SDK 35 + edge-to-edge** — `targetSdkVersion` naik 34 → **35** (sengaja bukan langsung 36: 35 adalah rilis pertama edge-to-edge paksa, sedangkan 36 juga mengaktifkan predictive back secara default yang belum siap ditangani aplikasi ini; `android:enableOnBackInvokedCallback="false"` menjaga perilaku back tetap sama di 35). Activity pengaturan/launcher memasang listener inset system-bar di Android 15+ agar konten tidak tertutup status/navigation bar; kompensasi gesture bar IME yang sudah ada (margin bawah SDK ≥ 35) dan pewarnaan navigation bar dipertahankan. **Wajib uji visual di perangkat Android 15+** (status bar, gesture/3-button nav, rotasi, split-screen).
- **Item 8 — Default netral per perangkat** — token geometri/`ver` dump pengembang (1080×1599/2352, `ver::243`) dinetralkan di `DefaultSettings`, dan kedua jalur reset (termasuk setup pertama) menghitung ulang ukuran keyboard dari display perangkat sebenarnya (portrait: lebar penuh sisi pendek, tinggi 32% sisi panjang, menempel bawah; landscape: lebar penuh sisi panjang, tinggi separuh sisi pendek) serta mengisi `ver` dengan versionCode asli. Instalasi lama yang tidak pernah reset tidak disentuh.
