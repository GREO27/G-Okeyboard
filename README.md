# G'Okeyboard

Keyboard Android hasil pengembangan [Multiling O Keyboard](https://play.google.com/store/apps/details?id=kl.ime.oh). Layout dan
pengaturannya masih bisa diubah sebebas versi aslinya, tapi bagian
keamanan, privasi, dan kompatibilitas Android-nya sudah diperbarui.

Package: `go.okeyboard`

## Fitur

- Layout, tema, ukuran, dan perilaku tombol bisa dikustomisasi.
- Prediksi kata dan kamus pengguna, termasuk plugin kamus bahasa
  `klye.*`.
- Plugin handwriting resmi Honso untuk masukan tulisan tangan.
- Riwayat clipboard tidak menyimpan clip sensitif. Batas jumlah
  riwayat bisa dilonggarkan dari pengaturan kalau memang perlu.
- Di field password, saran kata mengikuti pengaturan aplikasi.
  Kata dari field password tidak pernah dipelajari.
- Subtype bahasa Indonesia terdaftar ke sistem.
- Target SDK 36, predictive back, tampil edge-to-edge.
- Tidak ada permission internet. Aplikasi ini tidak terhubung ke
  jaringan sama sekali.

## Isi repo

Repo ini berisi hasil bongkaran APK yang bisa langsung diedit dan
dibangun ulang:

| Folder / File | Isi |
|---|---|
| `smali/` | Seluruh kode aplikasi dalam format smali |
| `res/` | Resource: layout, tema, string, dan XML konfigurasi |
| `assets/` | Aset aplikasi |
| `lib/` | Library native (`arm64-v8a`) |
| `AndroidManifest.xml` | Manifest aplikasi |
| `apktool.yml` | Konfigurasi build apktool |
| `scripts/` | Script build lokal |
| `docs/` | Gambar dan dokumentasi tambahan |
| `backup/` | Arsip `.7z` APK unsigned tiap versi, untuk rollback |

Revisi dikerjakan dengan mengedit smali dan resource langsung, jadi
setiap perubahan kelihatan sebagai diff per file.

## Build

Perlu Java, [apktool](https://apktool.org/), plus `zipalign` dan
`apksigner` dari Android SDK Build Tools.

```bash
# Build APK unsigned
scripts/build.sh

# Build dan tandatangani dengan keystore rilis
scripts/build.sh /path/ke/release.keystore GREO27
```

Hasilnya masuk folder `dist/`. Password keystore ditanyakan
`apksigner` saat build dan tidak disimpan di mana pun.

## Versi

Versi sekarang **0.1.3h** (`versionCode` 209). Revisi satu jenis
memakai versi tambahan seperti 0.1.01 dengan `versionCode` tetap.

## Known bug

![Keyboard floating above empty space in Trainz](docs/bug-posisi-trainz.jpg)

In some apps, the keyboard sits too high in landscape, leaving
empty space below it (highlighted above). This bug cannot be
fixed and only happens in some apps. In other apps the keyboard
sits at the bottom of the screen as expected.

Workaround: use floatable mode in the affected apps. In floatable
mode the keyboard can be moved freely, so this positioning bug
does not occur.

## Rencana

- Lokalisasi Indonesia penuh.
- Aksesibilitas TalkBack.
- Profiling memori/render dan audit baterai sensor.
- Pipeline build Gradle resmi.

## Kredit

Terima kasih dan hormat sebesar-besarnya untuk **Honso**, pembuat
Multiling O Keyboard. Tanpa karya beliau, proyek ini tidak akan ada.
Semua kredit atas keyboard aslinya milik Honso.
