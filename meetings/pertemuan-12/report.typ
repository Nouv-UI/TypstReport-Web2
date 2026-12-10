#import "../../template/main.typ": make-report, report-figure, report-table, report-code as base-report-code, isi
#import "metadata.typ": metadata

#let report-code(source, lang: "text") = block(breakable: false)[
  #base-report-code(source, lang: lang)
]

#show: doc => make-report(metadata, doc, show-figures: false)

= Tujuan Praktikum

#isi(level: 1)[
  + Mengetahui dan memahami REST API serta penggunaan metode HTTP
  + Mengetahui makna kode status HTTP
  + Menerapkan rate limiting pada endpoint API dan melindungi form contact dari spam
]

= Dasar Teori

== REST API 

#isi(level: 2)[
  REST (Representational State Transfer) merupakan gaya arsitektur untuk membangun sistem terdistribusi. Dalam REST, sumber daya diidentifikasi dan dipertukarkan antara klien dan server melalui representasi yang menggunakan aturan komunikasi yang baku. REST API umumnya memanfaatkan HTTP untuk mengakses sumber daya, meskipun tidak setiap layanan HTTP otomatis memenuhi seluruh prinsip REST @mdn_rest.

  Metode HTTP menyatakan tindakan yang diminta klien terhadap sumber daya. `GET` digunakan untuk mengambil representasi, `POST` untuk mengirimkan data atau memproses sumber daya, `PUT` untuk mengganti representasi, `PATCH` untuk menerapkan perubahan sebagian, dan `DELETE` untuk menghapus sumber daya @mdn_http_methods. Server menyertakan kode status pada respons untuk menjelaskan hasil request. Contohnya, `200 OK` menandakan request berhasil, `404 Not Found` menunjukkan sumber daya tidak ditemukan, dan `422 Unprocessable Entity` dapat digunakan Laravel untuk melaporkan kegagalan validasi pada request JSON @mdn_http_status @laravel_validation.
]

== Route, Controller, dan API Resource Laravel

#isi(level: 2)[
  Pada Laravel, route API menghubungkan metode HTTP dan URI dengan fungsi yang menangani request. Untuk Laravel 12, API routing dapat diaktifkan melalui perintah `php artisan install:api`; route yang didaftarkan pada `routes/api.php` menggunakan prefix `/api` dan kelompok middleware API @laravel_routing. Controller kemudian menangani alur request dan menyiapkan data yang akan dikirimkan kepada klien.

  API Resource merupakan lapisan transformasi antara model atau koleksi model dengan respons JSON. Melalui resource, pengembang dapat memilih atribut yang disajikan dan menyusun struktur respons secara konsisten tanpa harus mengirimkan seluruh atribut model secara langsung. Resource koleksi juga mendukung penyajian sekumpulan data, termasuk metadata yang relevan @laravel_api_resources.
]

== Rate Limiting

#isi(level: 2)[
  Rate limiting adalah pembatasan jumlah request yang dapat dilakukan oleh klien dalam rentang waktu tertentu. Batas dapat ditentukan menggunakan identitas seperti alamat IP atau ID pengguna, sehingga hitungan request dapat dibedakan berdasarkan klien. Mekanisme ini membantu mengendalikan request berulang, misalnya pengiriman spam melalui form kontak, dan menjaga penggunaan layanan API tetap terkendali @laravel_routing.

  Laravel menyediakan konfigurasi rate limiter untuk menentukan jumlah request dan identitas penghitungnya. Aturan tersebut dipasang pada route atau kelompok route melalui middleware `throttle`. Ketika jumlah request melewati batas, Laravel mengembalikan status `429 Too Many Requests`, yang membedakannya dari kegagalan server seperti status 500 @laravel_routing @mdn_http_status.
]

== HTTP Method dan Status Code

#isi(level: 2)[
  Metode HTTP menunjukkan tindakan yang diminta klien, sedangkan kode status menjelaskan hasil request. Contoh metode dan kode status yang digunakan dalam materi praktikum ditampilkan pada tabel berikut.

  #table(
    columns: 3,
    inset: 6pt,
    align: left,
    stroke: 0.5pt,
    [Method / Kode], [Arti], [Contoh],
    [`GET`], [Ambil data], [`GET /api/projects`],
    [`POST`], [Buat data baru], [`POST /contact`],
    [`200 OK`], [Berhasil], [Daftar project],
    [`404 Not Found`], [Data tidak ada], [slug salah],
    [`422 Unprocessable`], [Validasi gagal], [Contact tanpa email],
    [`429 Too Many Requests`], [Kena rate limit], [Request ke-61 dalam semenit],
  )
]

= Hasil dan Pembahasan

== Persiapan Praktikum

#isi(level: 2)[
  Dari direktori utama proyek, jalankan server pada terminal pertama dan periksa route pada terminal kedua:

  #report-code(
    (
      
      "php artisan serve",
      "",
      
      "php artisan route:list --path=api",
    ).join("\n"),
    lang: "bash",
  )
]

== Mengaktifkan API dan Menangani Respons JSON

#isi(level: 2)[
  Jalankan perintah berikut untuk menyiapkan API routing dan Laravel Sanctum:

  #report-code("php artisan install:api", lang: "bash")

  Pada `bootstrap/app.php`, daftarkan file route API:

  #report-code(
    (
      "->withRouting(",
      "    web: __DIR__.'/../routes/web.php',",
      "    api: __DIR__.'/../routes/api.php',",
      "    commands: __DIR__.'/../routes/console.php',",
      "    health: '/up',",
      ")",
    ).join("\n"),
    lang: "php",
  )

  Agar error pada endpoint API dikirim sebagai JSON, atur penanganan exception di file yang sama:

  #report-code(
    (
      "use Illuminate\\Http\\Request;",
      "",
      "->withExceptions(function (Exceptions $exceptions) {",
      "    $exceptions->shouldRenderJsonWhen(fn (Request $request, Throwable $e) =>",
      "        $request->is('api/*') || $request->expectsJson());",
      "})",
    ).join("\n"),
    lang: "php",
  )
]

== Membuat Route API

#isi(level: 2)[
  Daftarkan endpoint di `routes/api.php`. Prefix `/api` ditambahkan otomatis pada route dalam file ini:

  #report-code(
    (
      "use App\\Http\\Controllers\\Api\\CategoryController;",
      "use App\\Http\\Controllers\\Api\\ProjectController;",
      "use App\\Http\\Controllers\\Api\\TechnologyController;",
      "use Illuminate\\Support\\Facades\\Route;",
      "",
      "Route::middleware('throttle:portfolio-api')->group(function () {",
      "    Route::get('/projects', [ProjectController::class, 'index']);",
      "    Route::get('/projects/{project:slug}', [ProjectController::class, 'show']);",
      "    Route::get('/categories', [CategoryController::class, 'index']);",
      "    Route::get('/technologies', [TechnologyController::class, 'index']);",
      "});",
    ).join("\n"),
    lang: "php",
  )
]

== Membuat Controller dan API Resource

#isi(level: 2)[
  Pada `app/Http/Controllers/Api/ProjectController.php`, ambil proyek yang sudah dipublikasikan, muat relasinya, lalu kembalikan koleksi melalui `ProjectResource`:

  #report-code(
    (
      "public function index()",
      "{",
      "    $projects = Project::with(['category', 'technologies'])",
      "        ->where('status', 'published')",
      "        ->latest()",
      "        ->paginate(9);",
      "",
      "    return ProjectResource::collection($projects);",
      "}",
    ).join("\n"),
    lang: "php",
  )

  Buat `app/Http/Resources/ProjectResource.php` untuk memilih field yang dikirim ke klien:

  #report-code(
    (
      "public function toArray(Request $request): array",
      "{",
      "    return [",
      "        'title' => $this->title,",
      "        'slug' => $this->slug,",
      "        'summary' => $this->short_description,",
      "        'thumbnail' => $this->thumbnail ? asset('storage/'.$this->thumbnail) : null,",
      "        'category' => $this->category?->name,",
      "        'technologies' => $this->technologies->pluck('name'),",
      "    ];",
      "}",
    ).join("\n"),
    lang: "php",
  )

  Uji route dan endpoint dari terminal:

  #report-code(
    (
      "php artisan route:list --path=api",
      "curl -H 'Accept: application/json' http://127.0.0.1:8000/api/projects",
      "curl -H 'Accept: application/json' http://127.0.0.1:8000/api/projects/project-saya-ke-1",
      "curl -i http://127.0.0.1:8000/api/projects/tidak-ada",
    ).join("\n"),
    lang: "bash",
  )

  Respons slug yang tidak ditemukan diperiksa dengan status `404`.
]

== Menerapkan Rate Limiting

#isi(level: 2)[
  Pada `app/Providers/AppServiceProvider.php`, definisikan dua named limiter berdasarkan alamat IP:

  #report-code(
    (
      "use Illuminate\\Cache\\RateLimiting\\Limit;",
      "use Illuminate\\Http\\Request;",
      "use Illuminate\\Support\\Facades\\RateLimiter;",
      "",
      "public function boot(): void",
      "{",
      "    RateLimiter::for('portfolio-api', fn (Request $r) =>",
      "        Limit::perMinute(60)->by($r->ip()));",
      "    RateLimiter::for('contact', fn (Request $r) =>",
      "        Limit::perMinute(3)->by($r->ip()));",
      "}",
    ).join("\n"),
    lang: "php",
  )

  Pasang `throttle:portfolio-api` pada kelompok route API dan `throttle:contact` pada route `POST /contact`. Pengujian 61 request dilakukan dari terminal Bash:

  #report-code(
    (
      "for i in $(seq 1 61); do",
      "  curl -s -o /dev/null -w \"request $i: %{http_code}\\n\" \\",
      "    -H 'Accept: application/json' http://127.0.0.1:8000/api/projects",
      "done",
    ).join("\n"),
    lang: "bash",
  )

  Berdasarkan batas tersebut, request ke-61 seharusnya menghasilkan status `429`.
]

== Membuat Form Kontak

#isi(level: 2)[
  Buat migration, model, dan controller melalui terminal:

  #report-code(
    (
      "php artisan make:migration create_contacts_table",
      "php artisan make:model Contact",
      "php artisan make:controller ContactController",
    ).join("\n"),
    lang: "bash",
  )

  Isi file migration di `database/migrations/` dengan kolom berikut, kemudian jalankan `php artisan migrate`:

  #report-code(
    (
      "Schema::create('contacts', function (Blueprint $table) {",
      "    $table->id();",
      "    $table->string('name', 100);",
      "    $table->string('email', 100);",
      "    $table->string('subject', 200)->nullable();",
      "    $table->text('message');",
      "    $table->boolean('is_read')->default(false);",
      "    $table->timestamps();",
      "});",
    ).join("\n"),
    lang: "php",
  )

  Pada `app/Models/Contact.php`, atur field yang dapat disimpan:

  #report-code(
    "protected $fillable = ['name', 'email', 'subject', 'message', 'is_read'];",
    lang: "php",
  )

  Pada `app/Http/Controllers/ContactController.php`, validasi input sebelum menyimpan pesan:

  #report-code(
    (
      "$validated = $request->validate([",
      "    'name' => 'required|max:100',",
      "    'email' => 'required|email|max:100',",
      "    'subject' => 'nullable|max:200',",
      "    'message' => 'required|min:10',",
      "]);",
      "Contact::create($validated);",
      "return back()->with('success', 'Pesan berhasil dikirim. Terima kasih!');",
    ).join("\n"),
    lang: "php",
  )

  Daftarkan route form di `routes/web.php` dan pasang limiter pada route penyimpanan:

  #report-code(
    (
      "Route::get('/contact', [ContactController::class, 'create'])->name('contact');",
      "Route::post('/contact', [ContactController::class, 'store'])",
      "    ->middleware('throttle:contact')",
      "    ->name('contact.store');",
    ).join("\n"),
    lang: "php",
  )

  Form ditempatkan pada `resources/views/contact.blade.php`:

  #report-code(
    (
      "<form action=\"{{ route('contact.store') }}\" method=\"POST\">",
      "    @csrf",
      "    <input name=\"name\">",
      "    <input name=\"email\" type=\"email\">",
      "    <input name=\"subject\">",
      "    <textarea name=\"message\"></textarea>",
      "    <button type=\"submit\">Kirim Pesan</button>",
      "</form>",
    ).join("\n"),
    lang: "html",
  )

  Kirim form berisi data valid empat kali secara berurutan untuk menguji batas `throttle:contact`.
]

#isi(level: 2)[
  #report-figure(
    block(width: 100%)[
      #align(left)[#image("assets/Screenshot 2026-11-27 193720.png", width: 85%)]
    ],
    placement: none,
    caption: [Tampilan form kontak],
  )
]

== Latihan Mandiri

=== Search dan Filter Proyek

#isi(level: 3)[
  Pada `app/Http/Controllers/Api/ProjectController.php`, tambahkan pencarian pada `name` dan `short_description`, serta filter kategori berdasarkan slug:

  #report-code(
    (
      "$search = request('search');",
      "$category = request('category');",
      "",
      "$projects = Project::query()",
      "    ->where('status', 'published')",
      "    ->when($search, function ($query, $search) {",
      "        $query->where(function ($query) use ($search) {",
      "            $query->where('name', 'like', '%'.$search.'%')",
      "                ->orWhere('short_description', 'like', '%'.$search.'%');",
      "        });",
      "    })",
      "    ->when($category, function ($query, $category) {",
      "        $query->whereHas('category', fn ($query) =>",
      "            $query->where('slug', $category));",
      "    })",
      "    ->latest()",
      "    ->paginate(9)",
      "    ->withQueryString();",
      "",
      "return ProjectResource::collection($projects);",
    ).join("\n"),
    lang: "php",
  )

  Uji parameter pencarian dan kategori melalui terminal:

  #report-code(
    (
      "curl -G --data-urlencode 'search=ke 1' http://127.0.0.1:8000/api/projects",
      "curl -G --data-urlencode 'category=slug-kategori-yang-ada' http://127.0.0.1:8000/api/projects",
    ).join("\n"),
    lang: "bash",
  )
]

=== Jumlah Proyek per Kategori

#isi(level: 3)[
  Buat `app/Http/Controllers/Api/CategoryController.php`, lalu hitung relasi proyek menggunakan `withCount`:

  #report-code(
    (
      "$categories = Category::withCount('projects')->get();",
      "return CategoryResource::collection($categories);",
    ).join("\n"),
    lang: "php",
  )

  Pada `app/Http/Resources/CategoryResource.php`, sertakan field berikut:

  #report-code(
    (
      "return [",
      "    'id' => $this->id,",
      "    'name' => $this->name,",
      "    'slug' => $this->slug,",
      "    'projects_count' => $this->projects_count,",
      "];",
    ).join("\n"),
    lang: "php",
  )

  Daftarkan `GET /categories` di `routes/api.php` pada kelompok `throttle:portfolio-api`. Periksa jumlahnya melalui Tinker:

  #report-code(
    (
      "php artisan tinker",
      "Project::where('category_id', 1)->count();",
    ).join("\n"),
    lang: "bash",
  )
]

#isi(level: 3)[
  #report-figure(
    block(width: 100%)[
      #align(left)[#image("assets/Screenshot 2026-11-27 193908.png", width: 100%)]
    ],
    placement: none,
    caption: [Pemeriksaan jumlah proyek pada kategori melalui Tinker],
  )
]

=== Halaman Admin Contacts

#isi(level: 3)[
  Buat `ContactAdminController` di `app/Http/Controllers/` dengan method `index` dan `show`. Method `index` mengambil pesan terbaru dan menampilkan sepuluh data per halaman:

  #report-code(
    "$contacts = Contact::latest()->paginate(10);",
    lang: "php",
  )

  Method `show` mengubah status pesan menjadi sudah dibaca:

  #report-code(
    "$contact->update(['is_read' => true]);",
    lang: "php",
  )

  Daftarkan route pada `routes/web.php` dalam kelompok autentikasi:

  #report-code(
    (
      "Route::prefix('post')->name('post.')->middleware('auth')->group(function () {",
      "    Route::get('/contacts', [ContactAdminController::class, 'index'])",
      "        ->name('contacts.index');",
      "    Route::get('/contacts/{contact}', [ContactAdminController::class, 'show'])",
      "        ->name('contacts.show');",
      "});",
    ).join("\n"),
    lang: "php",
  )

  Tambahkan tautan Messages pada navigasi admin dan tampilkan badge status baca pada daftar pesan.
]

#isi(level: 3)[
  #report-figure(
    block(width: 100%)[
      #align(left)[#image("assets/Screenshot 2026-11-27 193720.png", width: 85%)]
    ],
    placement: none,
    caption: [Tampilan form kontak],
  )
]

=== Card Messages pada Dashboard

#isi(level: 3)[
  Pada `app/Http/Controllers/DashboardController.php`, tambahkan perhitungan berikut di method `index`:

  #report-code(
    (
      "$messageCount = Contact::count();",
      "$unreadCount = Contact::where('is_read', false)->count();",
    ).join("\n"),
    lang: "php",
  )

  Kirim kedua nilai ke `resources/views/posts/dashboard.blade.php`, tambahkan card menggunakan komponen `<x-stat-card>`, lalu sesuaikan kelas `md:grid-cols-4` pada grid agar card Messages dapat ditampilkan.
]

= Kesimpulan

#isi(level: 1)[
  Berdasarkan Praktikum tersebut, dapat disimpulkan bahwa membangun REST API Laravel dengan route, controller, dan API Resource untuk menyajikan data proyek dalam format JSON. Rate limiter pada API dan form kontak membatasi request berulang, dengan HTTP 429 sebagai respons ketika batas terlampaui. Latihan mandiri menambahkan filter proyek, perhitungan jumlah proyek per kategori, pengelolaan pesan kontak, dan ringkasan pesan pada dashboard.
]

= Daftar Pustaka

#pad(left: 1.2cm)[
  #set par(hanging-indent: 0.75cm)
  #bibliography("references.bib", style: "ieee", title: none)
]
