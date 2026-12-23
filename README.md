# G'Okeyboard

G'Okeyboard adalah aplikasi keyboard Android yang dikembangkan dari
Multiling O Keyboard. Proyek ini mempertahankan fleksibilitas dan
kemampuan kustomisasi Multiling O Keyboard, sambil memperbarui
keamanan, privasi, stabilitas, dan kompatibilitasnya dengan Android
modern.

Package: `go.okeyboard.prerelease`

## Fitur Utama

- Layout keyboard yang dapat dikustomisasi secara luas, termasuk
  tema, ukuran, dan perilaku tombol.
- Prediksi kata dan kamus pengguna, dengan dukungan plugin kamus
  bahasa `klye.*`.
- Plugin handwriting resmi Honso untuk masukan tulisan tangan.
- Riwayat clipboard dengan perlindungan privasi: clip sensitif
  tidak disimpan, dan opsi batas tak terbatas dapat diaktifkan
  sesuai kebutuhan.
- Mode password yang menghormati pengaturan pengguna, tanpa
  mempelajari kata dari field password.
- Subtype bahasa Indonesia yang terdaftar ke sistem.
- Target SDK 35 dengan dukungan edge-to-edge.
- Tanpa permission internet; aplikasi tidak melakukan koneksi
  jaringan.

## Struktur Repositori

Repositori ini berisi hasil bongkaran APK dalam bentuk yang dapat
langsung diedit dan dibangun ulang:

| Folder / File | Isi |
|---|---|
| `smali/` | Seluruh kode aplikasi dalam format smali |
| `res/` | Resource: layout, tema, string, dan XML konfigurasi |
| `assets/` | Aset aplikasi |
| `lib/` | Library native (`arm64-v8a`) |
| `AndroidManifest.xml` | Manifest aplikasi |
| `apktool.yml` | Konfigurasi build apktool |
| `scripts/` | Script build lokal |
| `patches/` | Arsip patch reproduksi dari APK asli |

Revisi berikutnya dikerjakan dengan mengedit file smali dan
resource secara langsung, sehingga setiap perubahan terlihat jelas
sebagai diff per file.

## Cara Build

Prasyarat: Java, [apktool](https://apktool.org/), serta `zipalign`
dan `apksigner` dari Android SDK Build Tools.

```bash
# Build APK unsigned
scripts/build.sh

# Build dan tandatangani dengan keystore rilis
scripts/build.sh /path/ke/release.keystore GREO27
```

Hasil build berada di folder `dist/`. Password keystore diminta
secara interaktif oleh `apksigner` dan tidak disimpan di mana pun.

## Skema Versi

Versi saat ini adalah **0.0.1-pr** (`versionCode` 200). Setiap
revisi menaikkan versi aplikasi dan `versionCode` sebesar satu,
misalnya revisi berikutnya adalah 0.0.2-pr (`versionCode` 201).

## Rencana ke Depan

- Lokalisasi Indonesia penuh.
- Enkripsi riwayat clipboard.
- Target SDK 36 dan predictive back.
- Adaptive icon.
- Aksesibilitas TalkBack.
- Performa: profiling memori/render dan audit baterai sensor.
- Validasi data kamus plugin dan allowlist impor pengaturan.
- Pipeline build Gradle resmi.
