# myportofolio_mobile

[![CI](https://github.com/kingrdl17/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/kingrdl17/myportofolio_mobile/actions/workflows/main.yaml)

Personal portfolio app built on Flutter, integrated with the [Django REST Framework backend](https://github.com/kingrdl17/myportofolio).

## Setup Instructions

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Generate JSON serialization files (`*.g.dart`):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Run the app against the Django backend:**
   - **Android Emulator** (defaults to `http://10.0.2.2:8000`):
     ```bash
     flutter run
     ```
   - **Chrome / Web** or custom backend URL:
     ```bash
     flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
     ```
4. **Verify formatting, static analysis, and unit tests:**
   ```bash
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```

## AI Disclosure
- **Tools used:** Antigravity (AI coding assistant).
- **Prompting strategy:** Provided the assignment checklist and existing Tutorial 10 / Assignment 8 codebase, then iteratively reviewed generated models, API client methods, screens, and tests against the Django DRF serializers and rubric.
- **Assisted parts:** Scaffolding the `Post` `@JsonSerializable` model, extending `ApiClient` with `GET`/`POST` endpoints, building `PostListPage` and `PostDetailPage`, refactoring `PostFormPage` for token-authenticated submission and `401` handling, writing `MockClient` unit tests, and drafting the Assignment 9 documentation. All generated code was reviewed and verified with `build_runner`, `dart format`, `flutter analyze`, and `flutter test`.

## Essays
### Tugas 7
1. **Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

   **Widget tree** adalah susunan atau lapisan widget-widget yang menyusun sebuah UI di aplikasi Flutter. Posisi atau perilaku sebuah widget (*child*) yang mempunyai widget induk (*parent*) ditentukan oleh *parent*.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

   **Custom Widgets:**
   * **`MyApp`**: Membangun konfigurasi aplikasi.
   * **`MyHomePage`**: Menyusun halaman utama portofolio.
   * **`InfoCard`**: Informasi seperti NPM, nama, dan kelas.
   * **`PortfolioSection`**: *Section*-*section* yang berisi *card*.
   * **`PortfolioActionCard`**: Tombol-tombol *card*.

   **Built-in / Package Widgets:**
   * **`DynamicColorBuilder`**: Untuk *color scheme* *dynamic* Material.
   * **`MaterialApp`**: Menyediakan fondasi aplikasi dengan *style* Material.
   * **`Scaffold`**: Kerangka halaman dengan area seperti *app bar* dan *body*.
   * **`AppBar`**: Menampilkan *header* halaman.
   * **`SingleChildScrollView`**: Konten yang terlalu panjang agar bisa di-*scroll* (masih *useless*).
   * **`Column` dan `Row`**: Menyusun *child* secara vertikal dan horizontal.
   * **`SizedBox`**: Memberi jarak atau ukuran tetap.
   * **`Card`**: Informasi dalam tampilan *card*.
   * **`Container`**: Mengatur ukuran, *padding*, dan dekorasi konten.
   * **`Padding`**: Memberi *padding* untuk *child*.
   * **`ClipRRect`**: Memotong *card* supaya mempunyai *rounded corner*.
   * **`Expanded`**: Menggunakan ruang tersisa pada `Row`.
   * **`Material`**: Menyediakan permukaan Material untuk *card*.
   * **`InkWell`**: Membuat *card* merespons sentuhan.
   * **`Text`**: Menampilkan *text*.
   * **`Icon`**: Menampilkan *icon*.
   * **`SnackBar`**: Menampilkan *snackbar* setelah item ditekan.

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

   **`MaterialApp`** menyediakan *base* aplikasi dengan *style* gaya Material Design. Di proyek ini mengatur judul aplikasi, tema terang dan gelap, pilihan tema berdasarkan pengaturan sistem, serta halaman awal `MyHomePage` (`main.dart`).

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

   *Simply put*, **`StatelessWidget`** tidak bisa berubah, sedangkan **`StatefulWidget`** bisa berubah.

   Untuk elemen aplikasi yang tetap (seperti menu, judul, dll.) gunakan `StatelessWidget`. Untuk elemen yang bisa berubah (seperti `SnackBar`, dialog, dll.) gunakan `StatefulWidget`.

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

   **`BuildContext`** mengacu pada posisi sebuah widget di dalam *widget tree*. Dengan `context` itu, widget dapat mencari informasi atau layanan yang disediakan oleh *parent*-*parent*-nya. Karena itu, `context` penting untuk mengakses konfigurasi yang berlaku di lokasi widget tersebut.

   Dalam metode `build`, `context` digunakan untuk mengambil warna dan *style*, membaca ukuran layar, dan mencari `ScaffoldMessenger` untuk menampilkan `SnackBar`.

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

   * **Hot reload:** Me-*refresh* perubahan kode Dart dan *build* ulang tampilan tanpa harus memulai ulang aplikasi. *State* yang berjalan tetap dipertahankan.
   * **Hot restart:** Memulai ulang aplikasi dari awal sehingga *state* juga diulang dari nol. Lakukan *hot restart* jika ada kode yang tidak bekerja dengan *hot reload*, sehingga perlu *hot restart*.
   * **Full restart:** Melakukan *quit* dan *run* kembali aplikasi secara keseluruhan. Perlu dilakukan untuk perubahan yang melibatkan kode *native* atau konfigurasi.
---
### Tugas 8

1. **Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**

   * **`Navigator.push()`**: Menambahkan sebuah halaman di atas halaman sebelumnya (user bisa pencet tombol *back*).
   * **`Navigator.pushReplacement()`**: Mengganti halaman lama ke halaman baru (jika user pencet *back*, maka balik ke *launcher*).
   * **`Navigator.pop()`**: Mengembalikan ke halaman sebelumnya.

   Membuka *form* dari kartu aksi menggunakan metode `push`, karena user masih bisa pencet tombol *back* dan akan kembali ke halaman *home*. Saat user memencet opsi *home* melalui *drawer*, `Navigator.pushReplacement()` digunakan dan halaman *home* akan muncul, menggantikan apa pun halaman yang sedang terbuka.

2. **Bagaimana susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**

   `Scaffold` berfungsi sebagai kerangka utama halaman, sedangkan `AppBar` menampilkan judul dan `Drawer` menyediakan navigasi. Susunan ini membuat halaman *Home* dan *form* memiliki struktur yang konsisten.

   **Contoh:** `AppBar` di halaman *Home* dan *form* menggunakan warna `surface` untuk latar belakang dan `onSurface` untuk teks. Warna `secondary` juga dipakai pada tombol *Save* dan teks di *drawer*.

3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**

   *Form* menggunakan `Column` agar kolom-kolom input tersusun vertikal. `Padding` memberi jarak di sekitar setiap kolom, sedangkan `SingleChildScrollView` memungkinkan *form* di-*scroll* jika semua isinya tidak muat di layar. Maka, user tetap dapat mencapai kolom dan tombol *Save* saat ruang layar terbatas.

4. **Apa peran `GlobalKey<FormState>`, `validator`, dan `validate()` saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**

   `GlobalKey<FormState>` menghubungkan tombol *Save* dengan `Form`. Setiap `validator` memeriksa nilai kolom. `validate()` menjalankan pemeriksaan tersebut dan menghasilkan `true` jika semua input valid.

   **Contoh:** Judul yang kosong atau hanya berisi spasi ditolak karena judul wajib diisi. Jenis input atau papan ketik hanya membantu user memasukkan nilai; keduanya tidak memastikan nilai yang dimasukkan valid sehingga pemeriksaan tetap perlu dilakukan oleh `validator`.
---
### Tugas 9

1. **Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

   Dengan `@JsonSerializable(fieldRename: FieldRename.snake)`, konversi antara properti *camelCase* di Dart (misalnya `imageUrl`, `starCount`) dan kunci *snake_case* di JSON DRF (`image_url`, `star_count`) dibuat secara otomatis saat kompilasi dengan *type safety* penuh, sehingga kita tidak perlu menulis ulang key string secara manual di banyak tempat. `@JsonKey(includeToJson: false)` memastikan field *read-only* yang ditetapkan server seperti `id`, `star_count`, `is_starred`, dan `starred_by_names` tidak ikut terkirim dalam payload `POST`.

   **Contoh bug yang dicegah pada model `Post`:** Jika widget mengirim `Map<String, dynamic>` mentah dan salah mengetik key `imageUrl` (camelCase) alih-alih `image_url` (snake_case), atau tidak sengaja menyertakan `id: null` saat `POST`, DRF akan mengabaikan URL gambar tersebut atau menolak payload. Code generation memastikan nama field dan tipe datanya selalu konsisten dengan `PostSerializer`.

2. **Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?**

   `build()` di Flutter dapat dipanggil berulang kali setiap kali `setState()` dipanggil, animasi berjalan, atau tema/ukuran layar berubah. Jika `fetchPosts()` dipanggil langsung di dalam `build()`, aplikasi akan terus mengirim permintaan HTTP berulang-ulang dan memicu *infinite rebuild loop* atau kedipan loading. Dengan menyimpannya di `initState()` (dan hanya memperbaruinya secara eksplisit saat *pull-to-refresh* atau tombol *Retry*), permintaan jaringan hanya dijalankan sekali saat halaman dibuat.

   Sementara itu, melempar `ApiException` (yang menyimpan `statusCode` dan `message`) jauh lebih informatif daripada mengembalikan `null`, karena UI perlu membedakan jenis kegagalan—misalnya status `401` untuk menghapus sesi `AuthState` dan meminta login ulang, vs. error jaringan/server `5xx` untuk menampilkan pesan error yang sesuai pada `SnackBar` atau layar error.

3. **Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**

   `SessionAuthentication` mengandalkan *session cookie* (`sessionid`) dan proteksi CSRF yang dikelola otomatis oleh browser pada aplikasi web Django. Sebaliknya, `TokenAuthentication` bersifat *stateless* di sisi klien: setelah login ke `/api/v1/auth/token/`, klien menerima string token dan mengirimkannya secara eksplisit lewat header `Authorization: Token <key>` pada setiap permintaan terautentikasi.

   `myportofolio_mobile` menggunakan `TokenAuthentication` karena aplikasi mobile Flutter tidak mengelola cookie browser dan CSRF token secara otomatis seperti browser, sehingga header `Authorization: Token <key>` jauh lebih bersih dan portabel di berbagai platform (Android, iOS, Web). Di sisi lain, `SessionAuthentication` tetap diaktifkan di Django agar aplikasi web portofolio (dan halaman Django Admin / Browsable API DRF) tetap dapat login menggunakan sesi web seperti biasa.

4. **Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

   Job `build` menggunakan reusable workflow `very_good_workflows` (`flutter_package.yml`) yang menjalankan langkah `setup` (`dart run build_runner build --delete-conflicting-outputs`), lalu secara otomatis memeriksa format kode (`dart format --output=none --set-exit-if-changed`), analisis statis (`flutter analyze`), dan menjalankan seluruh unit/widget test (`flutter test`). Setelah job `build` lulus, job `build_apk` berjalan untuk menghasilkan APK rilis (`flutter build apk --release --dart-define=API_BASE_URL=...`) dan mengunggahnya sebagai artefak `app-release-apk`.

   Berkas `*.g.dart` dimasukkan ke `.gitignore` karena berkas tersebut merupakan artefak turunan (*generated code*) dari `@JsonSerializable`. Mengabaikannya menjaga riwayat Git tetap bersih dari *diff* bising dan mencegah konflik merge, sementara CI tetap bisa memproduksinya ulang secara deterministik menggunakan `dart run build_runner build --delete-conflicting-outputs` sebelum `analyze`, `test`, dan `build apk` dijalankan.