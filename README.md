# G'Okeyboard (`go.okeyboard.alpha`)

Repositori khusus untuk **decompile, audit menyeluruh, perbaikan otomatis, dan build APK otomatis di GitHub Actions** untuk aplikasi **G'Okeyboard** (`v2.0.1-alpha`, build `193`).

> **Branch `decompiled`** (dibuat otomatis oleh GitHub Actions) berisi hasil decompile lengkap yang bisa langsung dijelajahi di GitHub:
> - `java/` — source Java yang mudah dibaca (hasil `jadx v1.5.7`)
> - `res/`, `AndroidManifest.xml`, `smali/`, `assets/`, `lib/` — hasil `Apktool v2.12.1` (sudah termasuk patch perbaikan)

## Struktur Repositori

```text
.
├── .github/workflows/build-apk.yml   # Pipeline CI: decompile, patch, rebuild, align 16KB, sign, verify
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
   - Memperbaiki crash potensial Android 14+ (`registerReceiver` tanpa flag `RECEIVER_EXPORTED`) di `VoiceRecognitionTrigger.register()` dan `kl.ime.oh.I.onCreate()`.
   - Menambahkan guard null/`IllegalArgumentException` pada `unregisterReceiver()` di `kl.ime.oh.I.onDestroy()`.
   - Menambahkan modifier `volatile` pada `ExpandableDictionary.mUpdatingDictionary` untuk mencegah race condition/ANR.
   - Memperbaiki mismatch ID notifikasi `cancel(1)` → `cancel(11)` di `kl.ime.oh.M.noti1()`.
   - Menghapus apostrof pada nama file export log (`crashlog_g'okeyboard_` → `crashlog_gokeyboard_`).
   - Menghapus tag `<border>` yang tidak valid di `res/drawable/bg.xml`.
   - Merapikan trailing spaces di `app_name`, `title_activity_m`, `se`, serta memperbaiki typo `"Toggle langauges"` → `"Toggle languages"`.
3. **Rebuild** APK dengan `Apktool`.
4. **16KB Page-Size Alignment** dengan `zipalign -f -P 16 4` (memperbaiki error alignment `libjni_ime.so` pada Android 15/16).
5. **Sign & Verify** APK dengan `apksigner` (`v1`/`v2`/`v3`) dan `scripts/verify_apk.sh`.
6. **Upload Artifacts** (`G-Okeyboard-193-rebuilt-apk` dan `G-Okeyboard-decompiled-source`) serta memperbarui branch `decompiled`.

Detail lengkap semua temuan dan saran pengembangan ada di **[AUDIT_REPORT.md](./AUDIT_REPORT.md)**.

## Perbaikan P0 (keamanan & privasi)

Selain patch di atas, `patches/apply_patches.py` juga menerapkan perbaikan P0 hasil audit:

- **P0-1 Clipboard** — riwayat dibatasi keras 20 item terbaru, clip sensitif (`EXTRA_IS_SENSITIVE`, Android 13+) tidak pernah masuk riwayat, penyimpanan hanya di SharedPreferences internal aplikasi (`greo_clipboard_store`), file plaintext `clipboard.txt` di penyimpanan eksternal dihapus dan tidak dibuat lagi, "bersihkan riwayat" menghapus semua salinan, dan riwayat dikecualikan dari cloud backup maupun transfer perangkat (`res/xml/backup_rules.xml` + `data_extraction_rules.xml`).
- **P0-2 Plugin handwriting** — kode `klye.hanwriting` hanya dimuat bila ditandatangani sertifikat yang sama dengan G'Okeyboard (flag `IGNORE_SECURITY` dicabut; framework yang memverifikasi). **Konsekuensi:** plugin asli bersigner berbeda tidak lagi termuat sampai di-re-sign dengan kunci G'Okeyboard atau fingerprint-nya di-pin.
- **P0-3 Impor pengaturan** — activity `IESet` tidak lagi exported dan filter deep-link/EDIT dari luar dihapus, sehingga aplikasi/web lain tidak bisa menimpa pengaturan secara diam-diam; crash URI pendek (`charAt(3)`) diperbaiki. Impor dari dalam aplikasi (Pengaturan → Import/Export) tetap berfungsi; membuka link tema/layout dari web dan "open with" file pengaturan tidak lagi didukung.
- **P0-4 Native** — kegagalan memuat `libjni_ime.so` (perangkat non-arm64, page size 16 KB) tidak lagi membuat proses keluar diam-diam (`System.exit` dihapus); keyboard tetap hidup tanpa kamus biner utama, saran kata pengguna tetap berjalan. ABI tambahan (armeabi-v7a/x86_64) belum bisa dibuat dari `.so` yang ada.
- **P0-5 Mode privat** — `IME_FLAG_NO_PERSONALIZED_LEARNING` dihormati (tidak ada pembelajaran kata/next-word, prediksi & saran mati di field incognito) dan field password numerik kini ditandai sebagai password.

Catatan: riwayat clipboard lama di atas 20 item terpotong (20 terbaru dipertahankan) dan isi lama `clipboard.txt` dihapus tanpa migrasi, agar riwayat yang pernah dihapus pengguna tidak hidup lagi. Halaman "Saved Copy History" menjadi kosong karena file-nya sudah tidak dipakai.

## Menggunakan Keystore Rilis Sendiri (Opsional)

Secara default, jika secrets belum diisi, CI menandatangani APK memakai *ephemeral debug keystore* agar build selalu sukses. Untuk menandatangani APK dengan keystore pribadi agar bisa *update in-place*, tambahkan **Repository Secrets** berikut di GitHub (`Settings → Secrets and variables → Actions`):

| Secret | Keterangan |
| --- | --- |
| `KEYSTORE_BASE64` | Isi file keystore `.jks`/`.keystore` dalam format Base64 (`base64 -w0 release.keystore`) |
| `KEYSTORE_PASS` | Password keystore |
| `KEY_ALIAS` | Nama alias key di dalam keystore |
| `KEY_PASS` | Password key (opsional; default memakai `KEYSTORE_PASS`) |

## Build Manual Secara Lokal

```bash
java -jar apktool.jar d -f original/G_Okeyboard_193.apk -o build/apktool_src
python3 patches/apply_patches.py build/apktool_src
java -jar apktool.jar b build/apktool_src -o build/unsigned.apk
zipalign -f -P 16 4 build/unsigned.apk build/aligned.apk
apksigner sign --ks debug.keystore --out dist/G_Okeyboard_193_rebuilt_signed.apk build/aligned.apk
./scripts/verify_apk.sh dist/G_Okeyboard_193_rebuilt_signed.apk
```
