#import "../../template/main.typ": make-report, report-figure, report-code, isi
#import "metadata.typ": metadata

#show: doc => make-report(metadata, doc, show-figures: false)

= Tujuan Praktikum

#isi(level: 1)[
  + Memahami konsep routing, parameter, serta route group pada Laravel.
  + Memahami peran view dan Blade dalam mengirim data dan menyusun layout halaman.
  + Memahami hubungan antara route, view, dan aset aplikasi dalam membangun halaman web
]

= Dasar Teori

== CRUD pada Laravel

#isi(level: 2)[
  CRUD (Create, Read, Update, dan Delete) merupakan empat operasi dasar dalam pengelolaan data. Create digunakan untuk menambahkan data, Read untuk mengambil atau menampilkan data, Update untuk mengubah data yang telah tersimpan, dan Delete untuk menghapus data @laravel_blade.

  Laravel menyediakan resource controller dan resource routing untuk mengelompokkan penanganan operasi pada suatu resource. Resource controller umumnya memiliki method `index`, `create`, `store`, `show`, `edit`, `update`, dan `destroy` @laravel_controllers. Operasi tersebut juga berkaitan dengan metode HTTP: `GET` untuk mengambil data, `POST` untuk mengirim data, `PUT` atau `PATCH` untuk memperbarui resource, serta `DELETE` untuk menghapusnya @mdn_http_methods.
]

== Controller

#isi(level: 2)[
  Controller mengelompokkan logika penanganan request yang berhubungan dengan suatu resource ke dalam class, sehingga kode aplikasi lebih terstruktur. Pada Laravel, controller umumnya disimpan di direktori `app/Http/Controllers` @laravel_controllers_location.

  Controller menerima request melalui route yang sesuai, menjalankan logika yang diperlukan, berinteraksi dengan model apabila dibutuhkan, lalu mengembalikan respons berupa data atau view kepada pengguna @laravel_controllers_location.
]

== Model

#isi(level: 2)[
  Model merepresentasikan data yang digunakan aplikasi untuk berinteraksi dengan database. Laravel menyediakan Eloquent ORM, yang memungkinkan tabel database direpresentasikan oleh model sehingga operasi pengambilan, penambahan, pengubahan, dan penghapusan data dapat dilakukan melalui objek model @laravel_eloquent.

  Model menangani pengelolaan data, sedangkan controller menggunakan model untuk memproses request dan menyiapkan data sebelum hasilnya dikirimkan ke view atau dikembalikan sebagai respons. Pemisahan ini membantu membedakan pengelolaan data dari logika request @laravel_eloquent.
]

== Migration

#isi(level: 2)[
  Migration digunakan untuk mendefinisikan dan mengelola struktur database. Fitur ini berperan sebagai version control untuk database, sehingga perubahan struktur tabel dapat dicatat dan dijalankan kembali pada lingkungan pengembangan yang berbeda @laravel_migrations.

  File migration disimpan di direktori `database/migrations` dan memiliki timestamp pada nama file untuk menentukan urutan eksekusinya. Method `up()` menerapkan perubahan struktur database, sedangkan `down()` membalikkan perubahan tersebut @laravel_migrations. Migration yang belum dijalankan dapat diterapkan menggunakan perintah `php artisan migrate` @laravel_migrations.
]

= Hasil dan Pembahasan

== Langkah Praktikum

=== Membuat Route dan Mengembalikan HTML

#isi(level: 2)[
  Route menghubungkan URL dengan halaman atau proses pada aplikasi. Route web didefinisikan di routes/web.php

  #report-code(
    (
      "Route::get('/halo-dunia', function() {",
      "    return '<h1>Halo dunia</h1>';",
      "});",
    ).join("\n"),
    lang: "php",
  )

  Buka terminal baru lalu jalankan perintah berikut: \ `php artisan serve` \ 
  lalu route diakses melalui `http://localhost:8000/halo-dunia`.

  #report-figure(
    image("assets/01-hasil-route-halo-dunia.png", width: 85%),
    placement: none,
    caption: [Tampilan hasil route `/halo-dunia`],
  )
]

=== Menampilkan Seluruh Route
#isi(level: 2)[
  Untuk melihat seluruh route, jalankan perintah berikut \
  #report-code(
    (
      "php artisan route:list",
    ).join("\n"),
    lang: "bash",
  )
   
  Maka akan tampil seluruh route dalam project

  #report-figure(
    image("assets/02-daftar-route-laravel.png", width: 100%),
    placement: none,
    caption: [Daftar route pada aplikasi Laravel],
  )
]



== Latihan 

=== Buatlah route dan view untuk halaman website portfolio yang terdiri dari halaman:

#isi(level: 2)[
  - Home
  - About
  - Education
  - Projects

  #report-code(
    (
      "<a href=\"{{ route('home') }}\">Home</a>",
      "<a href=\"{{ route('about') }}\">About</a>",
      "<a href=\"{{ route('education') }}\">Education</a>",
      "<a href=\"{{ route('projects') }}\">Projects</a>",
    ).join("\n"),
    lang: "html",
  )

  #report-figure(
    image("assets/04-struktur-view-portfolio.png", width: 85%),
    placement: none,
    caption: [Struktur file view website portfolio],
  )

]

=== Blade Templating

#isi(level: 2)[
  Layout `resources/views/layouts/app.blade.php` menyimpan navbar & footer menggunakan `@include`, sedangkan `@yield` untuk judul dan konten halaman.

  #report-code(
    (
      "<title>@yield('title', config('app.name'))</title>",
      "@include('partials.navbar')",
      "",
      "<main>",
      "    @yield('content')",
      "</main>",
      "",
      "@include('partials.footer')",
    ).join("\n"),
    lang: "html",
  )

  Setiap halaman mewarisi layout dengan `@extends`, lalu mengisi judul dan konten melalui `@section`:

  #report-code(
    (
      "@extends('layouts.app')",
      "",
      "@section('title', 'Beranda - Portofolio')",
      "",
      "@section('content')",
      "    <h1>{{ $name }}</h1>",
      "@endsection",
    ).join("\n"),
    lang: "html",
  )

  Seluruh halaman menggunakan navbar dan footer yang sama, sementara konten utama menyesuaikan halaman yang dibuka. 

  #report-figure(
    image("assets/05-navbar-portfolio.png", width: 100%),
    placement: none,
    caption: [Navbar pada halaman website portfolio],
  )
]

=== Memuat Aset dengan `@vite`

#isi(level: 2)[
  CSS dan JavaScript dimuat dari layout utama menggunakan `@vite`:

  #report-code(
    "@vite(['resources/css/app.css', 'resources/js/app.js'])",
    lang: "html",
  )
]

=== Hasil Latihan Portfolio

#isi(level: 2)[
  Berikut tampilan halaman Home, About, Education, dan Projects yang dibuat pada latihan website portfolio.

  #report-figure(
    image("assets/03-hasil-website-portfolio.png", width: 90%),
    placement: none,
    caption: [Tampilan halaman Home website portfolio],
  )

  #report-figure(
    image("assets/06-hasil-portfolio-about.png", width: 90%),
    placement: none,
    caption: [Tampilan halaman About website portfolio],
  )

  #report-figure(
    image("assets/07-hasil-portfolio-education.png", width: 90%),
    placement: none,
    caption: [Tampilan halaman Education website portfolio],
  )

  #report-figure(
    image("assets/08-hasil-portfolio-projects.png", width: 90%),
    placement: none,
    caption: [Tampilan halaman Projects website portfolio],
  )
]

=== Hasil di GitHub

#isi(level: 2)[
  Link Repo: #link("https://github.com/Nouv-UI/PPWL_4_FirstLaravelProject")[Nouv-UI/PPWL_4_FirstLaravelProject].
  )
]

= Kesimpulan

#isi(level: 1)[
  Routing Laravel menghubungkan URL dengan respons aplikasi, sementara parameter, named route, dan route group membantu mengatur navigasi serta pengelompokan route. View dan Blade digunakan untuk menyajikan data, menerapkan kondisi dan perulangan, serta menyusun halaman melalui layout dan partial yang dapat digunakan kembali.

  Pada latihan website portfolio, konsep tersebut diterapkan pada empat halaman yang menggunakan layout bersama, navigasi berbasis named route, dan asset yang dimuat melalui Vite. Pemisahan route, view, dan komponen tampilan menghasilkan struktur halaman yang lebih konsisten dan mudah dikelola.
]

= Daftar Pustaka

#pad(left: 1.2cm)[
  #set par(hanging-indent: 0.75cm)
  #bibliography("references.bib", style: "ieee", title: none)
]
