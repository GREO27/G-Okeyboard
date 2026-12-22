# Audit Menyeluruh G'Okeyboard 193 (2.0.1-alpha)

Tanggal audit: 23 Desember 2026 (WIB)
File yang diaudit: `G_Okeyboard_193.apk` — 625.622 byte, SHA-256 `112d432f45c2626ec20ca7ecb5d059e44fcaf1416cab656d7a969ce97e110874`

> Laporan ini hasil bongkar total (decompile) dan pemeriksaan statis. APK tidak diubah, tidak dibangun ulang, dan tidak diuji jalan di perangkat/emulator. Temuan dibedakan antara **terverifikasi** (terbaca langsung dari manifest/kode/resource) dan **dugaan/risiko** (perlu uji runtime untuk memastikan).

---

## 1. Ringkasan eksekutif

Kabar baiknya dulu: aplikasi ini **kecil, offline, dan hemat izin**. Tidak ada izin `INTERNET`, tidak ada `WebView`/`HttpURLConnection` di kode, tidak ada SDK iklan/analitik yang terdeteksi. Untuk sebuah keyboard, itu fondasi privasi yang bagus — ketikan tidak bisa dikirim ke jaringan oleh aplikasi ini sendiri.

Kabar buruknya: ada beberapa cacat serius yang justru menggerus keunggulan itu, terutama di fitur baru lapisan `kl.ime.go`:

1. **Riwayat clipboard disimpan permanen, tanpa batas, dalam teks polos, di dua tempat sekaligus** — termasuk kemungkinan kata sandi/OTP yang disalin pengguna. Tidak ada pemeriksaan flag sensitif clipboard Android. Tombol "bersihkan riwayat" pun tidak benar-benar menghapus file-nya pada konfigurasi default, sehingga riwayat bisa "hidup lagi" setelah restart.
2. **Kode dari aplikasi lain dimuat dan dijalankan di dalam proses keyboard tanpa verifikasi tanda tangan** (`klye.hanwriting`, flag `CONTEXT_IGNORE_SECURITY`). Siapa pun yang memasang aplikasi bernama paket itu (bila plugin asli belum terpasang) bisa menjalankan kode di dalam IME — posisi paling sensitif untuk keylogging.
3. **Impor pengaturan dari URI/deep-link tanpa konfirmasi dan tanpa allowlist kunci**, lewat activity yang diekspor ke semua aplikasi dan browser. Aplikasi/website lain berpotensi menimpa seluruh `SharedPreferences` keyboard.
4. **Hanya ada native library arm64** dan kegagalan memuatnya membuat proses **keluar diam-diam** (`System.exit(0)`). Di perangkat 32-bit/emulator x86 keyboard akan mati tanpa pesan. Selain itu `.so` di dalam ZIP hanya ter-align 4 KB, bukan 16 KB — berisiko gagal dimuat di perangkat Android 15+ dengan page size 16 KB.
5. **Target SDK 34** (compile SDK 36): sudah tertinggal untuk standar Play 2025/2026, dan perilaku edge-to-edge/predictive-back Android 15/16 belum ditangani secara eksplisit.

Di luar itu, kode inti warisan Multiling O Keyboard sangat padat dan terobfuskasi (satu class IME 142 method, class layout 193 method, 348 blok `catch (Throwable)`), sehingga hampir semua error ditelan diam-diam. Fitur baru (pengaturan modern, clipboard, kalkulator, autofill inline) menempel di atasnya lewat state statis global (`M.i`, `M.k`, `M.v`, …), yang menjadi sumber banyak risiko crash urutan-inisialisasi.

Prioritas revisi menyeluruh ada di §10 (P0/P1/P2) dan roadmap di §11.

---

## 2. Metode dan keterbatasan

Yang dilakukan:

- Ekstrak ZIP/APK, inventaris 45 entri, hash SHA-256.
- Parse `AndroidManifest.xml` biner, `resources.arsc`, layout/prefs/`ime_method.xml` (androguard 4.1.4 + jadx 1.5.1 dengan JRE 17, diunduh ke `~/workspace/tools/`).
- Decompile `classes.dex` (928.892 byte) menjadi 66 file Java, ±49.782 baris. 50 method gagal didecompile sempurna oleh jadx (ditandai `Method not decompiled`) — untuk method itu analisis memakai dump instruksi/smali parsial, jadi detailnya kurang pasti.
- Inspeksi sertifikat signing (v1+v2+v3), native library (`readelf`/`nm`/`strings`), alignment ZIP, string DEX (7.522 string), dan grep sistematis API sensitif.

Keterbatasan:

- **Tidak ada uji runtime.** Crash yang disebut adalah jalur kode yang terbukti tidak dijaga (null/index/lifecycle), bukan crash yang sudah direproduksi di perangkat.
- Nama class/method inti terobfuskasi (`I`, `K`, `L`, `V`, `M`, …), jadi penamaan fungsi disimpulkan dari perilaku, bukan nama asli.
- Native library stripped; hanya simbol ekspor yang bisa dibaca, isi fungsi C++ tidak diaudit baris-per-baris.
- Tidak ada akses ke source asli/repo, jadi tidak bisa membedakan bug warisan Multiling O Keyboard vs bug tambahan G'Okeyboard secara pasti, kecuali untuk paket `kl.ime.go` yang jelas lapisan baru.

Artefak kerja (decompile, manifest terparse, daftar class, string) disimpan di `hidden_files/audit/` pada workspace goal ini.

---

## 3. Identitas aplikasi (terverifikasi)

| Item | Nilai |
|---|---|
| Package | `go.okeyboard.alpha` |
| Label | `G'Okeyboard   ` (ada 3 spasi di akhir — cacat kecil, lihat §9) |
| Version | versionCode 193, versionName `2.0.1-alpha` |
| SDK | minSdk 21 (Android 5.0), targetSdk 34 (Android 14), compileSdk 36 (Android 16) |
| Ukuran APK | 625.622 byte; isi tak terkompresi 1.239.060 byte, 45 file |
| DEX | 1 file `classes.dex` 928.892 byte, format 035, 376 class, 4.110 method, 3.134 field |
| Native | 1 file `lib/arm64-v8a/libjni_ime.so` 26.376 byte, stripped |
| Application class | `kl.ime.oh.A` |
| IME service | `kl.ime.oh.I` (`InputMethodService`, exported, `BIND_INPUT_METHOD`) |
| Launcher activity | `kl.ime.oh.M` |
| installLocation | `internalOnly` |
| allowBackup | `true` (tanpa `dataExtractionRules`/`fullBackupContent`) |
| largeHeap | `true` |
| hardwareAccelerated | `true` |
| supportsRtl | `true` |
| extractNativeLibs | `false` |

### 3.1 Permission — hanya 3, semuanya wajar

- `android.permission.VIBRATE`
- `android.permission.READ_USER_DICTIONARY`
- `android.permission.WRITE_USER_DICTIONARY`

Tidak ada `INTERNET`, `RECORD_AUDIO`, `READ_CONTACTS`, `ACCESS_FINE_LOCATION`, dsb. Ini **sangat baik** untuk keyboard dan harus dipertahankan. Catatan: fitur suara mengandalkan aplikasi pengenal suara eksternal (`VO` → `RECOGNIZE_SPEECH`) dan voice IME Google, jadi memang tidak butuh `RECORD_AUDIO` sendiri — tetapi hasil suara diproses aplikasi eksternal itu, bukan offline murni.

### 3.2 Komponen

9 activity + 1 service, tanpa receiver/provider terdaftar di manifest.

| Komponen | Exported | Catatan |
|---|---|---|
| `kl.ime.oh.I` (IME service) | true, `BIND_INPUT_METHOD` | Benar; hanya sistem yang bisa bind. |
| `kl.ime.oh.M` (launcher) | true | `configChanges=0x4A0` (keyboardHidden\|orientation\|screenSize). |
| `kl.ime.oh.BQS` | true, action `kl.ime.oh` + LAUNCHER | Muncul sebagai ikon launcher tambahan. |
| `kl.ime.oh.VO` (voice) | true, action `kl.ime.oh` + LAUNCHER | Bisa diluncurkan aplikasi lain; lihat §5.6. |
| `kl.ime.oh.SP` (ukuran/warna) | true, action `kl.ime.oh.sp` | Mengasumsikan state IME sudah hidup; lihat §6.3. |
| `kl.ime.oh.IESet` (impor/ekspor) | true, BROWSABLE http/https + skema `okeyboard` + EDIT `content://*/*` | Permukaan serangan terbesar; lihat §5.3. |
| `kl.ime.oh.IEAT`, `IEUD`, `IENW` | true + LAUNCHER | Editor auto-text/user-dict/notes; ikon launcher tambahan. |
| `kl.ime.oh.SA` (pengaturan lama) | **false** | Satu-satunya yang tidak diekspor — padahal ini `settingsActivity` resmi IME. |

Tidak ada satu pun activity dengan `android:permission`. Semua yang exported bisa dipanggil aplikasi lain.

### 3.3 `<queries>` raksasa

Manifest memuat **349 entri `<package>`** di `<queries>` (341 unik; 7 duplikat: `klye.plugin.al`, `.ha`, `.ks`, `.lu`, `.sd`, `.tg`, `.ug`), hampir semuanya plugin bahasa `klye.plugin.*`, plus `com.google.android.googlequicksearchbox`, `klye.usertext`, `klye.hanwriting`, dan intent `WEB_SEARCH`. Ini warisan ekosistem plugin Multiling. Dampaknya: manifest biner membengkak jadi 50.916 byte (8,5 KB terkompresi) dan daftar plugin sulit dirawat. Secara fungsi tidak berbahaya, tetapi duplikat menunjukkan daftar ini tidak pernah dibersihkan.

### 3.4 `ime_method.xml`

```xml
<input-method
    android:isDefault="true"
    android:settingsActivity="kl.ime.oh.SA"
    android:supportsInlineSuggestions="true"/>
```

Temuan:

- **Tidak ada `<subtype>` sama sekali.** Akibatnya keyboard tidak muncul sebagai pilihan bahasa di pengaturan sistem, pergantian bahasa lewat sistem (mis. tombol globe sistem / `switchToNextInputMethod` berbasis subtype) tidak punya data, dan aplikasi lain tidak bisa mengetahui bahasa aktif. Semua pergantian bahasa terjadi internal.
- `supportsInlineSuggestions="true"` dan memang ada implementasi `onCreateInlineSuggestionsRequest`/`onInlineSuggestionsResponse` di `I.java` → `ModernKit` (autofill inline, maks 6 saran). Namun secara default fitur ini mati (`modern_keep_open_autofill=false` → request mengembalikan `null`). Jadi deklarasi dan perilaku default tidak sepenuhnya selaras; tidak fatal.
- `isDefault="true"` tidak berpengaruh banyak untuk IME pihak ketiga.

### 3.5 Signing

- Skema v1 (JAR), v2, dan v3 semuanya ada.
- Sertifikat self-signed: CN=`720ERG`, OU=`Modified`, berlaku 2023-06-04 s.d. tahun 5044, RSA, SHA-256withRSA.
- SHA-256 fingerprint: `9E:B9:2B:9D:DD:AC:96:96:18:B7:1D:C0:87:9A:CA:49:83:A0:99:A8:92:06:AB:3A:C8:67:F8:EF:A9:25:8F:B0`
- Berkas `ANTISPLIT_BY_APKTOOL_M.txt` menunjukkan APK ini **dirakit dari APKS memakai Apktool M**, bukan hasil build Gradle langsung. Itu menjelaskan beberapa keanehan alignment/resource di bawah, dan berarti pipeline rilis saat ini manual dan rapuh: tidak ada jaminan `zipalign`/signing konsisten antar-rilis, dan update di atas instalasi lama hanya bisa bila sertifikat yang sama dipakai terus. Kehilangan keystore = pengguna harus uninstall (kehilangan semua pengaturan/riwayat) untuk update.

---

## 4. Arsitektur hasil decompile

Tiga paket, tanpa library pihak ketiga yang terdeteksi (tidak ada AndroidX/Kotlin/OkHttp; UI murni framework + canvas):

| Paket | Class | Baris Java hasil decompile | Peran |
|---|---:|---:|---|
| `kl.ime.oh` | 149 | ±36.851 | Inti warisan Multiling O Keyboard, terobfuskasi |
| `kl.ime.go` | 222 (sebagian besar lambda sintetis) | ±12.819 | Lapisan baru G'Okeyboard, nama terbaca |
| `kl.ime.voice` | 5 | ±175 | Trigger voice IME warisan AOSP |

Class terbesar:

- `kl.ime.oh.Zh` — 8.257 baris (mesin bahasa Tionghoa; sebagian besar data tabel)
- `kl.ime.go.GOKSettingsUI` — 7.660 baris, 287 method (seluruh UI pengaturan modern dalam satu class)
- `kl.ime.oh.L` — 3.994 baris, 150 method, 201 field (layout/bahasa; `L$XK` 98 method, `L$K1` 168 field)
- `kl.ime.oh.K` — 3.762 baris, 193 method, 145 field (render & logika tombol)
- `kl.ime.go.ModernKit` — 3.094 baris, 129 method (tema, clipboard, log, autofill, impor/ekspor)
- `kl.ime.oh.I` — 3.087 baris, 142 method, 103 field (IME service)
- `kl.ime.oh.X` — 373 field (konstanta kode bahasa/layout)

Pola arsitektur yang menjadi akar banyak masalah:

1. **State global statis di `M`** (`M.i` = IME service, `M.k`, `M.v`, `M.l`, `M.lc`, `M.sg`, `M.dm`, …). Activity dan fitur baru mengaksesnya langsung tanpa cek null di banyak tempat. Urutan inisialisasi menjadi kritis: membuka activity pengaturan sebelum IME service pernah hidup adalah jalur crash klasik (sebagian tertangkap `catch (Throwable)`, sebagian tidak).
2. **348 blok `catch (Throwable)`** (135 di `oh`, 213 di `go`) dan 29 `printStackTrace()`. Error hampir tidak pernah sampai ke pengguna atau log yang terstruktur; fitur gagal diam-diam. Ini membuat bug sulit dilaporkan dan sulit didiagnosis — termasuk oleh pengembang sendiri.
3. **75 panggilan `SharedPreferences.Editor.commit()`** (sinkron, menulis disk di thread pemanggil) vs hanya 4 `apply()`. Di jalur ketik/pengaturan ini sumber jank.
4. **Pengaturan adalah "database" utama**: `prefs.xml` 41.700 byte, 203 kunci, 188 preference (116 `EditTextPreference`, 64 `CheckBoxPreference`, 8 `ListPreference`), 21 kunci duplikat di file yang sama. Nilai disimpan sebagai string untuk banyak angka (`TE.rt`, `UD.sz`, …) sehingga parsing berulang dan rawan `NumberFormatException` bila file impor rusak.
5. **Format impor/ekspor teks rapuh** `OK_Settings_Begin … __kunci::nilai::T … OK_Settings_End` dipakai untuk default, backup, tema, dan deep-link. Tidak ada versi format, checksum, atau allowlist.

---

## 5. Keamanan & privasi (temuan terpenting)

### 5.1 [P0] Riwayat clipboard permanen, tanpa batas, teks polos, rangkap dua

Bukti (`ModernKit.java`, `CM.java`, `ClipboardFilePage.java`):

- Default hasil inisialisasi: `modern_cb_unlimited=true`, `modern_cb_keep_permanent=true`, `modern_cb_limit=500` (dari `DefaultSettings`; fallback kode 100). Jadi secara default riwayat **tidak dibatasi jumlahnya**.
- Setiap perubahan clipboard utama ditangkap listener `CM` → `ModernKit.onClipboardUpdated()` dan disimpan lewat `persistClipboardList()` ke **dua tempat**:
  1. `SharedPreferences` terpisah `greo_clipboard_store`, kunci `modern_clipboard_history_v1`, sebagai JSON array teks polos (`commit()` sinkron setiap salinan).
  2. File `clipboard.txt` di `getExternalFilesDir(null)` (folder `Android/data/go.okeyboard.alpha/files/`), teks polos, lewat `writeClipboardTxtPreserving()`.
- **Tidak ada pemeriksaan `ClipDescription.EXTRA_IS_SENSITIVE`** (flag Android 13 untuk kata sandi/OTP dari password manager) — grep untuk `IS_SENSITIVE`/`ClipDescription` nihil. Kata sandi yang disalin akan ikut tersimpan permanen.
- **"Bersihkan riwayat" tidak menghapus file pada konfigurasi default.** `clearClipboardHistory()` menghapus kunci SharedPreferences, tetapi hanya mengosongkan `clipboard.txt` bila `!isKeepPermanentClipboard()`. Karena default-nya permanen, file tetap utuh; `writeClipboardTxtPreserving()` bahkan **menggabungkan kembali** isi file lama setiap penyimpanan berikutnya. Hasilnya riwayat yang sudah "dihapus" muncul lagi setelah IME restart (`initClipboard()` membaca file bila SharedPreferences kosong).
- `allowBackup="true"` tanpa aturan eksklusi berarti SharedPreferences (termasuk riwayat clipboard dan seluruh pengaturan) ikut Auto Backup / transfer perangkat. File di external files dir juga mudah diakses lewat USB/file manager.
- Opsi `modern_save_clip_to_ud` (default false) bila dinyalakan menyalin isi clipboard ke user dictionary sistem — memperluas penyebaran data sensitif ke provider bersama.

Dampak: siapa pun yang memegang perangkat tak terkunci, backup, atau folder `Android/data` bisa membaca seluruh riwayat salinan pengguna tanpa batas waktu. Untuk keyboard, ini risiko privasi nomor satu.

Saran: default batasi (mis. 20 item / 1 jam), jangan simpan clip sensitif, simpan hanya di penyimpanan internal terenkripsi (atau tidak sama sekali), satu sumber kebenaran, dan pastikan "hapus" benar-benar menghapus semua salinan. Eksklusi dari backup.

### 5.2 [P0] Memuat & menjalankan kode aplikasi lain tanpa verifikasi tanda tangan

Bukti (`H.java:812-818`, fitur handwriting):

```java
if (getPackageManager().getPackageInfo("klye.hanwriting", 0).versionCode < 19) return false;
Class<?> c = M.i.createPackageContext("klye.hanwriting", 3)   // INCLUDE_CODE | IGNORE_SECURITY
        .getClassLoader().loadClass("klye.hanwriting.M");
// lalu getMethod("predict"/"recognize"/"convert"/...) dan invoke reflektif
```

Satu-satunya pemeriksaan adalah `versionCode >= 19`. Tidak ada pemeriksaan sertifikat penandatangan plugin. Bila plugin asli belum terpasang, aplikasi jahat yang mengambil nama paket `klye.hanwriting` (mis. dari APK sideload) akan kodenya dimuat **di dalam proses IME** saat fitur handwriting dipakai — dengan akses penuh ke ketikan, clipboard, dan pengaturan keyboard.

Hal serupa dalam skala lebih kecil: kamus biner plugin bahasa (`klye.plugin.*`) dibaca sebagai raw resource dari paket lain (`createPackageContext(..., 0)` di `I.cpc()`, lalu `Suggest`/`BinaryDictionary`) dan diumpankan ke parser native C++. Data plugin yang rusak/jahat adalah input tak tepercaya ke kode native (lihat §6.4).

Saran: verifikasi fingerprint sertifikat plugin terhadap daftar tepercaya sebelum `INCLUDE_CODE`, atau lebih baik hilangkan pemuatan kode eksternal; untuk kamus, validasi format/ukuran sebelum masuk native.

### 5.3 [P0] Impor pengaturan dari deep-link/URI tanpa konfirmasi & tanpa allowlist

Bukti (`IESet.java`, manifest):

- `IESet` exported dengan intent-filter BROWSABLE untuk skema `okeyboard://` (host apa pun), `http/https://ok-layout.appspot.com` dan `okbdtheme.appspot.com`, serta `EDIT content://… */*` untuk host Google Docs legacy.
- Jalur `content://` dengan tipe `text/*` memanggil `imc(uri)` yang **langsung mengimpor** file `OK_Settings_Begin…` ke `SharedPreferences` default tanpa dialog konfirmasi. Parser `pi()` menerima kunci apa pun (tidak ada allowlist), tipe B/F/I/L/S/X.
- Jalur deep-link tema/layout: bila karakter ke-4 scheme-specific-part adalah `'S'` memang ada dialog konfirmasi sebelum `parse()`, tetapi layout diteruskan ke `M.l.pcd(...)`. Dan `str.charAt(3)` dipanggil **tanpa cek panjang** — URI pendek seperti `okeyboard:x` akan melempar `StringIndexOutOfBoundsException` di luar try-catch (crash activity, mudah dipicu dari browser).
- Ekspor pengaturan (`stg()`) mengeluarkan hampir semua kunci default kecuali yang mengandung `Sy1`/`kmj`. Bila riwayat clipboard versi lama masih berada di SharedPreferences default (sebelum migrasi ke `greo_clipboard_store`), kunci `modern_clipboard_history_v1` ikut terekspos dalam teks ekspor yang dibagikan pengguna.

Dampak: aplikasi lain (atau halaman web yang memicu intent) berpotensi menimpa pengaturan keyboard — termasuk layout/makro `[APP:…]`/`[MC:…]` yang kemudian dieksekusi saat tombol ditekan — tanpa persetujuan eksplisit. Ini rantai serangan yang nyata: impor layout jahat → tombol makro meluncurkan aplikasi/intent pilihan penyerang.

Saran: wajibkan konfirmasi dengan ringkasan perubahan untuk semua jalur impor, allowlist kunci + validasi tipe/rentang, tolak skema/host tak dikenal, dan perbaiki cek panjang URI.

### 5.4 [P1] Kata sandi & mode incognito tidak sepenuhnya dihormati

Bukti (`I.osi(EditorInfo)`, hasil decompile sebagian):

- Variasi password teks (`0x80` password, `0x90` visible password, `0xE0` web password) terdeteksi dan mematikan prediksi/autocorrect/saran (`ap/ps/sc=false`). Ini bagus.
- Tetapi **tidak ada pemeriksaan `IME_FLAG_NO_PERSONALIZED_LEARNING`** (`imeOptions & 0x01000000`) di seluruh kode — grep nihil. Aplikasi yang meminta "jangan belajar dari ketikan ini" (mode incognito browser, dsb.) tidak dihormati; kata tetap bisa masuk user dictionary/pembelajaran.
- Password numerik (kelas number + variasi password) hanya masuk mode angka (`nm=true, sc=false`) tanpa menandai `pw`, sehingga jalur pembelajaran lain yang bergantung pada `pw` tidak ikut mati. Perlu uji runtime untuk memastikan kata/PIN tidak dipelajari.
- Cabang `pwp` (izinkan prediksi di password) adalah kode mati: field selalu `false` dan tidak pernah diset di mana pun.
- Clipboard tetap merekam salinan dari field password (lihat 5.1), dan log error menyertakan dua karakter terakhir yang diketik (`pc`/`ppc` di `M.err()`) ke dalam notifikasi/email laporan bug — kecil, tetapi untuk keyboard sebaiknya nol.

### 5.5 [P1] Logging selalu aktif & file log di penyimpanan eksternal aplikasi

Bukti (`ModernKit.writeLogLine()`, `GOKSettingsUI.shouldRecordLog()`, `M.l()`):

- `logs.txt` di external files dir, rotasi pada 512 KB (simpan ekor 256 KB). Default `DefaultSettings` menyetel `modern_log_crash_only=true`, tetapi fallback kode bila kunci hilang adalah mencatat **semua** event; dan `sLogCrashOnly` di-cache statis sehingga mengubah pengaturan mungkin tidak langsung berlaku.
- Penulisan log **sinkron di thread pemanggil** (termasuk jalur IME) — membuka/menulis/menutup file setiap event; versi async (`runAsyncLog`) ada tetapi tidak dipakai jalur utama.
- `M.d = true` statis: `M.l(String)` selalu `Log.v("OKbd", …)` ke logcat. Isinya saat ini terbatas (panjang nama paket plugin, dsb.), tetapi pola ini berbahaya bila nanti ada yang me-log ketikan.
- Crash handler global (`ModernKit.installCrashHandler`) menulis stack trace ke `logs.txt` lalu meneruskan ke handler bawaan — perilaku benar. Namun `GOKSettingsUI.exportCrashLogToDownloads()` (menulis crash log ke folder Downloads publik) ternyata **tidak dipanggil dari mana pun** (kode mati), dan ekspor log manual ke Downloads memang disediakan — pengguna perlu diperingatkan isi log sebelum membagikan.

### 5.6 [P1] Activity exported yang bisa disalahgunakan / crash dari luar

- `VO` (voice): aplikasi lain bisa meluncurkannya untuk memicu pengenal suara. `calling_package` diisi nama paket class (`kl.ime.oh`), bukan package aplikasi — salah, bisa membuat layanan suara menolak/misatribusi. `onActivityResult` mengasumsikan `getStringArrayListExtra` non-null bila extra ada; daftar kosong kemudian menyebabkan `VO.r[0]` di `I.onStartInputView()` melempar `ArrayIndexOutOfBoundsException`, dan `this.pn.indexOf(VO.pn)` bisa NPE bila `pn` null — keduanya **di luar** try-catch.
- `SP`: mengakses `M.v`, `M.k`, `M.dm`, `M.i` tanpa jaminan IME sudah hidup. `onCreate` menangkap Throwable lalu `finish()`, tetapi `onPause()` tetap memanggil `M.v.ss()` tanpa cek null → crash susulan.
- `BQS`/`IEAT`/`IEUD`/`IENW` muncul sebagai ikon launcher terpisah (kategori LAUNCHER) — membingungkan pengguna dan memperluas permukaan serangan tanpa manfaat.
- Broadcast implicit `kl.ime.oh.STATE` (`I.bc()`, "on"/"off") dikirim ke semua aplikasi setiap keyboard tampil/sembunyi: membocorkan pola penggunaan, dan penerima di plugin tidak bisa membedakan pengirim asli vs spoof. Gunakan broadcast eksplisit/berizin atau hapus.

### 5.7 Hal yang sudah benar

- Tanpa izin INTERNET dan tanpa kode jaringan: tidak ada jalur eksfiltrasi bawaan. URL yang ada hanya dibuka sebagai intent ke browser (Google Search, Translate, blogspot manual/privacy, layout editor) — perlu dicatat pencarian/terjemahan mengirim teks terpilih ke Google **atas tindakan pengguna**, dan beberapa URL lama masih `http://` (hanwriting.blogspot.com, ok-layout.appspot.com) yang akan di-upgrade browser atau gagal di sebagian perangkat.
- IME service dilindungi `BIND_INPUT_METHOD`.
- `PendingIntent` notifikasi memakai `FLAG_IMMUTABLE` (67108864).
- Tidak ditemukan kredensial/API key tertanam; string "password/token" yang muncul adalah nama API/field biasa.
- Query user dictionary memakai selection args (bukan konkatenasi SQL); tidak ada `rawQuery`/`execSQL`.

---

## 6. Cacat & risiko error (crash/kerusakan data)

### 6.1 [P0] Native library hanya arm64 + `System.exit(0)`

`BinaryDictionary` static initializer:

```java
try { System.loadLibrary("jni_ime"); }
catch (UnsatisfiedLinkError e) { M.l(e); System.exit(0); }
```

APK hanya membawa `lib/arm64-v8a`. Di perangkat armeabi-v7a, x86/x86_64 (emulator, Chromebook), atau bila `.so` gagal dimuat karena alignment (6.2), proses IME **keluar diam-diam** begitu class kamus disentuh. Pengguna melihat keyboard hilang tanpa pesan; sistem bisa berulang kali me-restart IME.

Saran: sediakan `armeabi-v7a` (dan x86_64 untuk emulator) atau fallback Java murni; jangan pernah `System.exit` dari library — nonaktifkan fitur kamus dan beri tahu pengguna.

### 6.2 [P0/P1] Alignment 16 KB & `extractNativeLibs=false`

- Segment LOAD ELF `libjni_ime.so` ter-align `0x10000` (64 KB) — baik.
- Tetapi offset data `.so` di dalam ZIP adalah 12.288 (kelipatan 4 KB, **bukan** 16 KB). Dengan `extractNativeLibs=false`, Android memetakan `.so` langsung dari APK; di perangkat page-size 16 KB (Android 15+) library yang tidak ter-align 16 KB di ZIP dapat gagal dimuat. Ini ciri khas APK hasil rakitan apktool tanpa `zipalign -P 16`.
- `resources.arsc` tidak terkompresi tetapi offsetnya tidak ter-align (mod 4096 = 3188) — kehilangan manfaat mmap, performa baca resource lebih buruk, dan tanda pipeline build tidak standar.

Saran: build dengan Gradle/aapt2 + `zipalign` modern, verifikasi dengan `zipalign -c -P 16 -v 4`.

### 6.3 [P1] Lifecycle IME & urutan inisialisasi

- `I.onDestroy()`: `unregisterReceiver(mReceiver)` dan `S.s.s()` tanpa try/cek null. Bila `onCreate()` gagal sebelum `registerReceiver` (mis. exception di inisialisasi layout/kamus), `onDestroy` melempar `IllegalArgumentException`/NPE dan menutupi error asli.
- Sensor shake (`I.ss1()`, accelerometer) hanya dilepas lewat `shk(0)`, **tidak di `onDestroy`** — listener bisa hidup melewati service, boros baterai. Rumus shake hanya memakai sumbu X/Y (`sqrt(x²+y²)`) sehingga guncangan arah Z tidak terdeteksi dengan benar; `sensorEvent.values[1]` diasumsikan ada.
- `I.onStartInputView()`: bagian akhir (hasil voice) di luar try-catch (lihat 5.6).
- `I.gxt()`/`gst()` memakai `this.ic` tanpa cek null; `rctd()` memanggil `textBeforeCursor.length()` tanpa cek null. `InputConnection` memang bisa null/sudah mati saat berpindah aplikasi — jalur crash yang realistis, sebagian tertangkap pemanggil, sebagian tidak.
- Activity pengaturan mengasumsikan `M.i/M.v/M.k/M.dm` sudah terisi (lihat `SP` di 5.6). `SA.onDestroy()` meng-unregister listener dari `getPreferenceManager().getSharedPreferences()` tanpa cek; `SA.ss()` mengakses `M.jb() ? E.e1.length : 9` dan seterusnya dengan asumsi state global siap.
- `GOKSettingsUI.sCachedHomeAct`/`sCachedHomeRoot` adalah referensi statis ke Activity/View — kebocoran memori Activity pengaturan (beserta seluruh hierarki view) selama proses hidup. `WeakHashMap` untuk stack sudah benar, cache ini tidak.

### 6.4 [P1] Kamus biner & parser native

Bukti `BinaryDictionary.java`:

- `loadDictionary()` memakai `InputStream.available()` sebagai ukuran pasti dan **satu kali** `Channel.read()` — keduanya tidak menjamin seluruh isi terbaca. Bila bacaan parsial, `mDictLength` tetap 0 tetapi buffer setengah terisi tetap dipakai `getWords()` (hanya cek null) dan diumpankan ke native → saran kacau atau crash native.
- Buffer direct dipakai bersama secara statis (`sbuf` di `alc()`): instans kamus kedua menimpa buffer instans pertama (aliasing). Dua kamus aktif bersamaan bisa saling merusak.
- `getWords(String[], …)`: kata >88 char meluber dari `int[88]`; loop hasil native tidak membatasi `suggestionsNative <= MAX_WORDS (80)` sebelum mengakses `mFrequencies[i]`, dan varian kedua memindai `mOutputChars` tanpa cek batas — bergantung penuh pada native untuk tidak mengembalikan nilai di luar kontrak. Dengan data plugin tak tepercaya (5.2), ini permukaan crash native yang nyata.
- `finalize()` di-override (deprecated, tidak andal) dan `close()` bawaan kosong — buffer direct tidak pernah dibebaskan eksplisit.
- `getFreq("")` mengakses `charArray[0]`; tertangkap `catch (Throwable)` sehingga hanya mengembalikan -1 — contoh pola "crash yang ditelan".

### 6.5 [P1] Impor user dictionary menghapus dulu, baru memvalidasi

`UserDictionary.imp()`: `contentResolver.delete(Words.CONTENT_URI, null, null)` menghapus **seluruh** user dictionary sistem, lalu memasukkan baris satu per satu tanpa transaksi/batch. File impor yang rusak di tengah jalan meninggalkan kamus kosong/separuh. Frekuensi dimasukkan sebagai String. Pola yang sama berisiko pada reset pengaturan: `resetAllToDefaults()` meng-`clear()` semua preference dulu, baru mengimpor `settings.txt`/`DefaultSettings`; kegagalan impor meninggalkan keadaan setengah kosong (walau ada fallback).

`loadDictionaryAsync()` namanya async tetapi sebenarnya query `ContentResolver` sinkron di thread pemanggil, dan dipanggil ulang setiap `addWord()` — query + bangun ulang kamus di main thread setiap kata dipelajari.

### 6.6 [P1] Notifikasi yang tidak akan pernah muncul

`M.noti1()` memakai `Notification.Builder(context)` tanpa `NotificationChannel` (wajib sejak API 26 untuk target ≥26), tanpa izin `POST_NOTIFICATIONS` (API 33+), `setOngoing(true)`, dan `cancel(1)` padahal `notify(11, …)`. Akibatnya notifikasi "Updated!" dan laporan error tidak tampil di Android modern — mekanisme umpan balik bug utama aplikasi ini praktis mati, sementara pengguna tidak tahu.

### 6.7 [P2] Cacat-cacat kecil yang terverifikasi

- Label aplikasi `G'Okeyboard   ` dengan spasi ekor; nama file crash log mengandung apostrof.
- `IE.fn()`: `SimpleDateFormat("YYYYMMDD")` — `YYYY` adalah week-year, `DD` adalah hari-dalam-tahun; nama file ekspor salah di sekitar pergantian tahun dan tidak seperti yang dimaksud (`yyyyMMdd`).
- `IE.onSave()`: membuat `Thread` lalu memanggil `run()` (bukan `start()`) — pekerjaan "background" berjalan di main thread; `IE.onPause()` kemudian `join()` thread yang mungkin tidak pernah start dengan benar. Pola serupa: `H`/`IE` thread manual tanpa executor.
- `ExpandableDictionary.LoadDictionaryTask extends AsyncTask` (deprecated sejak API 30) dan `Thread.sleep` di jalur kamus/IME (`I.slp()`).
- `M.trans()` membangun URL Translate dengan hanya meng-encode `?` dan newline — teks dengan `&`, `#`, `+` akan rusak/berubah makna. `M.le()` mengirim layout ke `http://ok-layout.appspot.com/le.html?…` (cleartext di browser).
- `V.set(int[])` mengasumsikan array tema panjangnya ≥ `co.length`; tema dari impor yang pendek → `ArrayIndexOutOfBounds`.
- `CM.g(i)` tidak menolak indeks negatif dan mengasumsikan `getItemAt(0)` ada.
- `BQS.dsz()` membaca `/system/etc/okeyboard` (sisa varian OEM), parsing `split[1]` tanpa cek — tertangkap Throwable, tetapi menunjukkan kode mati OEM masih dibawa.
- `DefaultSettings` adalah dump pengaturan pribadi pengembang: ukuran layar 1080×1599/2352, `ver::243` (lebih besar dari versionCode 193 sehingga notifikasi update tidak pernah terpicu), `lc::in,,,,…`, emoji/layout personal. Di perangkat lain ukuran awal keyboard bisa salah sampai dihitung ulang, dan reset-to-default mengembalikan selera pengembang, bukan default netral.
- `bg.xml` mengandung elemen `<border>` yang bukan anak sah `<shape>` (yang sah: corners/gradient/padding/size/solid/stroke) — diabaikan runtime, tanda resource tidak divalidasi aapt2.
- Ikon hanya PNG per-density, tanpa adaptive icon (`mipmap-anydpi` + foreground/background) dan tanpa `roundIcon`; di launcher modern ikon akan di-letterbox/diskala. `theme1.png`/`theme2.png` hanya ada di xxhdpi dan tampaknya tidak dirujuk kode (hanya `R.java`) — 52 KB beban mati.
- Hanya satu locale resource (`values/`), tanpa `values-in/` dsb.; banyak teks hardcoded bahasa Inggris/Tionghoa/Jepang di `prefs.xml` dan kode. Untuk pengguna Indonesia, pengaturan campuran bahasa ini terasa belum selesai.

---

## 7. Kompatibilitas Android modern

| Isu | Status | Dampak |
|---|---|---|
| targetSdk 34, compileSdk 36 | Tertinggal | Tidak memenuhi syarat target API Play untuk rilis baru (35 pada 2025, 36 pada 2026); perilaku kompatibilitas lama dipertahankan sistem. |
| Edge-to-edge (enforced target 35) | Tidak ada penanganan `WindowInsets` untuk activity; hanya `WindowInsetsController` untuk warna nav bar IME (`ImeNavColor`) | Saat target dinaikkan, konten pengaturan bisa tertutup status/navigation bar; keyboard perlu cek inset bawah (gesture bar) — saat ini ada hack `SDK_INT >= 35 ? 30 : 0` di `V.java:442` yang rapuh. |
| Predictive back (default target 36) | Masih `onBackPressed()` di `M`/`SP`/`SA`, tanpa `OnBackInvokedCallback` | Animasi/gesture back prediktif tidak bekerja; back di pengaturan bisa berperilaku beda. |
| Page size 16 KB | ELF align OK, ZIP align tidak | Lihat 6.2. |
| Arsitektur | arm64 saja | Lihat 6.1. |
| Receiver dinamis | `RINGER_MODE_CHANGED` & `CONNECTIVITY_CHANGE` tanpa flag exported | Keduanya broadcast sistem yang dikecualikan dari kewajiban flag Android 13/14, jadi kemungkinan besar aman; tetap sebaiknya eksplisit `RECEIVER_NOT_EXPORTED` bila API mengizinkan. `CONNECTIVITY_CHANGE` sendiri sudah tidak dikirim ke receiver manifest dan `getActiveNetworkInfo()` deprecated — logika voice trigger warisan ini perlu ditinjau. |
| API deprecated | `android.preference.*` (125 rujukan), `android.text.ClipboardManager`, `PreferenceActivity`, `AsyncTask`, `getDefaultDisplay().getSize()`, `setBackgroundDrawable`, `WallpaperManager.getDrawable()`, `finalize()` | Masih jalan, tetapi tanpa perbaikan bug/aksesibilitas dari AndroidX; `getDrawable()` wallpaper tanpa izin terkait bisa mengembalikan null/gagal di Android baru (tertangkap Throwable, fitur diam-diam mati). |
| Autofill inline | Diimplementasikan, default mati | Perlu uji dengan password manager; pastikan bar autofill tidak menutupi saran kata. |
| `largeHeap=true` | Tidak perlu untuk keyboard 600 KB | Menambah jejak memori, menutupi kebocoran; sebaiknya dicabut setelah profiling. |
| Backup | `allowBackup=true` tanpa aturan | Lihat 5.1; tambahkan `dataExtractionRules` yang mengecualikan clipboard/log. |

---

## 8. Performa, ukuran, UX & aksesibilitas

Performa/ukuran:

- Ukuran APK 612 KB sangat baik. Beban terbesar `classes.dex` (430 KB terkompresi). Tidak ada multidex, tidak ada library besar.
- Titik panas yang teridentifikasi statis: `commit()` sinkron di mana-mana (75×), penulisan `logs.txt` sinkron per event, `persistClipboardList()` menulis ulang **seluruh** riwayat (JSON + file) setiap salinan baru — dengan riwayat tanpa batas ini O(n) per salinan dan akan melambat nyata setelah ribuan item. `initClipboard()` memuat semuanya ke memori sebagai `LinkedList<ClipData>`.
- Query user dictionary sinkron berulang (6.5), parsing pengaturan string→angka berulang, dan render keyboard canvas kustom (`K`/`V`/`C`) yang menggambar ulang lewat `invalidate()` luas (`M.v.iv()` dipanggil dari banyak jalur). Tanpa profiling runtime tidak bisa diklaim ada jank tertentu, tetapi pola-pola ini kandidat pertama.
- `GOKSettingsUI` 7.660 baris membangun UI secara programatik dan memindai/menata ulang hierarki preference (`replaceNativeSwitches…`, `restyleFlatRows…`) — rawan lambat dan rapuh terhadap perubahan struktur `prefs.xml`.

UX/aksesibilitas:

- **Nol `contentDescription`, nol API aksesibilitas** di seluruh layout dan kode. Keyboard canvas kustom tanpa `AccessibilityNodeInfo` per tombol praktis tidak bisa dipakai TalkBack. Ini kekurangan terbesar dari sisi inklusi.
- Target sentuh, kontras tema, dan dukungan font besar tidak bisa diverifikasi statis; tema warna disimpan sebagai 19 integer mentah (`V.co0..18`) tanpa jaminan kontras.
- Banyak ikon launcher tambahan (BQS/VO/IEAT/IEUD/IENW) membingungkan.
- Pengaturan sangat dalam (203 kunci) dengan campuran bahasa; pengguna awam mudah tersesat. Lapisan UI modern membantu, tetapi struktur informasinya masih warisan.
- Tidak ada subtype bahasa (§3.4) membuat integrasi dengan pengaturan bahasa sistem buruk.

Ide fitur yang selaras dengan kekuatan aplikasi (offline, ringan, dapat disesuaikan):

1. Mode privasi eksplisit: indikator "tidak belajar" saat field password/incognito, riwayat clipboard opt-in dengan auto-hapus.
2. Subtype bahasa resmi + dukungan `switchToNextInputMethod` agar tombol globe sistem bekerja.
3. Aksesibilitas dasar: node per tombol, label, dan mode kontras tinggi.
4. Ekspor/impor terenkripsi (kata sandi pengguna) dengan pratinjau perubahan.
5. Tema adaptif Material You yang sudah dirintis (`resolveMaterialYouColors`) dijadikan default yang rapi, bukan lapisan di atas 19 warna mentah.
6. Kamus bahasa Indonesia bawaan yang layak (saat ini bergantung plugin eksternal), tetap offline.

---

## 9. Kualitas kode & pemeliharaan

- Inti terobfuskasi tanpa peta nama (mapping) yang disertakan: setiap revisi harus menebak makna `I/K/L/V/M/C/W/S`. Ini risiko pemeliharaan terbesar. Langkah pertama revisi menyeluruh seharusnya **membangun ulang dari source** (bila masih ada) atau membuat kamus nama hasil reverse-engineering dan mengunci perilaku dengan tes karakterisasi sebelum refactor.
- Class raksasa (`GOKSettingsUI` 287 method, `K` 193, `L` 150, `I` 142, `ModernKit` 129) dan field publik di mana-mana membuat perubahan kecil berdampak luas.
- Kode mati terdeteksi: `exportCrashLogToDownloads()` tak terpanggil, cabang `pwp`, `theme1/theme2.png`, pembacaan `/system/etc/okeyboard`, flag `bf1..bf8/benQ` di `M`, `test()` pengenal suara di `M`, `Old.java` shim kompatibilitas yang sebagian besar sudah tidak relevan untuk minSdk 21.
- Tidak ada tanda pengujian otomatis, lint, atau CI di dalam APK (wajar), tetapi pipeline Apktool M manual menunjukkan rilis belum terotomasi.
- Lisensi/atribusi: aplikasi jelas turunan Multiling O Keyboard (`kl.ime.oh`, plugin `klye.*`, tautan hanwriting, email pengembang lama di `M.em()`). Bila akan didistribusikan lebih luas, pastikan hak pakai/modifikasi dan atribusi beres, dan ganti alamat laporan bug ke pengembang saat ini — saat ini laporan error (bila notifikasi bekerja) terkirim ke `honsohanwriting@gmail.com`, bukan ke Greo.

---

## 10. Rekomendasi prioritas

### P0 — perbaiki sebelum rilis berikutnya

| # | Tindakan | Dampak | Usaha |
|---|---|---|---|
| P0-1 | Clipboard: batasi default (mis. maks 20, auto-hapus), hormati flag sensitif, simpan internal saja (satu tempat), "hapus" menghapus semua salinan, kecualikan dari backup | Menutup risiko privasi terbesar | Sedang |
| P0-2 | Verifikasi sertifikat plugin handwriting sebelum memuat kode; validasi data kamus plugin sebelum native | Menutup jalur keylogging lewat plugin palsu | Sedang |
| P0-3 | Impor pengaturan/layout: konfirmasi + allowlist + validasi; perbaiki crash `charAt(3)`; batasi deep-link | Menutup penimpaan pengaturan dari luar | Sedang |
| P0-4 | Native: tambah armeabi-v7a/x86_64 atau fallback Java; hapus `System.exit(0)`; zipalign 16 KB | Keyboard tidak mati diam-diam di perangkat lain/16 KB | Kecil–Sedang |
| P0-5 | Hormati `IME_FLAG_NO_PERSONALIZED_LEARNING` + password numerik; jangan rekam clipboard dari field sensitif | Kepercayaan dasar keyboard | Kecil |

### P1 — revisi menyeluruh tahap pertama

| # | Tindakan | Dampak | Usaha |
|---|---|---|---|
| P1-1 | Naikkan targetSdk ke 35/36 bertahap: edge-to-edge + inset IME, predictive back, `POST_NOTIFICATIONS`/channel notifikasi | Kompatibilitas & kelayakan Play | Sedang |
| P1-2 | Tambahkan `<subtype>` bahasa; rapikan ikon launcher (satu saja), exported seperlunya | Integrasi sistem & kejelasan | Kecil |
| P1-3 | Perbaiki lifecycle: `onDestroy` aman, lepas sensor, cek null `InputConnection`/state global, hapus cache Activity statis | Mengurangi crash acak | Sedang |
| P1-4 | Kamus: baca stream sampai tuntas, buffer per instans, batasi hasil native, impor user-dict transaksional (validasi dulu, batch) | Stabilitas & anti kerusakan data | Sedang |
| P1-5 | Logging: default hanya error, async, internal storage, matikan `Log.v` produksi; perbaiki notifikasi error | Performa & privasi | Kecil |
| P1-6 | Ganti `commit()` → `apply()` di jalur panas; persist clipboard inkremental/terbatas | Jank berkurang | Kecil |
| P1-7 | Pipeline build resmi (Gradle, signing aman, zipalign, mapping R8 disimpan) menggantikan Apktool M manual | Rilis dapat diulang & aman | Sedang |

### P2 — kualitas & pertumbuhan

| # | Tindakan | Dampak | Usaha |
|---|---|---|---|
| P2-1 | Aksesibilitas TalkBack per tombol + label pengaturan | Inklusi | Besar |
| P2-2 | Lokalisasi Indonesia penuh, bersihkan `prefs.xml` (duplikat kunci), sederhanakan struktur pengaturan | UX | Sedang |
| P2-3 | Adaptive icon, hapus resource mati, perbaiki `bg.xml`, label tanpa spasi ekor | Polish | Kecil |
| P2-4 | Pecah class raksasa (`GOKSettingsUI`, `ModernKit`, `K`, `L`), kurangi `catch (Throwable)` membabi buta, tambah tes karakterisasi | Pemeliharaan jangka panjang | Besar |
| P2-5 | `DefaultSettings` netral per-perangkat (hitung ukuran dari display, bukan dump pribadi) | Pengalaman pertama di perangkat lain | Kecil |
| P2-6 | Cabut `largeHeap`, profiling memori/render, audit baterai sensor | Efisiensi | Sedang |

---

## 11. Usulan roadmap revisi menyeluruh

1. **Fase 0 — Kunci perilaku saat ini.** Simpan APK + mapping nama hasil audit ini; tulis daftar tes manual (ketik, saran, clipboard, tema, impor/ekspor, voice, handwriting, rotasi, split-screen) sebagai patokan regresi.
2. **Fase 1 — P0 keamanan/privasi** (clipboard, plugin, impor, native, incognito). Rilis kecil, fokus, mudah diverifikasi.
3. **Fase 2 — Fondasi build & kompatibilitas** (Gradle, targetSdk 35/36, alignment, subtype, notifikasi, lifecycle).
4. **Fase 3 — Performa & stabilitas** (apply(), logging async, kamus transaksional, profiling).
5. **Fase 4 — UX/aksesibilitas/lokalisasi** dan pembersihan kode mati.
6. **Fase 5 — Refactor bertahap** class raksasa dengan tes karakterisasi, bukan tulis ulang total sekaligus.

## 12. Checklist pengujian yang disarankan

- Pasang bersih di arm64, armeabi-v7a, emulator x86_64; perangkat/emulator page-size 16 KB.
- Salin kata sandi dari password manager → pastikan tidak masuk riwayat; hapus riwayat → restart IME/perangkat → pastikan tidak kembali.
- Buka deep-link `okeyboard:x`, `okeyboard://…` berisi pengaturan, dan file `.mok.txt` rusak → tidak crash, ada konfirmasi, tidak ada perubahan diam-diam.
- Pasang plugin `klye.hanwriting` palsu (sertifikat beda) → fitur menolak memuat.
- Ketik di field password teks/numerik dan mode incognito → tidak ada pembelajaran/saran dari kata itu.
- Rotasi, split-screen, foldable, gesture navigation, font besar, TalkBack.
- Impor user dictionary/settings rusak di tengah → data lama utuh.
- Tekan back prediktif, edge-to-edge di Android 15/16, autofill inline dengan password manager.
- Uji beban: riwayat clipboard ribuan item, kamus besar, ketik cepat lama (jank/baterai/panas).

---

*Catatan akhir: audit ini statis. Temuan P0 di atas cukup kuat dari bukti kode untuk ditindaklanjuti tanpa menunggu reproduksi, tetapi urutan perbaikan final sebaiknya dikonfirmasi dengan uji runtime pada perangkat target pengguna.*
