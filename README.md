
# MyPortfolio Mobile

[![CI](https://github.com/khansanathania/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/khansanathania/myportofolio_mobile/actions/workflows/main.yaml)

MyPortfolio Mobile merupakan aplikasi portofolio berbasis Flutter yang terintegrasi dengan backend Django melalui Django REST Framework (DRF). Aplikasi ini memungkinkan pengguna untuk melihat dan menambahkan data Project dan Achievement dengan menggunakan Token Authentication.

## 1. Identitas

| Informasi | Keterangan |
|---|---|
| Nama | Khansa Nathania K |
| NPM | 2506618061 |
| Kelas | PBP E |

## 2. Menu Aksi

Aplikasi MyPortfolio Mobile memiliki lima tombol menu dengan ikon dan warna yang berbeda.

| Menu | Fungsi |
|---|---|
| Lihat Proyek | Menampilkan daftar proyek. |
| Tambah Proyek | Membuka formulir penambahan proyek. |
| Logout | Mengakhiri sesi login pengguna. |
| Tambah Achievement | Membuka formulir penambahan achievement. |
| Lihat Achievement | Menampilkan daftar achievement. |

Pada Tugas 9, aplikasi telah terintegrasi dengan backend Django melalui Django REST Framework (DRF). Data Project dan Achievement dapat diambil langsung dari backend melalui API.

Pengguna dapat melihat daftar dan detail Project maupun Achievement tanpa harus login. Namun, untuk menambahkan data, pengguna harus melakukan autentikasi menggunakan Token Authentication.

Aplikasi juga dilengkapi dengan fitur refresh, loading indicator, penanganan error, tombol Retry, validasi formulir, serta penanganan sesi ketika token sudah tidak valid.

## 3. Cara Menjalankan Aplikasi

### Repository dan Backend

| Informasi | Link |
|---|---|
| Repository Flutter | https://github.com/khansanathania/myportofolio_mobile |
| Repository Django | https://github.com/khansanathania/myportofolio |
| Backend PWS | https://khansa-nathania-myportofolio.pws.cs.ui.ac.id |
| GitHub Actions | https://github.com/khansanathania/myportofolio_mobile/actions |

### Persiapan

Pastikan Flutter SDK dan Dart SDK sudah terpasang. Siapkan Google Chrome atau Android Studio beserta Android Emulator untuk menjalankan aplikasi.

Versi Flutter yang digunakan dalam pengembangan dan CI adalah Flutter 3.47.9.

1. Clone repository menggunakan perintah berikut:

   ```bash
   git clone https://github.com/khansanathania/myportofolio_mobile.git
   cd myportofolio_mobile
   ```

2. Unduh seluruh dependensi:

   ```bash
   flutter pub get
   ```

3. Lakukan code generation untuk menghasilkan file JSON serialization:

   ```bash
   dart run build_runner build
   ```

File `*.g.dart` tidak disimpan dalam repository karena merupakan file yang dihasilkan secara otomatis oleh build_runner.

### Menjalankan Aplikasi dengan Backend Lokal

Pastikan server Django sudah berjalan pada port 8000.

Untuk menjalankan aplikasi menggunakan Google Chrome:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

Untuk menjalankan aplikasi menggunakan Android Emulator:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Alamat `10.0.2.2` digunakan oleh Android Emulator untuk mengakses localhost pada komputer.

### Menjalankan Aplikasi dengan Backend PWS

Untuk menggunakan backend Django yang telah di-deploy pada PWS melalui Google Chrome:

```bash
flutter run -d chrome --web-port=8080 --dart-define=API_BASE_URL=https://khansa-nathania-myportofolio.pws.cs.ui.ac.id
```

Port 8080 digunakan karena telah diizinkan pada konfigurasi CORS backend Django.

Untuk menggunakan Android Emulator:

```bash
flutter run --dart-define=API_BASE_URL=https://khansa-nathania-myportofolio.pws.cs.ui.ac.id
```

### Pengujian Aplikasi

Untuk memeriksa format kode:

```bash
dart format --output=none --set-exit-if-changed .
```

Untuk memeriksa apakah terdapat masalah pada kode:

```bash
flutter analyze
```

Untuk menjalankan pengujian otomatis:

```bash
flutter test
```

Hasil pengujian pada Tugas 9:

- Flutter Analyze: No issues found.
- Flutter Test: 6 tests passed.
- Pengujian GET dan POST Achievement berhasil.
- Pengujian autentikasi dan penanganan HTTP 401 berhasil.
- Integrasi dengan backend lokal dan PWS berhasil.
- Data Achievement yang ditambahkan melalui Flutter berhasil muncul pada website Django.
- GitHub Actions CI berhasil dijalankan.

### Automated Testing

Aplikasi menggunakan MockClient untuk menguji komunikasi antara ApiClient dan backend tanpa harus menjalankan server Django.

| Pengujian | Hasil |
|---|---|
| MyPortfolio smoke test | Passed |
| GET achievements without token | Passed |
| POST achievement with token | Passed |
| POST achievement throws ApiException on 401 | Passed |
| GET achievements returns empty list | Passed |
| GET achievements throws ApiException on 500 | Passed |

Pengujian tersebut dilakukan untuk memastikan request API, JSON serialization, autentikasi, serta penanganan error dapat berjalan sesuai dengan implementasi yang diharapkan.

### API Endpoints

| Method | Endpoint | Autentikasi |
|---|---|---|
| GET | `/api/v1/projects/` | Tidak diperlukan |
| POST | `/api/v1/projects/` | Token |
| GET | `/api/v1/achievements/` | Tidak diperlukan |
| POST | `/api/v1/achievements/` | Token |
| POST | `/api/v1/auth/token/` | Username dan password |
| POST | `/api/v1/auth/logout/` | Token |

### Continuous Integration dan APK

Repository ini menggunakan GitHub Actions dan very_good_workflows untuk melakukan pemeriksaan kode, menjalankan pengujian, serta membangun APK secara otomatis.

Pipeline CI terdiri dari dua job utama:

- `build`: melakukan code generation, pemeriksaan format kode, static analysis, automated testing, dan pengukuran test coverage.
- `build_apk`: menghasilkan APK dalam mode release setelah job build berhasil.

Untuk mengunduh APK:

1. Buka halaman [GitHub Actions](https://github.com/khansanathania/myportofolio_mobile/actions).
2. Pilih workflow CI yang berhasil.
3. Buka bagian Artifacts.
4. Unduh artifact `app-release-apk`.
5. Ekstrak file ZIP untuk mendapatkan file APK.

---

## 4. Pertanyaan Reflektif

### Tugas 7

**1. Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

*Widget tree* adalah struktur yang menunjukkan bagaimana widget disusun dalam aplikasi Flutter. Susunannya berbentuk hierarki, di mana sebuah widget bisa memiliki widget lain di dalamnya. Widget yang membungkus disebut *parent*, sedangkan widget yang berada di dalamnya disebut *child*. Hubungan ini membuat setiap bagian tampilan saling terhubung dan memiliki susunan yang jelas.

Pada aplikasi MyPortfolio Mobile, `MaterialApp` digunakan untuk menampilkan halaman utama `MyHomePage`. Di dalamnya terdapat `Scaffold` yang mengatur struktur halaman, seperti `AppBar` dan `body`. Selanjutnya, `Row`, `Column`, dan `GridView.count` digunakan untuk menyusun kartu identitas serta tombol menu. Dengan susunan seperti ini, tampilan aplikasi menjadi lebih mudah diatur dan dikembangkan.

**2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

Berikut adalah widget yang digunakan dalam aplikasi MyPortfolio Mobile beserta fungsinya:

| Widget | Fungsi |
|---|---|
| `MyApp` | Widget utama yang mengatur konfigurasi aplikasi. |
| `MaterialApp` | Mengatur tema, judul, dan halaman awal aplikasi. |
| `MyHomePage` | Menampilkan halaman utama aplikasi. |
| `Scaffold` | Menyediakan struktur dasar halaman aplikasi. |
| `AppBar` | Menampilkan judul di bagian atas halaman. |
| `Padding` | Memberikan jarak di sekitar widget. |
| `Column` | Menyusun widget dari atas ke bawah. |
| `Row` | Menyusun widget secara mendatar. |
| `Center` | Menempatkan widget di tengah area yang tersedia. |
| `Text` | Menampilkan tulisan pada aplikasi. |
| `SizedBox` | Memberikan jarak antarwidget. |
| `GridView.count` | Menyusun tombol menu menjadi tiga kolom. |
| `Card` | Menampilkan informasi dalam bentuk kartu. |
| `Container` | Mengatur ukuran dan jarak bagian dalam widget. |
| `InfoCard` | Menampilkan informasi NPM, nama, dan kelas. |
| `Material` | Menjadi dasar tampilan tombol yang memiliki warna tertentu. |
| `InkWell` | Membuat tombol dapat ditekan dan memberikan efek sentuhan. |
| `Icon` | Menampilkan ikon pada masing-masing tombol. |
| `ItemCard` | Menampilkan tombol menu yang dapat berinteraksi dengan pengguna. |
| `SnackBar` | Menampilkan pesan singkat ketika tombol ditekan. |

Selain widget tersebut, aplikasi menggunakan `StatelessWidget` untuk membuat komponen yang tidak perlu mengelola perubahan state lokal.

Terdapat juga kelas `ItemHomepage` yang digunakan untuk menyimpan nama, ikon, dan warna setiap tombol. Namun, `ItemHomepage` bukan widget, melainkan kelas model data.

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

`MaterialApp` merupakan widget yang digunakan untuk mengatur konfigurasi utama aplikasi Flutter, seperti judul, tema warna, halaman awal, dan navigasi. Widget ini juga menyediakan berbagai fitur yang mendukung tampilan aplikasi berbasis Material Design.

`MaterialApp` biasanya digunakan sebagai *root widget* karena menjadi dasar konfigurasi bagi widget lain di dalam aplikasi. Dengan begitu, kita tidak perlu mengatur tema atau konfigurasi yang sama secara berulang pada setiap halaman.

Pada MyPortfolio Mobile, `MaterialApp` digunakan di dalam `MyApp` untuk mengatur judul aplikasi menjadi `MyPortfolio`, menentukan tema warna indigo dan amber, serta menampilkan `MyHomePage` sebagai halaman pertama melalui properti `home`.

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

`StatelessWidget` adalah widget yang tidak memiliki objek `State` untuk menyimpan dan mengelola data yang berubah secara lokal. Widget ini cocok digunakan untuk tampilan yang tidak membutuhkan pengelolaan state internal, seperti teks, informasi profil, atau kartu menu. Meskipun begitu, `StatelessWidget` masih bisa dibangun ulang ketika data atau konfigurasi yang diterimanya berubah.

Sementara itu, `StatefulWidget` memiliki objek `State` yang dapat menyimpan data selama aplikasi berjalan. Jika data tersebut berubah, kita bisa menggunakan `setState()` agar Flutter memperbarui tampilan sesuai kondisi terbaru.

Jadi, `StatelessWidget` sebaiknya dipilih ketika suatu komponen tidak perlu mengelola perubahan state sendiri. Sebaliknya, `StatefulWidget` lebih cocok untuk komponen yang perlu menyimpan dan memperbarui data, misalnya penghitung angka, checkbox, atau formulir interaktif.

Pada MyPortfolio Mobile, `MyHomePage`, `InfoCard`, dan `ItemCard` menggunakan `StatelessWidget` karena tidak perlu menyimpan state lokal. Tombol yang tersedia hanya menampilkan pesan melalui `SnackBar` ketika ditekan.

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

`BuildContext` adalah objek yang menunjukkan posisi suatu widget di dalam *widget tree*. Melalui `BuildContext`, sebuah widget dapat mengakses informasi atau layanan dari widget lain yang berada di atasnya dalam struktur aplikasi.

`BuildContext` penting karena beberapa hal, seperti tema aplikasi, ukuran layar, dan penampilan notifikasi, perlu mengambil informasi dari lingkungan tempat widget digunakan.

Pada Flutter, `BuildContext` biasanya digunakan melalui parameter `context` dalam method `build(BuildContext context)`. Contoh penggunaannya pada MyPortfolio Mobile adalah:

- `Theme.of(context).colorScheme.primary` digunakan untuk mengambil warna utama dari tema aplikasi.
- `MediaQuery.of(context).size.width` digunakan untuk mengetahui lebar layar agar ukuran kartu informasi bisa disesuaikan.
- `ScaffoldMessenger.of(context)` digunakan untuk menampilkan `SnackBar` ketika pengguna menekan tombol.

Dengan adanya `BuildContext`, kita bisa mengambil informasi yang dibutuhkan langsung dari lingkungan widget tanpa harus mengaturnya secara manual di setiap bagian kode.

**6. Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

*Hot reload* adalah fitur Flutter yang memungkinkan kita melihat perubahan kode pada aplikasi yang sedang berjalan tanpa perlu menjalankannya kembali dari awal. Fitur ini biasanya digunakan ketika mengubah tampilan, seperti warna, teks, atau posisi widget. Keuntungan hot reload adalah state aplikasi yang sedang berjalan tetap dipertahankan.

Berbeda dengan hot reload, *hot restart* akan menjalankan ulang aplikasi dari fungsi `main()` dan mengembalikan state aplikasi ke kondisi awal. Hot restart biasanya digunakan ketika perubahan kode tidak bisa diterapkan dengan baik melalui hot reload, misalnya saat mengubah proses inisialisasi aplikasi.

Sementara itu, *full restart* dilakukan dengan menghentikan aplikasi, lalu menjalankannya kembali dari awal. Cara ini dibutuhkan ketika ada perubahan yang memerlukan proses build ulang, seperti mengubah kode native Android atau iOS, konfigurasi platform, maupun menambahkan plugin tertentu.

Dalam pengembangan MyPortfolio Mobile, hot reload dapat digunakan untuk melihat perubahan warna tombol atau tulisan secara langsung. Jika perubahan berkaitan dengan inisialisasi aplikasi, hot restart bisa digunakan. Namun, jika perubahan membutuhkan kompilasi ulang, kita perlu melakukan full restart.

### Deklarasi Penggunaan AI (Tugas 7)

Saya tidak menggunakan AI dalam pengerjaan Tugas Individu 7. Pengerjaan dilakukan secara mandiri berdasarkan instruksi dari Tugas Individu 7 yang sudah memberikan clue pengerjaan dengan sangat jelas.

---

## Tugas 8

### Pertanyaan Reflektif

**1. Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**

`Navigator.push()` digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya dari navigation stack, sehingga pengguna masih bisa kembali ke halaman sebelumnya. `Navigator.pushReplacement()` digunakan untuk membuka halaman baru dengan menggantikan halaman yang sedang aktif, sedangkan `Navigator.pop()` digunakan untuk menutup halaman saat ini dan kembali ke halaman sebelumnya.

Pada tugas ini, `Navigator.push()` digunakan untuk membuka halaman formulir melalui kartu aksi agar pengguna tetap bisa kembali ke halaman utama. Sementara itu, opsi **Home** pada drawer digunakan untuk mengarahkan pengguna kembali ke halaman utama melalui navigasi.

**2. Bagaimana susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**

`Scaffold` digunakan sebagai kerangka dasar halaman, `AppBar` untuk menampilkan bagian atas halaman, dan `Drawer` untuk menyediakan menu navigasi. Penggunaan widget tersebut membantu menjaga struktur dan tampilan aplikasi agar tetap konsisten di setiap halaman. Contohnya, warna utama dari tema portofolio digunakan pada `AppBar` di halaman utama dan halaman formulir sehingga tampilan aplikasi terlihat seragam.

**3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**

Formulir disusun secara vertikal menggunakan `Column` agar pengguna dapat mengisi setiap input secara berurutan dan lebih mudah dipahami. `Padding` dan `SizedBox` digunakan untuk memberikan jarak antarinput supaya tampilan tidak terlalu rapat dan lebih rapi. Selain itu, `SingleChildScrollView` digunakan agar halaman tetap bisa di-scroll ketika ukuran layar terbatas atau keyboard muncul, sehingga semua input dan tombol **Simpan** tetap dapat diakses.

**4. Apa peran `GlobalKey<FormState>`, `validator`, dan `validate()` saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**

`GlobalKey<FormState>` digunakan untuk mengakses dan mengelola kondisi formulir. `validator` berfungsi untuk memeriksa apakah input sudah sesuai dengan aturan yang ditentukan, sedangkan `validate()` digunakan untuk menjalankan seluruh validasi ketika tombol **Simpan** ditekan. Jika semua input valid, data yang dimasukkan akan ditampilkan melalui `AlertDialog`.

Contohnya, input nama institusi yang hanya berisi spasi akan ditolak karena dianggap kosong setelah menggunakan `trim()`. Penggunaan jenis input atau keyboard tertentu saja belum cukup karena pengguna masih bisa memasukkan data yang tidak sesuai. Oleh karena itu, validasi tetap diperlukan agar data yang diterima sesuai dengan ketentuan formulir.

### Deklarasi Penggunaan AI (Tugas 8)

Pada Tugas 8 saya menggunakan Claude (Anthropic) lewat claude.ai sebagai alat bantu belajar, terutama untuk memahami konsep navigasi di Flutter. Saya menanyakan perbedaan `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`, cara memanggilnya dari `onTap`/`onPressed`, serta cara mengirim data ke halaman tujuan lewat constructor. Penjelasan tersebut membantu saya menjawab pertanyaan reflektif nomor 1.

Strategi prompting saya adalah bertanya secara bertahap, mulai dari konsep dasar (apa bedanya), lalu cara penggunaan, lalu pertanyaan lanjutan seperti "ngirimnya lewat constructor?" sampai saya benar-benar paham. Saya tidak meminta AI menulis seluruh tugas. Untuk formulir, validasi, dan dialog ringkasan, saya mengikuti langkah-langkah di Tutorial 09 dan menyesuaikannya dengan field untuk Achievement.

Terdapat beberapa keterbatasan pada jawaban AI. Contoh kode yang diberikan bersifat generik (misalnya `DetailPage` dan `ItemFormPage`), sehingga saya sesuaikan dengan struktur proyek saya (`lib/screens/` dan `lib/widgets/`) serta model portofolio saya. AI juga menyarankan `pushReplacement` untuk item drawer, sedangkan ketentuan tugas meminta kartu aksi memakai `Navigator.push()` agar tombol kembali tetap berfungsi, sehingga saya menyesuaikannya dengan instruksi tugas. Hasil akhirnya saya verifikasi dengan menjalankan aplikasi di Chrome dan Android Studio serta menggunakan `flutter analyze`.

Log percakapan dengan Claude: https://claude.ai/share/d85d4ad7-2e71-444e-a13a-1193ec999b4a

---

## Tugas 9

### Implementasi Fitur Achievement

Pada Tugas 9, saya memilih Achievement sebagai bagian portofolio tambahan yang diintegrasikan dengan backend Django. Implementasi ini dikembangkan berdasarkan integrasi Project yang sebelumnya telah dibuat pada Tutorial 10.

Fitur yang diimplementasikan meliputi:

- Model Achievement menggunakan JSON serialization dan build_runner.
- Pengambilan data Achievement melalui GET request tanpa autentikasi.
- Penambahan data Achievement melalui POST request dengan Token Authentication.
- Halaman daftar Achievement menggunakan FutureBuilder.
- Fitur pull-to-refresh, loading indicator, empty state, error state, dan tombol Retry.
- Halaman detail Achievement yang menampilkan seluruh informasi dari model.
- Formulir penambahan Achievement dengan validasi input.
- Autentikasi pengguna menggunakan AuthState dan ensureLoggedIn.
- Penanganan HTTP 401 ketika token sudah tidak valid.
- Navigasi Achievement melalui kartu aksi dan LeftDrawer.
- Pengujian otomatis menggunakan MockClient.
- Continuous Integration dan build APK melalui GitHub Actions.

### Pertanyaan Reflektif

**1. Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

`@JsonSerializable` merupakan annotation yang digunakan untuk membantu proses konversi antara objek Dart dan data JSON secara otomatis. Dengan menggunakan annotation tersebut, kita tidak perlu menuliskan proses konversi JSON secara manual pada setiap widget yang membutuhkan data dari backend.

`FieldRename.snake` digunakan karena penamaan variabel pada Dart umumnya menggunakan camelCase, sedangkan field pada backend Django menggunakan snake_case. Contohnya, pada model Achievement terdapat field `issuedAt` dan `credentialUrl` yang akan dikonversi menjadi `issued_at` dan `credential_url` ketika dikirim ke backend.

Sementara itu, `@JsonKey(includeToJson: false)` digunakan agar field tertentu tidak ikut dikirim ketika objek dikonversi menjadi JSON. Pada model Achievement, annotation ini digunakan untuk field `id`, `starCount`, `isStarred`, dan `starredByNames` karena nilai tersebut dikelola oleh backend.

Salah satu bug yang dapat dicegah adalah kesalahan penamaan field `issuedAt` ketika melakukan POST Achievement. Jika menggunakan Map secara manual, terdapat kemungkinan field dikirim menggunakan nama `issuedAt`, padahal backend membutuhkan `issued_at`. Kesalahan tersebut dapat menyebabkan request ditolak karena field yang diperlukan tidak ditemukan.

Selain itu, dengan menggunakan `@JsonKey(includeToJson: false)`, aplikasi dapat mencegah pengiriman field yang seharusnya dikelola oleh backend, seperti `id` dan `starCount`.

Dengan menggunakan model dan JSON serialization, struktur data menjadi lebih konsisten, memiliki tipe data yang jelas, lebih mudah digunakan kembali, dan mengurangi kemungkinan kesalahan saat mengirim maupun menerima data dari API.

**2. Mengapa Future yang diteruskan ke FutureBuilder harus diinisialisasi di dalam initState() alih-alih langsung di dalam build(), dan mengapa ApiClient sebaiknya melempar ApiException daripada mengembalikan null pada respons HTTP non-2xx?**

Method `build()` pada Flutter dapat dijalankan berkali-kali, misalnya ketika terjadi perubahan state atau ketika tampilan perlu diperbarui. Jika Future dibuat langsung di dalam `build()`, setiap proses rebuild dapat menyebabkan permintaan API dijalankan kembali meskipun sebenarnya tidak diperlukan.

Oleh karena itu, pada `AchievementListScreen`, Future diinisialisasi melalui `initState()` dan disimpan dalam variabel `_achievementsFuture`. Dengan begitu, permintaan API dilakukan ketika halaman pertama kali dibuat, bukan setiap kali widget mengalami rebuild.

Ketika pengguna melakukan refresh atau menekan tombol Retry, Future tersebut diperbarui secara sengaja untuk mengambil data terbaru dari backend.

`ApiClient` sebaiknya melempar `ApiException` ketika menerima respons HTTP non-2xx karena exception dapat memberikan informasi mengenai penyebab kegagalan, seperti status code dan pesan error dari backend.

Jika hanya mengembalikan `null`, aplikasi akan lebih sulit membedakan apakah data memang kosong atau terjadi kesalahan pada server.

Contohnya, ketika backend mengembalikan HTTP 401 karena token sudah tidak valid, aplikasi dapat menangkap `ApiException`, menghapus sesi autentikasi yang tersimpan, menampilkan pesan kepada pengguna, dan mengarahkan pengguna untuk login kembali.

Sehingga, Future yang diinisialisasi melalui `initState()` dapat menghindari request API yang tidak diperlukan, sedangkan `ApiException` membantu aplikasi menangani kegagalan request secara lebih jelas dan terstruktur.

**3. Bandingkan SessionAuthentication milik Django (dari Tutorial 04/07) dengan TokenAuthentication milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan TokenAuthentication sementara SessionAuthentication tetap diaktifkan pada backend Django?**

`SessionAuthentication` merupakan metode autentikasi yang menggunakan session pengguna pada server Django. Ketika pengguna berhasil login melalui website, browser menyimpan session ID dalam cookie yang kemudian dikirim bersama request berikutnya.

Metode ini digunakan pada aplikasi web Django karena browser dapat mengelola cookie secara otomatis. Untuk request yang mengubah data, SessionAuthentication juga menggunakan mekanisme perlindungan CSRF.

Sementara itu, `TokenAuthentication` merupakan metode autentikasi yang menggunakan token sebagai identitas pengguna. Setelah pengguna berhasil login, backend memberikan token yang dapat digunakan untuk mengakses endpoint yang membutuhkan autentikasi.

Token tersebut dikirim melalui HTTP header dengan format:

```text
Authorization: Token <token>
```

Berikut merupakan perbandingan antara kedua metode autentikasi tersebut:

| Aspek | SessionAuthentication | TokenAuthentication |
|---|---|---|
| Identitas pengguna | Session ID | Token |
| Cara pengiriman | Cookie | Authorization header |
| Penggunaan | Website Django | Aplikasi mobile dan API |
| CSRF | Diperlukan untuk request yang mengubah data | Tidak menggunakan mekanisme CSRF berbasis session |
| Logout | Mengakhiri session pengguna | Menghapus atau menonaktifkan token pada implementasi aplikasi |

Pada MyPortfolio Mobile, token disimpan melalui `AuthState` dan digunakan oleh `ApiClient` ketika mengirim request yang membutuhkan autentikasi, seperti POST Achievement.

TokenAuthentication digunakan karena aplikasi Flutter merupakan frontend yang terpisah dari website Django. Dengan menggunakan token, aplikasi tidak perlu bergantung pada session cookie dari browser.

SessionAuthentication tetap diaktifkan pada backend karena website Django masih menggunakan sistem autentikasi berbasis session. Dengan begitu, backend yang sama dapat melayani pengguna website Django maupun pengguna aplikasi Flutter menggunakan metode autentikasi yang sesuai.

**4. Jelaskan peran job build (very_good_workflows) dan build_apk dalam pipeline .github/workflows/main.yaml milikmu (termasuk pemeriksaan apa saja yang dijalankan very_good_workflows di balik layar). Mengapa berkas *.g.dart dimasukkan ke .gitignore meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

Pipeline GitHub Actions pada MyPortfolio Mobile memiliki dua job utama, yaitu `build` dan `build_apk`.

Job `build` menggunakan reusable workflow dari `very_good_workflows` untuk melakukan pemeriksaan kualitas kode secara otomatis. Pemeriksaan tersebut meliputi:

- Menyiapkan Flutter SDK dan mengunduh dependensi proyek.
- Menjalankan code generation melalui setup command.
- Memeriksa format kode Dart.
- Melakukan static analysis untuk mendeteksi error atau masalah pada kode.
- Menjalankan automated testing.
- Mengukur test coverage.

Pada proyek ini, setup command yang digunakan adalah:

```bash
dart run build_runner build
```

Perintah tersebut digunakan untuk menghasilkan file JSON serialization yang diperlukan sebelum pemeriksaan kode dan pengujian dilakukan.

Sementara itu, job `build_apk` digunakan untuk menghasilkan APK aplikasi Flutter dalam mode release. Job ini bergantung pada keberhasilan job `build` melalui konfigurasi `needs: build`, sehingga APK baru dibuat setelah kode berhasil melewati pemeriksaan sebelumnya.

Pada job `build_apk`, GitHub Actions melakukan beberapa tahapan, yaitu:

1. Mengambil source code dari repository.
2. Menyiapkan Flutter SDK.
3. Mengunduh seluruh dependensi.
4. Menjalankan code generation.
5. Melakukan build APK dalam mode release.
6. Mengunggah hasil build sebagai artifact.

Alamat backend yang digunakan ketika membangun APK diambil dari repository variable `API_BASE_URL` dan diteruskan melalui `--dart-define`.

APK yang dihasilkan kemudian diunggah sebagai artifact dengan nama `app-release-apk`.

File `*.g.dart` dimasukkan ke dalam `.gitignore` karena merupakan generated file yang dapat dibuat kembali berdasarkan model dan annotation yang terdapat pada source code. Menyimpan generated file di repository dapat menyebabkan perubahan yang tidak diperlukan serta potensi konflik ketika model diperbarui.

Meskipun CI membutuhkan file tersebut, GitHub Actions dapat menghasilkannya kembali melalui build_runner sebelum melakukan analisis maupun build APK.

Sehingga, repository tetap berisi source code utama, sedangkan generated file dibuat secara otomatis sesuai kebutuhan lingkungan pengembangan maupun CI.

### Deklarasi Penggunaan AI (Tugas 9)

Pada Tugas 9, saya menggunakan Gemini untuk membantu saya mengatasi eror sebab perubahan nama file yang dilakukan secara langsung di macbook meninggalkan chache yang menyebabkan eror berwarna merah namun hasil uji flutter mengatakan tidak terdapat issues apapun. Saya menerapkan solusi yang diberikan oleh Gemini untuk menghilangkan eror. 

Berikut saya cantumkan link percakapan saya:
https://share.gemini.google/9GciINJhQsRK