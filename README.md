# NabilaMart - Aplikasi Manajemen Produk

## 👤 Identitas Diri
- **Nama**: Septiana Nabila Putri
- **NIM**: H1D023082
- **Shift**: D
- **Shift KRS**: F

---

## 🎬 Demo Aplikasi
![Demo Aplikasi](images/gif.gif)

---

## 🔌 Spesifikasi API

Aplikasi ini menggunakan RESTful API dengan base URL: `http://localhost:8080`

### Endpoint API

| Method | Endpoint | Deskripsi | Body Request |
|--------|----------|-----------|--------------|
| POST | `/registrasi` | Registrasi user baru | `nama`, `email`, `password` |
| POST | `/login` | Login user | `email`, `password` |
| GET | `/produk` | Mendapatkan semua produk | - |
| POST | `/produk` | Menambah produk baru | `nama`, `harga`, `jumlah`, `tanggal_masuk`, `tanggal_kadaluwarsa` |
| GET | `/produk/{id}` | Mendapatkan detail produk | - |
| PUT | `/produk/{id}` | Mengubah data produk | `nama`, `harga`, `jumlah`, `tanggal_masuk`, `tanggal_kadaluwarsa` |
| DELETE | `/produk/{id}` | Menghapus produk | - |

### Response Format
API mengembalikan response dalam format JSON dengan struktur:
```json
{
  "status": true/false,
  "data": {},
  "message": "string"
}
```

### Authentication
Aplikasi menggunakan **Bearer Token Authentication**. Token disimpan secara lokal menggunakan `SharedPreferences` setelah login berhasil.

---

## 📱 Penjelasan Fungsi Aplikasi

### 1. **Halaman Login** (`login_page.dart`)

#### Fungsi Utama:
- **`_emailTextField()`**: Membuat input field untuk email dengan validasi
  - Validasi: Email tidak boleh kosong
  - Menggunakan `TextEditingController` untuk mengambil input user
  
- **`_passwordTextField()`**: Membuat input field untuk password
  - Validasi: Password tidak boleh kosong
  - Menggunakan `obscureText: true` untuk menyembunyikan password
  
- **`_buttonLogin()`**: Tombol untuk melakukan proses login
  - Memvalidasi form sebelum submit
  - Memanggil fungsi `_submit()` jika validasi berhasil
  
- **`_submit()`**: Proses autentikasi login
  - Memanggil `LoginBloc.login()` dengan parameter email dan password
  - Menyimpan token dan userID ke local storage jika berhasil
  - Navigasi ke `ProdukPage` jika login berhasil
  - Menampilkan dialog error jika login gagal
  
- **`_menuRegistrasi()`**: Link navigasi ke halaman registrasi
  - Mengarahkan user ke `RegistrasiPage`

---

### 2. **Halaman Registrasi** (`registrasi_page.dart`)

#### Fungsi Utama:
- **`_namaTextField()`**: Input field untuk nama user
  - Validasi: Minimal 3 karakter
  
- **`_emailTextField()`**: Input field untuk email
  - Validasi: Email tidak boleh kosong dan harus format email yang valid
  - Menggunakan RegEx untuk validasi format email
  
- **`_passwordTextField()`**: Input field untuk password
  - Validasi: Minimal 6 karakter
  
- **`_passwordKonfirmasiTextField()`**: Input field untuk konfirmasi password
  - Validasi: Harus sama dengan password yang diinput
  
- **`_buttonRegistrasi()`**: Tombol untuk melakukan registrasi
  - Memvalidasi semua input sebelum submit
  
- **`_submit()`**: Proses registrasi user baru
  - Memanggil `RegistrasiBloc.registrasi()` dengan parameter nama, email, dan password
  - Menampilkan `SuccessDialog` jika registrasi berhasil
  - Menampilkan `WarningDialog` jika registrasi gagal
  - Kembali ke halaman login setelah registrasi berhasil

---

### 3. **Halaman Daftar Produk** (`produk_page.dart`)

#### Fungsi Utama:
- **`ProdukPage`**: Halaman utama yang menampilkan daftar produk
  - Menggunakan `FutureBuilder` untuk mengambil data produk dari API
  - Menampilkan `CircularProgressIndicator` saat loading
  - Memiliki AppBar dengan tombol tambah produk
  - Memiliki Drawer dengan menu logout
  
- **`ListProduk`**: Widget untuk menampilkan list produk
  - Menggunakan `ListView.builder` untuk render list
  - Menampilkan setiap item produk menggunakan widget `ItemProduk`
  
- **`ItemProduk`**: Widget untuk menampilkan item produk individual
  - Menampilkan nama dan harga produk
  - Navigasi ke `ProdukDetail` saat item di-tap
  - Menggunakan Card dengan gradient background
  
- **Drawer Menu**: Menu navigasi samping
  - Tombol Logout yang memanggil `LogoutBloc.logout()`
  - Menghapus token dan navigasi ke `LoginPage` setelah logout

---

### 4. **Halaman Form Produk** (`produk_form.dart`)

#### Fungsi Utama:
- **`isUpdate()`**: Menentukan mode form (Tambah/Edit)
  - Jika `widget.produk != null`, maka mode edit
  - Mengisi form dengan data produk yang akan diedit
  - Mengubah judul dan label tombol sesuai mode
  
- **`_namaTextField()`**: Input field untuk nama produk
  - Validasi: Tidak boleh kosong
  
- **`_hargaTextField()`**: Input field untuk harga produk
  - Validasi: Tidak boleh kosong
  - Keyboard type: number
  
- **`_jumlahTextField()`**: Input field untuk jumlah/stok produk
  - Validasi: Tidak boleh kosong
  - Keyboard type: number
  
- **`_tanggalMasukTextField()`**: Input field untuk tanggal masuk produk
  - Validasi: Tidak boleh kosong
  
- **`_tanggalKadaluwarsaTextField()`**: Input field untuk tanggal kadaluwarsa
  - Validasi: Tidak boleh kosong
  
- **`_buttonSubmit()`**: Tombol submit form
  - Memanggil fungsi `simpan()` jika mode tambah
  - Memanggil fungsi `ubah()` jika mode edit
  
- **`simpan()`**: Fungsi untuk menyimpan produk baru
  - Membuat object `Produk` dari input form
  - Memanggil `ProdukBloc.addProduk()` untuk mengirim data ke API
  - Navigasi ke `ProdukPage` jika berhasil
  - Menampilkan dialog error jika gagal
  
- **`ubah()`**: Fungsi untuk mengupdate produk
  - Membuat object `Produk` dengan ID yang akan diupdate
  - Memanggil `ProdukBloc.updateProduk()` untuk mengirim data ke API
  - Navigasi ke `ProdukPage` jika berhasil
  - Menampilkan dialog error jika gagal

---

### 5. **Halaman Detail Produk** (`produk_detail.dart`)

#### Fungsi Utama:
- **`_detailItem()`**: Widget untuk menampilkan detail item produk
  - Menampilkan label dan value dengan styling yang konsisten
  - Menggunakan Divider sebagai pemisah antar item
  
- **Detail yang ditampilkan**:
  - Nama produk
  - Harga produk (format Rupiah)
  - Jumlah/stok produk
  - Tanggal masuk
  - Tanggal kadaluwarsa
  
- **`_tombolHapusEdit()`**: Widget untuk tombol aksi
  - **Tombol EDIT**: Navigasi ke `ProdukForm` dengan data produk untuk diedit
  - **Tombol DELETE**: Memanggil fungsi `confirmHapus()`
  
- **`confirmHapus()`**: Fungsi konfirmasi hapus produk
  - Menampilkan `AlertDialog` untuk konfirmasi
  - Memanggil `ProdukBloc.deleteProduk()` jika user konfirmasi
  - Navigasi ke `ProdukPage` setelah berhasil hapus
  - Menampilkan dialog error jika gagal

---

### 6. **Business Logic Component (BLoC)**

#### **`LoginBloc`** (`login_bloc.dart`)
- **`login()`**: Mengirim request login ke API
  - Parameter: email, password
  - Return: Object Login dengan token dan userID

#### **`RegistrasiBloc`** (`registrasi_bloc.dart`)
- **`registrasi()`**: Mengirim request registrasi ke API
  - Parameter: nama, email, password
  - Return: Status registrasi

#### **`ProdukBloc`** (`produk_bloc.dart`)
- **`getProduks()`**: Mengambil semua data produk dari API
  - Return: List<Produk>
  
- **`addProduk()`**: Menambah produk baru ke database
  - Parameter: Object Produk
  - Return: Status operasi
  
- **`updateProduk()`**: Mengupdate data produk
  - Parameter: Object Produk dengan ID
  - Return: Status operasi
  
- **`deleteProduk()`**: Menghapus produk dari database
  - Parameter: ID produk
  - Return: Boolean status

#### **`LogoutBloc`** (`logout_bloc.dart`)
- **`logout()`**: Menghapus token dan data user dari local storage

---

### 7. **Helper Classes**

#### **`Api`** (`api.dart`)
Class untuk menangani HTTP request ke API:
- **`post()`**: HTTP POST request dengan Bearer token
- **`get()`**: HTTP GET request dengan Bearer token
- **`put()`**: HTTP PUT request dengan Bearer token
- **`delete()`**: HTTP DELETE request dengan Bearer token
- **`_returnResponse()`**: Menangani response dan error handling
  - Status 200: Success
  - Status 400: Bad Request
  - Status 401/403: Unauthorized
  - Status 422: Invalid Input
  - Status 500: Server Error

#### **`ApiUrl`** (`api_url.dart`)
Class untuk menyimpan semua endpoint API:
- Centralized URL management
- Dynamic URL generation untuk endpoint dengan parameter

#### **`UserInfo`** (`user_info.dart`)
Class untuk mengelola data user di local storage:
- **`setToken()`**: Menyimpan token autentikasi
- **`getToken()`**: Mengambil token autentikasi
- **`setUserID()`**: Menyimpan user ID
- **`getUserID()`**: Mengambil user ID
- **`logout()`**: Menghapus semua data user

#### **`AppException`** (`app_exception.dart`)
Custom exception classes untuk error handling:
- `FetchDataException`: Error saat fetch data
- `BadRequestException`: Error request tidak valid
- `UnauthorisedException`: Error autentikasi
- `InvalidInputException`: Error input tidak valid

---

### 8. **Model Classes**

#### **`Produk`** (`produk.dart`)
Model untuk data produk:
- Properties: `id`, `nama`, `harga`, `jumlah`, `tanggal_masuk`, `tanggal_kadaluwarsa`
- **`fromJSON()`**: Parsing JSON ke object Produk
- **`toJSON()`**: Convert object Produk ke JSON

#### **`Login`** (`login.dart`)
Model untuk response login:
- Properties: `code`, `status`, `token`, `userID`, `userEmail`
- **`fromJSON()`**: Parsing JSON response login

#### **`Registrasi`** (`registrasi.dart`)
Model untuk response registrasi:
- Properties: `code`, `status`, `data`
- **`fromJSON()`**: Parsing JSON response registrasi

---

### 9. **Widget Components**

#### **`SuccessDialog`** (`success_dialog.dart`)
- Dialog untuk menampilkan pesan sukses
- Memiliki callback `okClick` untuk aksi setelah user klik OK

#### **`WarningDialog`** (`warning_dialog.dart`)
- Dialog untuk menampilkan pesan error/warning
- Auto-close saat user klik OK

---

## 🎨 Fitur UI/UX

- **Gradient Background**: Menggunakan pastel green theme untuk semua halaman
- **Custom Input Fields**: Input field dengan border radius dan icon
- **Gradient Buttons**: Tombol dengan gradient effect dan shadow
- **Card Design**: Produk ditampilkan dalam card dengan gradient
- **Responsive Layout**: Menggunakan SingleChildScrollView untuk layout yang responsive
- **Loading Indicator**: Menampilkan loading saat fetch data
- **Dialog Feedback**: Success dan warning dialog untuk user feedback

---

## 🛠️ Teknologi yang Digunakan

- **Flutter SDK**: Framework utama
- **Dart**: Bahasa pemrograman
- **HTTP Package**: Untuk API communication
- **SharedPreferences**: Untuk local storage
- **Material Design**: UI Components

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^latest_version
  shared_preferences: ^latest_version
```

---

## 🚀 Cara Menjalankan Aplikasi

1. Clone repository ini
2. Jalankan `flutter pub get` untuk install dependencies
3. Pastikan backend API sudah running di `http://localhost:8080`
4. Jalankan aplikasi dengan `flutter run`

---

## 📝 Catatan

- Aplikasi ini memerlukan koneksi internet untuk berkomunikasi dengan API
- Token autentikasi disimpan secara lokal menggunakan SharedPreferences
- Semua request ke API (kecuali login dan registrasi) memerlukan Bearer token
