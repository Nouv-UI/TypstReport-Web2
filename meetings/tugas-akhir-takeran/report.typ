#import "../../template/main.typ": make-report, report-figure as base-report-figure, report-table as base-report-table, isi
#import "metadata.typ": metadata

#let report-figure(body, caption: none, placement: auto) = pad(left: 2cm, right: 0pt)[
  #base-report-figure(body, caption: caption, placement: placement)
]

#let report-table(..args) = pad(left: 2cm, right: 0pt)[
  #base-report-table(..args)
]

#show: doc => make-report(metadata, doc)

= Pendahuluan dan Ringkasan Riset

== Anggota Kelompok

#text(size: 9pt)[
  #report-table(
    columns: (2.5fr, 2fr),
    [Nama], [NIM],
    [Atalariq Barra Hadinugraha], [25/557554/SV/26192],
    [Achwan Anwar Hakim], [25/555725/SV/25839],
    [Muhammad Naufal Fitriarto], [25/567748/SV/27252],
    [Akhtar Arami Muhammad Aji], [25/563832/SV/26770],
  )
]

== Latar Belakang

#isi(level: 2)[
  Kopi sudah menjadi bagian dari keseharian masyarakat Indonesia. Konsumsi kopi domestik pada tahun pemasaran 2024/25 diperkirakan mencapai 4,8 juta karung berukuran 60 kg @usda_coffee_annual. Jumlah kedai kopi berjaringan di kota besar tercatat lebih dari 2.950 gerai pada Agustus 2019, hampir tiga kali lipat dibandingkan sekitar 1.000 gerai pada 2016. Angka ini hanya menghitung gerai berjaringan di kota besar dan belum mencakup kedai kopi independen @warta_ekonomi_coffee_shops.

  Survei JakPat pada 6-9 Desember 2024 terhadap 1.155 responden Gen Z mencatat 22% responden tidak mengonsumsi kopi; sekitar 78% mengonsumsinya @katadata_gen_z_coffee. Survei JakPat 2025 terhadap 1.002 responden mencatat 44% menyebut ngopi sebagai ajang berkumpul dan mengobrol dengan teman @swa_coffee_trends_2025. Ngopi tidak berhenti pada soal minuman, tetapi juga menjadi pengalaman yang dibagikan.

  Untuk melihat kebiasaan di lingkungan tim, survei awal dilakukan terhadap 22 responden pencinta kopi: 21 mahasiswa dan 1 pekerja. Sampel ini kecil dan belum mewakili populasi, sehingga angkanya dipakai sebagai gambaran awal @tim_takeran_primary_data. Sebanyak 17 dari 22 responden minum kopi di kafe dan 17 mempertimbangkan rasa atau ulasan orang lain saat memilih. Saat mencari atau membeli biji kopi, 16 bingung karena terlalu banyak pilihan, 11 tidak tahu penjual lokal yang bagus, dan 11 ragu pada kualitas atau kesegaran. Responden mempercayai informasi produk yang lengkap (14), ulasan pembeli lain (13), dan label terverifikasi (12); 21 responden memilih filter pencarian sebagai fitur yang paling dibutuhkan @tim_takeran_primary_data.

  Masalah kedua adalah pelaku usaha kopi kecil sulit dikenal pembeli baru. UMKM menyumbang sekitar 61% PDB dan menyerap 97% tenaga kerja dari lebih dari 64 juta unit usaha @kemenko_umkm_economic_growth. Target digitalisasi 30 juta UMKM dilaporkan tercapai pada Oktober 2024 @katadata_umkm_digitalization. Dua wawancara tim mengonfirmasi tantangan jangkauan media sosial. Seorang penjual biji skala rumahan berkata, "Paling susah tuh kalau promosi di medsos, Mas, soalnya ngikutin algoritmanya susah." Pelaku usaha roastery yang juga memiliki kedai mengandalkan tester dan testimoni serta menyebut jangkauan Instagram terbatas tanpa iklan berbayar @tim_takeran_primary_data. Tim belum mewawancarai pengelola kedai kopi murni, sehingga kebutuhan khusus kedai belum terpetakan.

  Masalah ketiga, pengalaman ngopi belum memiliki ruang khusus. Ulasan tersebar di berbagai platform umum. Belum ada tempat yang menyimpan pengalaman ngopi pribadi sekaligus mempertemukannya dengan komunitas dan UMKM lokal. Survei awal belum menguji kebiasaan mencatat dan berbagi pengalaman ngopi; hal tersebut kemudian diuji melalui usability testing.

  Dari ketiga masalah itu dirancang Takeran, aplikasi mobile komunitas pencinta kopi dengan konsep serupa Letterboxd untuk film. Pengguna dapat mencatat setiap sesi ngopi di rumah, kafe, atau tempat lain; membangun diary dan profil rasa; melihat aktivitas teman; serta menjelajah kafe, roastery, dan biji lokal. Pemilik usaha dapat mengklaim halaman usahanya secara gratis. Dalam rancangan ini, UMKM lokal berarti kedai kopi independen dan roastery kopi lokal skala mikro dan kecil di Indonesia, di luar gerai waralaba dan jaringan besar. Aplikasi tidak memproses transaksi. Misinya adalah membangun komunitas pencinta kopi yang membumi dan ramah pada UMKM kopi lokal.

  Survei awal belum menguji kebiasaan mencatat kopi, penulisan ulasan, fitur sosial, dan kebutuhan pemilik untuk mengklaim halaman. Tim juga belum mewawancarai pengelola kedai kopi murni maupun penikmat kopi. Hal-hal tersebut diperlakukan sebagai asumsi rancangan dan diuji melalui usability testing.
]

== Tujuan

#isi(level: 2)[
  + Mengidentifikasi kebutuhan dan kendala penikmat kopi muda dan pelaku usaha kopi lokal dalam menemukan, memilih, dan membagikan pengalaman ngopi melalui survei terhadap 22 responden dan wawancara dengan 2 pelaku usaha.
  + Merancang antarmuka aplikasi mobile Takeran yang memuat log ngopi, diary dan profil, jelajah kafe dan biji lokal, feed teman, serta halaman usaha yang dapat diklaim pemilik dalam alur yang sederhana.
  + Menguji kebergunaan rancangan terhadap 9 responden dalam satu iterasi terfokus dengan ukuran success rate, waktu per tugas, misclick, SEQ, dan SUS.
]

== Pemetaan SDG

#isi(level: 2)[
  Takeran dikaitkan dengan SDG 8, Pekerjaan Layak dan Pertumbuhan Ekonomi, khususnya Target 8.3 tentang kewirausahaan, formalisasi, dan pertumbuhan UMKM @un_sdg_goal_8. UMKM menyumbang 61,07% PDB dan menyerap 97% tenaga kerja nasional @kemenko_umkm_economic_growth. Takeran mendukung visibilitas UMKM kopi lokal melalui halaman usaha yang dapat diklaim gratis dan tautan Roasted by ke roastery pemasok. Fitur Coffee Wallet menampilkan persentase belanja pengguna ke UMKM lokal.

  Pemetaan ini merupakan pandangan perancang tentang arah kontribusi proyek. Dampak ekonomi yang sebenarnya belum diukur.
]

== Rekapitulasi Pelaksanaan Riset

#isi(level: 2)[
  Tahap Empathize memakai dua metode: survei dan wawancara. Hasilnya diolah menjadi empathy map, affinity map, dan tiga kunci permasalahan.
]

#text(size: 8pt)[
  #report-table(
    columns: (1.2fr, 1fr, 3.5fr),
    [Metode], [Jumlah], [Keterangan],
    [Survei Google Form], [22 responden], [Kriteria: ngopi minimal 2 kali seminggu (tidak diperiksa di formulir). 21 responden mahasiswa dan 1 pekerja; 18 responden berusia 18-22 tahun.],
    [Wawancara pelaku usaha], [2 narasumber], [Pelaku usaha rumahan yang menjual biji dan bubuk sejak akhir 2025, dikerjakan bersama keluarga; serta pelaku usaha roastery yang juga memiliki kedai dan dibantu karyawan.],
    [Waktu], [Survei 29-30 November 2026; wawancara 1-2 Desember 2026], [Data primer tim Takeran.],
  )
]

#isi(level: 2)[
  Nama dan kontak responden maupun narasumber tidak dicatat. Hasil survei menggambarkan penikmat muda, bukan semua penikmat kopi. Sebanyak 8 dari 22 responden (36%) minum kopi dua kali seminggu atau kurang, sehingga kriteria sampel tidak ketat. Belum ada wawancara dengan pengelola kedai kopi murni dan penikmat. Kebiasaan mencatat log, ulasan sosial, dan fitur komunitas belum diuji melalui survei awal dan diuji lewat usability testing @tim_takeran_primary_data.
]

=== Angka Kunci Survei

#text(size: 8pt)[
  #report-table(
    columns: (3fr, 2.2fr),
    [Temuan], [Hasil],
    [Minum kopi di kafe atau coffee shop], [17 dari 22],
    [Frekuensi: setiap hari; 3-4 kali seminggu; 1-2 kali seminggu; kurang dari sekali], [8; 6; 5; 3],
    [Pernah membeli biji atau bubuk (rutin atau beberapa kali)], [11 dari 22],
    [Belum pernah membeli tetapi tertarik], [10 dari 22],
    [Mempertimbangkan rasa atau ulasan orang lain (satu opsi gabungan)], [17 dari 22],
    [Mempertimbangkan harga], [12 dari 22],
    [Kesulitan: terlalu banyak pilihan], [16 dari 22],
    [Kesulitan: tidak tahu penjual lokal yang bagus], [11 dari 22],
    [Kesulitan: ragu pada kualitas atau kesegaran], [11 dari 22],
    [Pemicu percaya: informasi produk lengkap], [14 dari 22],
    [Pemicu percaya: ulasan pembeli lain], [13 dari 22],
    [Pemicu percaya: label terverifikasi], [12 dari 22],
    [Fitur paling dibutuhkan: filter], [21 dari 22],
    [Fitur lain: kuis selera, peta, kontak WhatsApp, informasi kafein], [10; 10; 7; 4 dari 22],
    [Minat membeli dari UMKM lokal (skala 1-5)], [Rata-rata 4,05; skor 4 atau 5: 14 dari 22],
    [Kegunaan aplikasi daftar penjual (skala 1-5)], [Rata-rata 3,95; skor 4 atau 5: 18 dari 22],
  )
]

== Empathy Map

#isi(level: 2)[
  Dua empathy map dibuat untuk dua pengguna. Untuk Doni, penikmat kopi, dasarnya hanya survei karena belum ada wawancara penikmat. Untuk Pak Imam, pelaku usaha, dasarnya wawancara dua narasumber. Pak Imam adalah persona fiktif yang disintesis dari kedua wawancara. Poin tanpa kutipan atau angka berasal dari sintesis tim dan diuji dalam usability testing.

  *Doni.* Ia membutuhkan informasi metode seduh, asal, jenis, dan tanggal roasting; pernyataan itu muncul pada saran terbuka seorang responden survei. Ia bingung memilih karena pilihan terlalu banyak (16 dari 22) dan tidak tahu penjual lokal yang bagus (11 dari 22). Ia memikirkan kualitas dan kesegaran kopi (11 dari 22), menimbang rasa atau ulasan orang lain (17 dari 22), minum kopi di kafe (17 dari 22), serta membandingkan harga sebelum membeli (12 dari 22). Tujuannya menemukan kopi, kafe, dan biji lokal yang segar serta cocok dengan seleranya.

  *Pak Imam.* Pelaku usaha rumahan berkata, "Yang ngerjain ya masih keluarga sendiri, saling bantu dari mulai ngolah sampai bungkusin." Ia juga berkata, "Akunnya kan masih baru, jadi postingan kita tuh sering tenggelam," dan "jadinya ya muter-muter di kenalan aja." Pertanyaan yang paling sering datang adalah stok. Ia mengabarkan stok melalui status WhatsApp dan belum mengeluarkan biaya untuk iklan. Pelaku usaha roastery dan kedai menyebut pelanggan belum memahami perbedaan jenis dan kualitas kopi, sementara pertanyaan harga, jenis, roasting, rasa, serta stok menumpuk di DM dan WhatsApp. Tujuan keduanya adalah dikenal pembeli baru dan menjawab pertanyaan berulang dengan lebih mudah @tim_takeran_primary_data.
]

= Analisis Kompetitor dan Sintesis Masalah

== Competitive Audit

#isi(level: 2)[
  Tim membandingkan Takeran dengan 19 produk. Empat pembanding utama adalah Letterboxd (log, diary, profil, rekap), Untappd (check-in minuman dan tempat), Google Maps (pencarian lokasi dan ulasan umum), dan Beanhunter (komunitas kafe kopi). Lima belas pembanding tambahan adalah Sruput.id, NGOPII, Paspor Kopi, Beany, Roasters, CafeConnections, BeanBench, Cupper Log, NgopiYuk, Ngopi, Vereda, joe.coffee, Fore Coffee, Strava, dan Goodreads.

  Penilaian bersumber dari dokumentasi resmi atau halaman toko aplikasi. "Tidak\*" berarti fitur tidak ditemukan pada daftar fitur resmi yang diperiksa dan belum diuji langsung di aplikasi. "Belum terkonfirmasi" berarti belum ada bukti resmi yang memadai.
]

#text(size: 7pt)[
  #report-table(
    columns: (1.8fr, 0.9fr, 1fr, 1.2fr, 1.6fr, 1.5fr),
    [Indikator], [Takeran], [Letterboxd], [Untappd], [Google Maps], [Beanhunter],
    [Log pengalaman satu per satu], [Direncanakan], [Ya], [Ya], [Sebagian: timeline dan ulasan tempat], [Sebagian: ulasan dan berbagi kafe],
    [Rating setengah bintang], [Direncanakan], [Ya], [Sebagian: kelipatan 0,25], [Tidak\*: bintang bulat], [Tidak: skala 1-10],
    [Diary dan profil pribadi], [Direncanakan], [Ya], [Ya], [Sebagian: timeline dan daftar], [Sebagian: riwayat ulasan],
    [Feed teman], [Direncanakan], [Ya], [Ya], [Tidak: follow dihentikan Sep. 2025], [Sebagian: feed pengguna],
    [Jelajah dengan peta], [Direncanakan], [Tidak\*], [Sebagian: venue terdekat], [Ya], [Ya],
    [Filter fasilitas dan metode seduh], [Direncanakan], [Tidak\*], [Tidak\*], [Sebagian: fasilitas umum, tanpa metode seduh], [Sebagian: filter alat dan roaster],
    [Halaman bisnis yang bisa diklaim], [Direncanakan], [Tidak\*], [Ya, berbayar], [Ya, gratis], [Ya],
    [Rekap tahunan atau bulanan], [Direncanakan], [Ya, Pro berbayar], [Ya], [Sebagian: ringkasan perjalanan, bukan kopi], [Belum terkonfirmasi],
    [Statistik pengeluaran ngopi], [Direncanakan], [Tidak\*], [Tidak\*], [Tidak\*], [Tidak\*],
    [Fokus kopi dan UMKM lokal], [Direncanakan], [Tidak (film)], [Tidak (bir dan minuman lain)], [Tidak (umum)], [Sebagian: kafe independen global],
    [Bahasa Indonesia], [Direncanakan], [Tidak], [Tidak], [Ya], [Tidak\*],
  )
]

== Temuan Kompetitor dan Peluang Inovasi

#isi(level: 2)[
  *Letterboxd.* Pengguna mencatat film, memberi rating dan ulasan, lalu melihat diary, profil, dan aktivitas teman. Kelebihannya adalah log satu per satu, rating setengah bintang, diary, feed teman, dan rekap tahunan (Pro berbayar). Kekurangannya: fokus pada film, tidak ditemukan peta, filter fasilitas, halaman bisnis yang dapat diklaim, atau dukungan Bahasa Indonesia.

  *Untappd.* Pengguna melakukan check-in minuman di tempat, memberi rating, dan melihat feed teman. Kelebihannya adalah log, diary, feed teman, rekap, venue terdekat, dan halaman bisnis. Kekurangannya: rating berkelipatan 0,25, berfokus pada bir dan minuman lain, halaman bisnis berbayar, serta tidak berbahasa Indonesia.

  *Google Maps.* Kelebihannya adalah peta, pencarian lokasi, filter fasilitas umum, halaman bisnis gratis, dan Bahasa Indonesia. Kekurangannya, catatan tidak khusus kopi (tanpa metode seduh atau asal biji), rating berupa bintang bulat, dan fitur follow antarpengguna dihentikan sejak September 2025.

  *Beanhunter.* Kelebihannya adalah peta, halaman bisnis, filter alat dan roaster, serta cakupan kafe independen global. Kekurangannya: skala rating 1-10, rekap belum terkonfirmasi, dan tidak ditemukan dukungan Bahasa Indonesia.

  Tiga celah pasar muncul. Pertama, produk lokal yang beririsan seperti Sruput.id, NGOPII, dan Paspor Kopi sudah ada; posisi Takeran bukan "satu-satunya". Kombinasi log sesi ngopi tiga tipe, feed teman, katalog kedai dan roastery independen, serta Coffee Wallet dalam satu antarmuka Bahasa Indonesia yang gratis belum ditemukan. Kedua, peta umum belum menjawab kebutuhan kopi seperti metode seduh dan asal biji. Ketiga, aplikasi luar negeri umumnya berbahasa Inggris atau membatasi statistik, fitur sosial, maupun halaman bisnis di balik paket berbayar. Di antara aplikasi log kopi yang diperiksa, hanya Cupper Log yang berbahasa Indonesia.
]

== Problem Statement

#isi(level: 2)[
  Penikmat kopi muda di Yogyakarta, seperti Doni, membutuhkan cara mudah untuk menemukan dan memilih kopi, kafe, serta biji lokal yang cocok dengan selera. Mereka mengandalkan rasa dan ulasan orang lain saat memilih (17 dari 22), tetapi kewalahan oleh banyaknya pilihan (16), ragu pada kualitas atau kesegaran (11), dan tidak tahu penjual lokal yang bagus (11). Pengalaman ngopi mudah terlupa dan belum memiliki ruang khusus untuk dibagikan. Di sisi lain, pelaku usaha kopi kecil seperti Pak Imam perlu dikenal pembeli baru, tetapi promosi mereka tenggelam di media sosial dan pertanyaan yang sama terus berulang.
]

== Persona

#isi(level: 2)[
  Kedua persona bersifat fiktif. Persona Doni disintesis dari pola survei, sedangkan persona Pak Imam disintesis dari pola wawancara. Tidak ada nama usaha atau foto narasumber asli.
]

#text(size: 8pt)[
  #report-table(
    columns: (1.2fr, 2fr, 2.5fr),
    [Aspek], [Doni], [Pak Imam],
    [Sebutan], [Penikmat yang suka mencoba], [Pemilik roastery dan kedai kecil],
    [Profil], [21 tahun, mahasiswa, Yogyakarta], [33 tahun, pemilik roastery sekaligus kedai di Yogyakarta, dibantu beberapa karyawan],
    [Kepribadian], [Penasaran, sosial, hemat], [Ulet, ramah, hemat biaya],
    [Bio], [Sering minum kopi di kafe bersama teman. Mulai tertarik menyeduh sendiri dan membeli biji dari penjual lokal.], [Menjual biji, minuman kopi, dan minuman non-kopi. Promosi lewat Instagram, WhatsApp, dan Google Maps; pelanggan baru datang dari unggahan dan rekomendasi pelanggan lama.],
    [Tujuan], [Menemukan kopi, kafe, dan biji lokal yang segar serta sesuai selera; memiliki catatan kopi yang pernah dicoba.], [Dikenal pembeli baru tanpa iklan berbayar. Calon pembeli memahami produk dan ketersediaan sebelum menghubungi.],
    [Kebutuhan], [Filter (21 dari 22), informasi produk lengkap (14), ulasan (13), tanda informasi tepercaya (12), dan cara mengingat apa yang sudah dicoba.], [Mengelola informasi usaha dengan cepat dan tanpa biaya, menjawab pertanyaan umum tanpa mengetik berulang, dan mengetahui siapa yang tertarik pada produk.],
    [Frustrasi], [Terlalu banyak pilihan (16), ragu kesegaran (11), tidak tahu penjual lokal yang bagus (11).], [Jangkauan Instagram terbatas tanpa iklan, persaingan tinggi, dan pertanyaan pelanggan menumpuk.],
    [Peran di Takeran], [Mencatat log, membangun diary dan profil, mengikuti teman, menjelajah kafe dan biji, melihat Coffee Wallet dan Aftertaste.], [Mengklaim halaman usaha gratis, mengedit info dan menu, membalas ulasan, dan melihat insight sederhana.],
  )
]

#isi(level: 2)[
  Peran Pak Imam ditampilkan sebagai satu layar konsep (Dashboard pemilik) tanpa alur prototype penuh. Karena itu, fitur klaim, balasan ulasan, dan insight masih bersifat konseptual.
]

== Journey Map As-Is

#isi(level: 2)[
  Journey map menggambarkan kondisi sebelum ada Takeran. Skala emosi: 1 paling negatif, 3 netral, dan 5 paling positif.

  *Doni, mencari kopi atau tempat ngopi baru.* Doni ingin menemukan kopi atau kafe yang cocok tanpa lama mencari, lalu mengingat dan menceritakannya kepada teman. Pain point pada tiga tahap awal bersumber dari survei saat mencari atau membeli biji kopi. Pencarian kafe, skor emosi, dan kebiasaan setelah ngopi merupakan interpretasi tim yang diuji melalui usability testing.
]

#text(size: 7.5pt)[
  #report-table(
    columns: (1.1fr, 2.4fr, 2.4fr, 0.5fr, 2.4fr),
    [Tahap], [Aktivitas], [Pain point], [Emosi], [Peluang],
    [Muncul keinginan], [Ingin ngopi atau diajak teman.], [Tidak tahu penjual lokal yang bagus (11).], [4], [Satu tempat untuk menemukan kafe, roastery, dan biji lokal.],
    [Mencari], [Mencari di Google Maps, Instagram, atau bertanya kepada teman.], [Terlalu banyak pilihan (16), informasi tersebar.], [2], [Pencarian dan filter yang rapi, tempat yang ramai di teman.],
    [Memilih], [Membandingkan harga dan menimbang ulasan.], [Ragu kualitas atau kesegaran (11).], [3], [Informasi tempat lengkap dan ulasan komunitas.],
    [Ngopi], [Datang ke kafe atau menyeduh di rumah.], [Informasi metode seduh dan asal sering kurang.], [5], [Cara cepat mencatat sesi ngopi.],
    [Setelahnya], [Bercerita ke teman, kadang lupa nama kopi atau tempatnya.], [Belum ada ruang menyimpan pengalaman dan favorit.], [3], [Menyimpan pengalaman dan rekap pribadi.],
  )
]

#isi(level: 2)[
  *Pak Imam, menjangkau pembeli baru.* Pak Imam ingin biji dan kedainya ditemukan pembeli baru tanpa iklan berbayar, serta ingin calon pembeli memahami produknya sebelum menghubungi. Bukti wawancara paling kuat ada pada tahap Awareness dan Consideration. Tahap lain dan skor emosi merupakan sintesis dan estimasi tim.
]

#text(size: 7.5pt)[
  #report-table(
    columns: (1.1fr, 2.4fr, 2.4fr, 0.5fr, 2.4fr),
    [Tahap], [Aktivitas], [Pain point], [Emosi], [Peluang],
    [Awareness], [Promosi lewat Instagram; pembeli datang dari Instagram, WhatsApp, rekomendasi, dan Google Maps.], [Jangkauan terbatas tanpa iklan, persaingan tinggi.], [2], [Halaman usaha yang dapat ditemukan tanpa iklan.],
    [Consideration], [Calon pembeli bertanya lewat DM tentang harga, jenis, roasting, asal, rasa, dan stok.], [Pertanyaan menumpuk, pelanggan belum memahami perbedaan kualitas.], [2], [Halaman produk dan menu lengkap.],
    [Acquisition], [Memesan lewat WhatsApp atau Instagram.], [Belum ada keluhan spesifik yang tercatat.], [3], [Kontak langsung dari halaman usaha.],
    [Service], [Menyiapkan biji segar dan menyerahkannya.], [Belum tergali.], [4], [Informasi ketersediaan yang ringkas.],
    [Loyalty], [Meyakinkan pembeli dengan rekomendasi, tester, dan testimoni.], [Testimoni belum tercatat rapi di satu tempat.], [4], [Ulasan dan profil usaha sebagai testimoni tersimpan.],
  )
]

== How Might We

#isi(level: 2)[
  + Bagaimana membantu penikmat kopi menemukan dan memilih kopi, kafe, atau biji lokal yang cocok dengan selera tanpa merasa kewalahan? Dasarnya: pilihan terlalu banyak (16 dari 22), tidak tahu penjual lokal yang bagus (11), dan ragu pada kualitas (11).
  + Bagaimana membantu penikmat kopi mengingat dan membagikan pengalaman ngopi agar berguna bagi diri sendiri dan orang lain? Dasarnya: rasa atau ulasan orang lain dipertimbangkan oleh 17 dari 22 responden dan ulasan pembeli membuat 13 responden percaya. Nilai mencatat dan berbagi belum diuji pada survei awal.
  + Bagaimana membantu UMKM kopi lokal lebih mudah ditemukan penikmat baru dengan usaha sekecil mungkin? Dasarnya: wawancara dua pelaku usaha dan minat mendukung produk lokal dari 14 dari 22 responden.

  Tidak ada HMW yang menyebut fitur tertentu.
]

= Perancangan Solusi

== Brainstorming

#isi(level: 2)[
  Tim mengumpulkan 20 ide untuk tiga HMW. Untuk HMW 1 (menemukan dan memilih yang cocok), ide meliputi filter jarak, harga, fasilitas, dan metode seduh; peta kafe dan roastery terdekat; bagian Ramai di teman; pencarian dengan kata sehari-hari seperti "manis" atau "tidak asam"; dua pertanyaan selera saat onboarding; serta rekomendasi dari Four Favorites dan log.

  Untuk HMW 2 (mencatat dan berbagi), ide meliputi log ngopi tiga tipe (Kafe, Homebrew, Lainnya) dengan kolom wajib minimal; rating setengah bintang, ulasan, foto, dan tag; diary dan profil ringkas dengan Four Favorites; feed Mengikuti dan Sekitar, tab Aktivitas, like, komentar, dan follow; wishlist; badge pencapaian; Aftertaste sebagai rekap bulanan dan tahunan; Coffee Passport sebagai koleksi cap kafe dan roastery; serta Coffee Wallet untuk pengeluaran dan persentase belanja ke UMKM lokal.

  Untuk HMW 3 (UMKM lebih mudah ditemukan), ide meliputi Halaman Tempat dan Kopi yang dapat diklaim pemilik secara gratis, penanda "Diklaim pemilik", Roasted by untuk hubungan kafe dengan roastery pemasok, balasan ulasan oleh pemilik, serta dashboard pemilik dengan insight sederhana (konsep).

  Ide yang ditunda sampai di luar MVP: kafein versus tidur, catatan reaksi tubuh, program tumbler, list kurasi, berbagi ke media sosial, bahasa Inggris dan Indonesia, transaksi di aplikasi, alur lengkap pemilik, serta moderasi dan verifikasi admin. Ide dikelompokkan menjadi enam tema: cari dan saring, personalisasi, catat dan simpan, komunitas, rekap dan makna, serta dukungan UMKM.
]

== Affinity Diagram

#isi(level: 2)[
  Catatan temuan dikelompokkan menjadi enam klaster:
]

#text(size: 8pt)[
  #report-table(
    columns: (1.4fr, 4fr),
    [Klaster], [Isi],
    [A. Kebanjiran pilihan], [Bingung memilih karena terlalu banyak pilihan (16 dari 22); filter paling dibutuhkan (21); membandingkan harga (12). Saran terbuka: tambahkan metode seduh, asal, jenis, dan tanggal roasting.],
    [B. Butuh bukti dari orang lain], [Rasa atau ulasan menjadi pertimbangan (17); ulasan pembeli membuat percaya (13); ragu kualitas atau kesegaran (11); label terverifikasi membuat percaya (12).],
    [C. Ingin dekat dengan yang lokal], [Tidak tahu penjual lokal yang bagus (11); minat mendukung UMKM lokal rata-rata 4,05 dan 14 dari 22 memberi skor 4 atau 5; 10 responden belum pernah membeli biji tetapi tertarik.],
    [D. Usaha kecil susah dijangkau], [Postingan akun baru tenggelam, pembeli hanya berputar di kenalan, jangkauan Instagram terbatas tanpa iklan, dan persaingan bisnis kopi tinggi.],
    [E. Pertanyaan berulang di sisi penjual], [Stok paling sering ditanya dan sering berubah. Pertanyaan harga, jenis, roasting, dan rasa menumpuk di DM dan WhatsApp. Pelanggan belum memahami perbedaan jenis dan kualitas.],
    [F. Ngopi sebagai aktivitas bersama], [44% Gen Z menyebut ngopi sebagai ajang berkumpul (JakPat 2025, n = 1.002); 17 dari 22 responden minum kopi di kafe. Kebiasaan mencatat dan berbagi belum diuji pada survei awal.],
  )
]

#report-figure(
  grid(
    columns: 3,
    gutter: 4pt,
    image("assets/01-affinity-a.jpg", width: 100%),
    image("assets/02-affinity-b.jpg", width: 100%),
    image("assets/03-affinity-c.jpg", width: 100%),
    image("assets/04-affinity-d.jpg", width: 100%),
    image("assets/05-affinity-e.jpg", width: 100%),
    image("assets/06-affinity-f.jpg", width: 100%),
  ),
  placement: none,
  caption: [Affinity diagram di FigJam: enam klaster temuan riset (A-F).],
)

#isi(level: 2)[
  Tiga kunci permasalahan adalah: (1) pilihan banyak, rasa percaya sedikit; penikmat kewalahan memilih dan ragu pada kualitas, sementara bukti yang dipercaya adalah pengalaman orang lain (klaster A dan B); (2) kopi lokal sulit ditemukan dari dua sisi; penikmat tidak tahu penjual lokal yang bagus dan UMKM sulit menjangkau pembeli baru serta terbebani pertanyaan berulang (klaster C, D, dan E); (3) pengalaman ngopi tersebar dan tidak tersimpan; belum ada ruang khusus kopi untuk mencatat dan berbagi (klaster F).
]

== Prioritisasi Solusi

=== Penilaian D-F-V

#isi(level: 2)[
  Tiap solusi dinilai pada skala 1-5. Desirability mengukur seberapa jauh solusi menjawab kebutuhan pengguna, feasibility mengukur kelayakan dibuat dalam waktu proyek, dan viability mengukur keberlanjutan. Total adalah jumlah ketiganya. Nilai ditetapkan bersama berdasarkan data survei, wawancara, dan cakupan prototype.
]

#text(size: 8pt)[
  #report-table(
    columns: (0.6fr, 3fr, 0.6fr, 0.6fr, 0.6fr, 0.8fr),
    [No.], [Solusi], [D], [F], [V], [Total],
    [S1], [Log ngopi 3 tipe], [4], [4], [4], [12],
    [S2], [Halaman Tempat dan Kopi], [5], [4], [4], [13],
    [S3], [Jelajah: pencarian, filter, peta, Ramai di teman], [5], [4], [4], [13],
    [S4], [Diary, profil, Four Favorites, wishlist], [4], [4], [4], [12],
    [S5], [Feed, Aktivitas, like, komentar, follow], [3], [3], [4], [10],
    [S6], [Klaim halaman pemilik dan balas ulasan], [4], [3], [5], [12],
    [S7], [Roasted by], [3], [4], [4], [11],
    [S8], [Coffee Wallet], [3], [3], [4], [10],
    [S9], [Aftertaste, rekap bulanan dan tahunan], [4], [3], [4], [11],
    [S10], [Coffee Passport], [3], [3], [4], [10],
    [S11], [Badge pencapaian], [3], [4], [3], [10],
    [S12], [Onboarding selera], [3], [4], [3], [10],
    [S13], [Dashboard pemilik], [3], [2], [4], [9],
    [S14], [Estimasi kafein], [2], [3], [2], [7],
  )
]

#isi(level: 2)[
  Dasar desirability: filter dibutuhkan 21 dari 22 responden, informasi produk lengkap 14 dari 22, peta dan kuis selera masing-masing 10 dari 22, dan informasi kafein hanya 4 dari 22. Nilai sosial feed dan kebiasaan mencatat belum diuji lewat survei, sehingga diuji di Maze.
]

=== Prioritas MoSCoW

#text(size: 8pt)[
  #report-table(
    columns: (1fr, 4fr),
    [Kelompok], [Solusi],
    [Must], [S1 sampai S5. S5 dinaikkan ke Must karena menjadi inti sosial produk.],
    [Should], [S6 sampai S12. S6 masuk Should karena MVP tidak memuat alur verifikasi admin.],
    [Could], [S13 dan S14.],
    [Won't], [Ide di luar MVP yang disebut di atas.],
  )
]

== Information Architecture

#isi(level: 2)[
  Navigasi bawah memuat lima item tanpa label teks: Beranda, Jelajah, tombol + Log di tengah, Aktivitas, dan Profil. Tab aktif ditandai warna utama dan titik kecil. Selain itu, terdapat onboarding saat pertama kali membuka aplikasi.
]

#text(size: 8pt)[
  #report-table(
    columns: (1.4fr, 4fr),
    [Bagian], [Isi],
    [Onboarding], [Layar selamat datang, dua pertanyaan selera, dan pilihan kopi atau tempat yang pernah dicoba. Dua langkah terakhir dapat dilewati.],
    [Beranda], [Tab Mengikuti dan Sekitar atau Populer. Pengguna baru tanpa following hanya melihat Sekitar atau Populer. Kartu log memuat foto, nama kopi, tempat, rating, suka, dan komentar. Detail log membuka komentar dan profil penulis.],
    [Jelajah], [Kolom cari, chip filter (jarak, harga, fasilitas, metode seduh), bagian Ramai di teman, daftar atau peta. Hasil membuka Halaman Tempat atau Halaman Kopi.],
    [Halaman Tempat], [Foto, rating rata-rata dan histogram, penanda Diklaim pemilik, Roasted by, alamat dengan tombol Buka di Google Maps, tautan media sosial, tab Overview, Menu, Galeri, dan Ulasan. Menu hanya menandai Tersedia, tanpa angka stok.],
    [Halaman Kopi], [Foto, nama, roastery, asal, proses, tingkat sangrai, harga, ulasan, tempat yang menyajikan, tombol Log dan Wishlist.],
    [+ Log], [Pilihan tipe tempat: Kafe, Homebrew, atau Lainnya (warkop, burjo, angkringan, dan sejenisnya). Formulir tiap tipe memiliki satu kolom wajib.],
    [Aktivitas], [Tiga tab: Teman, Kamu, Masuk (suka, komentar, follower baru, badge).],
    [Profil], [Header, chip identitas (maksimal 2), Four Favorites, dan tab Diary, Ulasan, Wishlist, Passport, Statistik. Statistik memuat Coffee Wallet dan tautan ke Aftertaste bulanan dan tahunan.],
    [Dashboard pemilik], [Satu layar konsep: jumlah dilihat, ulasan terbaru dengan tombol Balas, dan tombol Edit info.],
  )
]

#report-figure(
  image("assets/07-information-architecture.png", width: 82%),
  placement: none,
  caption: [Sitemap Information Architecture Takeran (FigJam).],
)

== User Flow

#isi(level: 2)[
  Ada enam flow. Dalam diagram, persegi menunjukkan layar, bentuk membulat menunjukkan aksi pengguna, dan belah ketupat menunjukkan keputusan.

  *F1, Onboarding.* Pengguna membuka aplikasi, melihat layar selamat datang, lalu mengetuk Mulai. Dua pertanyaan selera dan pemilihan kopi yang pernah dicoba dapat dilewati; jalur apa pun berakhir di Beranda.

  *F2, Log ngopi (flow utama prototype).* Pengguna mengetuk + Log dan memilih tipe tempat. Pada Log Kafe, tempat wajib dipilih; bila belum ada di katalog, pengguna menambahkan tempat baru. Bila sudah ada, pengguna dapat memilih menu dan harga terisi otomatis tetapi dapat diubah. Pada Log Homebrew, hanya nama kopi yang wajib, sedangkan metode seduh dan resep opsional. Pada Log Lainnya, pengguna menulis teks bebas atau memilih saran isian dan semua kolom opsional. Rating 0,5-5, suka, ulasan, foto, tag, dan privasi (Publik atau Hanya saya) bersifat opsional. Jika kolom wajib kosong, pesan kesalahan muncul pada kolom tersebut. Setelah disimpan, log tampil di Detail log dan Diary.

  *F3, Jelajah dan cari kafe.* Pengguna mencari dengan mengetik, memilih filter, membuka peta, atau mengetuk kartu Ramai di teman. Jika tidak ada hasil, tampil keadaan kosong dengan saran mengubah filter. Pada Halaman Tempat, pengguna dapat menyimpan ke Wishlist, mengetuk Log (tempat terisi otomatis), membuka Roasted by, membaca ulasan, membuka Google Maps, atau membuka media sosial kedai.

  *F4, Sosial dan Aktivitas.* Pengguna yang belum mengikuti siapa pun hanya melihat tab Sekitar atau Populer. Dari kartu log, pengguna membuka Detail log untuk memberi suka, menulis komentar, mengikuti penulis lewat profilnya, atau melaporkan (tampilan saja).

  *F5, Profil, Coffee Wallet, Passport, dan Aftertaste.* Dari Profil, pengguna membuka Passport atau Statistik. Jika belum ada log berharga, Statistik mengajak pengguna mengisi harga. Jika ada, pengguna membuka Aftertaste bulanan atau tahunan lalu mengetuk Bagikan Story.

  *F6, Pemilik mengklaim halaman (konsep).* Pemilik membuka Halaman Tempat, mengetuk Klaim halaman ini, mengisi formulir sederhana, lalu masuk ke Dashboard pemilik. Flow ini hanya berupa diagram ringkas dan satu layar konsep.
]

#report-figure(
  grid(
    columns: 2,
    gutter: 6pt,
    image("assets/08-user-flow-onboarding.png", width: 100%),
    image("assets/09-user-flow-owner-claim.png", width: 100%),
    image("assets/10-user-flow-onboarding-detail.png", width: 100%),
  ),
  placement: none,
  caption: [User flow F1: Onboarding dan F6: Pemilik mengklaim halaman.],
)

#report-figure(
  grid(
    columns: 2,
    gutter: 6pt,
    image("assets/11-user-flow-log-upper.png", width: 100%),
    image("assets/12-user-flow-log-lower.png", width: 100%),
  ),
  placement: none,
  caption: [User flow F2: Log ngopi (bagian atas lalu bawah).],
)

#report-figure(
  grid(
    columns: 2,
    gutter: 6pt,
    image("assets/13-user-flow-explore-left.png", width: 100%),
    image("assets/14-user-flow-explore-right.png", width: 100%),
  ),
  placement: none,
  caption: [User flow F3: Jelajah dan cari kafe (bagian kiri lalu kanan).],
)

#report-figure(
  grid(
    columns: 2,
    gutter: 6pt,
    image("assets/15-user-flow-social.png", width: 100%),
    image("assets/16-user-flow-profile.png", width: 100%),
  ),
  placement: none,
  caption: [User flow F4: Sosial dan Aktivitas, serta F5: Profil, Coffee Wallet, Passport, dan Aftertaste.],
)

#isi(level: 2)[
  Versi resolusi penuh seluruh diagram tersedia di FigJam (Lampiran A).
]

= Purwarupa Antarmuka

== Ringkasan Purwarupa

#isi(level: 2)[
  Prototype dibuat di Figma dengan fidelitas tinggi. Aplikasi dirancang menggunakan Material Design 3 dan branding Takeran agar mudah dibangun kemudian di Flutter. Prototype yang dapat diklik hanya mencakup alur penikmat; alur pemilik usaha hanya berupa satu layar konsep.
]

== UI Style Guide dan Design System

#isi(level: 2)[
  File Figma memakai dua halaman utama: fondasi dan komponen, serta layar inti. Komponen disusun dengan Atomic Design, dari token dan mode variabel ke atom, molekul, lalu organisme.
]

#text(size: 8pt)[
  #report-table(
    columns: (1.2fr, 3fr),
    [Lapisan], [Contoh komponen],
    [Atom], [Avatar, PassportStamp, Button, Chip.],
    [Molekul], [NavItem, SocialLinks, EditorialMenuRow, DiaryRow.],
    [Organisme], [NavBar ikon saja setinggi 56 px, TopAppBar, SwissStatStrip.],
  )
]

#isi(level: 2)[
  Tema warna final bernama Oat & Forest: hijau hutan `#2F5D46`, sekunder `#A64B1B`, dan permukaan krem `#F6F2EA`. Teks utama `#1E1713` memiliki kontras 15,84:1 terhadap permukaan. Tema dipilih setelah membandingkan Swiss Obsidian & Amber serta Warm Sand & Clay Moss. Kanvas Aftertaste memakai warna gelap `#1F1814` untuk bulanan dan `#16261E` untuk tahunan.

  Tipografi memakai Fraunces untuk judul dan angka statistik (ukuran 44, 28, 22, dan 16), serta Plus Jakarta Sans untuk teks antarmuka (ukuran 14, 13, 12, dan 11). Ikon memakai Lucide ukuran 24 px dengan ketebalan garis seragam, ditambah ikon vektor Instagram, TikTok, dan Threads.

  Logo final adalah Monogram T-Scoop: huruf T, mangkuk seduh, dan setetes kopi. Logo ini dipilih dari tiga kandidat: Takaran Funnel, Monogram T-Scoop, dan Tiga Taker.
]

== Wireframe Low-Fidelity dan UI High-Fidelity

#isi(level: 2)[
  Wireframe low-fidelity disusun lebih dahulu di halaman terpisah pada file Figma. Wireframe hanya memuat tata letak: kotak abu-abu untuk gambar, garis untuk teks, serta posisi tombol dan navigasi, tanpa warna, tipografi, atau foto. Tahap ini dipakai untuk memeriksa urutan konten dan posisi aksi utama. Setelah tata letak disepakati, wireframe diubah menjadi UI high-fidelity dengan tema Oat & Forest, tipografi Fraunces dan Plus Jakarta Sans, foto, dan komponen yang sama dengan design system.

  Perbandingan berikut menunjukkan wireframe di sebelah kiri dan UI hi-fi di sebelah kanan pada enam layar. Tata letak, urutan konten, dan posisi aksi utama dipertahankan. Perubahan dari lo-fi ke hi-fi terutama pada identitas visual: warna, tipografi, foto, serta keadaan komponen, misalnya chip filter Colokan aktif pada layar Jelajah dan kartu cangkir 14 pada Aftertaste.
]

#report-figure(
  image("assets/17-wireframe-home.jpg", width: 80%),
  placement: none,
  caption: [Beranda: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)
#report-figure(
  image("assets/18-wireframe-cafe-log.jpg", width: 80%),
  placement: none,
  caption: [Log Kafe: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)
#report-figure(
  image("assets/19-wireframe-place-page.jpg", width: 80%),
  placement: none,
  caption: [Halaman Tempat: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)
#report-figure(
  image("assets/20-wireframe-explore.jpg", width: 80%),
  placement: none,
  caption: [Jelajah, peta, dan filter: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)
#report-figure(
  image("assets/21-wireframe-log-detail.jpg", width: 80%),
  placement: none,
  caption: [Detail log: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)
#report-figure(
  image("assets/22-wireframe-aftertaste.jpg", width: 80%),
  placement: none,
  caption: [Aftertaste bulanan: wireframe low-fidelity (kiri) dan UI high-fidelity (kanan).],
)

#text(size: 8pt)[
  #report-table(
    columns: (1.2fr, 2.5fr, 2.5fr),
    [Layar], [Hal yang dipertahankan], [Penambahan di hi-fi],
    [Beranda], [Tab Mengikuti dan Sekitar, Ramai di teman, kartu log, navigasi bawah lima ikon.], [Logo, foto kafe dan kopi, rating, jumlah suka, label kota.],
    [Log Kafe], [Tempat, Menu, Tanggal, rating bintang, ulasan, foto, tag, privasi, tombol Simpan.], [Contoh Kedai Senja dan Es Kopi Susu Aren Rp22.000, warna rating dan tombol.],
    [Halaman Tempat], [Foto utama, nama, rating dan histogram, Roasted by, tautan media sosial, tab, menu unggulan.], [Penanda Diklaim pemilik, data rating, foto galeri.],
    [Jelajah: peta dan filter], [Kolom cari, chip filter, peta, kartu hasil dengan tombol.], [Chip Colokan aktif, penanda peta, jarak, jumlah log.],
    [Detail log], [Penulis, rating, ulasan, suka, komentar berbalas, kolom komentar.], [Lencana Penulis, chip identitas, isi komentar.],
    [Aftertaste bulanan], [Bilah progres, foto bulat, judul, empat statistik, tombol bagikan.], [Kanvas gelap, judul rekap, angka cangkir, persentase UMKM.],
  )
]

== Penjelasan Fitur Utama

#isi(level: 2)[
  Fitur utama sistem sesuai prioritas Must pada D-F-V adalah:
  + *Log ngopi tiga tipe (Kafe, Homebrew, Lainnya).* Pengguna mencatat satu sesi dengan satu kolom wajib per tipe, lalu menambahkan rating setengah bintang, ulasan, foto, tag, dan privasi.
  + *Halaman Tempat dan Halaman Kopi.* Memuat rating rata-rata dan histogram, menu dan harga, Roasted by, alamat dengan tombol Buka di Google Maps, tautan media sosial, serta tombol Log dan Wishlist.
  + *Jelajah.* Pencarian, filter (jarak, harga, fasilitas, metode seduh), tampilan peta, dan bagian Ramai di teman.
  + *Diary dan profil.* Diary log pribadi, Four Favorites, chip identitas, Wishlist, serta tab Passport dan Statistik.
  + *Feed dan komunitas.* Tab Mengikuti dan Sekitar, Aktivitas, suka, komentar, dan follow.
  + *Fitur pendukung (Should).* Coffee Wallet menampilkan pengeluaran dan persentase belanja ke UMKM lokal. Coffee Passport menyimpan cap kafe dan roastery. Aftertaste merangkum aktivitas bulanan dan tahunan. Halaman usaha dapat diklaim pemilik secara gratis, dengan Dashboard pemilik sebagai layar konsep.
]

== Layar dalam Prototype

#isi(level: 2)[
  Layar inti mencakup Beranda, Jelajah dan filter, Halaman Tempat, Log Kafe, pilih tipe log, Detail log, Profil, Passport, Statistik, serta Aftertaste bulanan dan tahunan. Untuk uji Maze, beberapa layar dipecah menjadi frame bertahap (misalnya pemilihan kafe, menu, rating, dan ulasan pada Log Kafe) agar tiap langkah tercatat. Tab Aktivitas, tombol Google Maps, dan tautan media sosial dibiarkan tidak interaktif selama tes agar peserta fokus pada lima tugas.
]

#report-figure(
  grid(
    columns: 4,
    gutter: 5pt,
    image("assets/23-prototype-home.jpg", width: 100%),
    image("assets/24-prototype-log-type.jpg", width: 100%),
    image("assets/25-prototype-cafe-log.jpg", width: 100%),
    image("assets/26-prototype-explore.jpg", width: 100%),
    image("assets/27-prototype-place-page.jpg", width: 100%),
    image("assets/28-prototype-log-detail.jpg", width: 100%),
    image("assets/29-prototype-profile.jpg", width: 100%),
    image("assets/30-prototype-aftertaste.jpg", width: 100%),
  ),
  placement: none,
  caption: [Layar inti prototype hi-fi di Figma (tema Oat & Forest).],
)

#isi(level: 2)[
  Tautan prototype Figma, FigJam, dan laporan Maze dicantumkan pada Lampiran A.
]

== Analisis Desain Karya

=== Target Pengguna dan Pemangku Kepentingan

#isi(level: 2)[
  Pengguna utama adalah penikmat kopi rutin berusia 18-25 tahun di Yogyakarta, terutama mahasiswa yang sering ngopi di kafe dan mulai menyeduh sendiri (persona Doni). Pengguna sekunder adalah pelaku usaha kopi kecil, yaitu roastery dan kedai (persona Pak Imam), yang mengklaim halaman usahanya. Pengguna lebih luas mencakup home brewer, barista, penggemar kopi spesialti, dan khalayak umum.
]

#text(size: 8pt)[
  #report-table(
    columns: (1.5fr, 2fr, 2.8fr),
    [Pemangku kepentingan], [Peran], [Kepentingan],
    [Penikmat kopi], [Pengguna utama], [Menemukan dan mencatat kopi yang cocok.],
    [UMKM kafe dan roastery], [Pengguna sekunder, pemilik halaman], [Dikenal pembeli baru dan menjawab pertanyaan umum.],
    [Barista dan pekerja kopi], [Pengguna, penyumbang info], [Berbagi pengetahuan dan membangun reputasi.],
    [Komunitas kopi], [Penyumbang katalog dan ulasan], [Ruang berbagi.],
    [Tim pengembang], [Perancang dan pembuat], [Produk yang berguna dan bisa diuji.],
  )
]

=== Batasan Rancangan

#isi(level: 2)[
  Yang ada dalam rancangan: log tiga tipe tempat, diary, profil, chip identitas, Four Favorites, badge, Halaman Tempat dan Kopi yang dapat diklaim, Jelajah (cari, filter, peta, Ramai di teman), feed, like, komentar, follow, wishlist, Coffee Wallet, Coffee Passport, Aftertaste, dan Roasted by. Lokasi di Halaman Tempat berupa alamat dan tautan Buka di Google Maps. Dashboard pemilik berupa satu layar konsep. Estimasi kafein hanya pelengkap dan tidak diuji.

  Yang belum ada: peta tertanam di Halaman Tempat, flow lengkap pemilik, kafein versus tidur, catatan reaksi tubuh, transaksi dan pembayaran, verifikasi admin dan moderasi, list kurasi, berbagi, program tumbler, bahasa Inggris, dan versi web.
]

=== Platform dan Teknologi (Usulan)

#isi(level: 2)[
  Usulan awal ini belum diputuskan tim. Aplikasi mobile dibuat dengan Flutter agar satu basis kode melayani Android dan iOS. Backend menggunakan Firebase atau PostgreSQL. Peta di Jelajah menggunakan Google Maps API, sedangkan Halaman Tempat cukup menautkan ke aplikasi Google Maps. Foto disimpan di cloud storage. Design system memakai Material Design 3 dengan branding Takeran.
]

=== Skenario Penggunaan

#isi(level: 2)[
  + *Doni mencatat log di kafe.* Doni minum es kopi susu di Kedai Senja. Ia membuka Takeran, mengetuk + Log, memilih Kafe dan Kedai Senja, memilih menu (harga terisi otomatis), memberi 4 bintang, lalu menyimpan. Log muncul di Diary dan feed temannya.
  + *Doni mencari kafe lewat teman.* Di Jelajah, Doni melihat Ramai di teman dan membuka Warung Lintang. Ia melihat menu, ulasan, dan tautan lokasi di Google Maps, lalu menyimpannya ke Wishlist.
  + *Pak Imam mengklaim halaman.* Pak Imam menemukan halaman kedainya dari log pengguna, mengklaim halaman, memperbarui info, membalas ulasan, dan melihat insight sederhana (konsep).
]

=== UX Laws

#text(size: 8pt)[
  #report-table(
    columns: (1.1fr, 2fr, 3.2fr),
    [Hukum], [Isi singkat], [Penerapan di Takeran],
    [Jakob's Law], [Pengguna membawa ekspektasi dari aplikasi yang sering dipakai.], [Anatomi diary, Four Favorites, dan histogram rating mengikuti Letterboxd; profil ringkas dan navigasi bawah tanpa label mengikuti Threads; rekap visual Aftertaste mengikuti Spotify.],
    [Fitts's Law], [Target besar dan dekat lebih cepat dijangkau.], [Navigasi bawah 56 px dengan tombol + berukuran 44 x 44 px di tengah. Tombol Simpan Log berada di zona ibu jari kanan bawah. Target sentuh minimal 44 x 44 px, termasuk tombol Back.],
    [Hick's Law], [Semakin sedikit pilihan awal, semakin cepat keputusan.], [Alur mencatat dibagi menjadi tiga tipe (Kafe, Homebrew, Lainnya) dengan satu kolom wajib. Chip filter Jelajah dikelompokkan dalam satu baris horizontal.],
    [Miller's Law], [Memori kerja terbatas sekitar 5-7 butir.], [Chip identitas maksimal 2, Four Favorites berisi 4 item, tab profil maksimal 5, dan pemisah baris 1 px tanpa kotak bersarang.],
    [Zeigarnik Effect], [Progres yang belum tuntas mendorong pengguna kembali.], [Coffee Passport menampilkan progres 3 dari 12 cap dengan cap terkunci berwarna abu-abu. Aftertaste menautkan rekap bulanan ke tahunan.],
  )
]

= Pengujian dan Evaluasi

== Tujuan dan Metode

#isi(level: 2)[
  Pengujian bertujuan mengukur kebergunaan prototype pada alur utama penikmat dan menemukan masalah kebergunaan dalam satu iterasi terfokus. Metodenya unmoderated remote usability test di Maze, dengan prototype Figma yang telah dihubungkan untuk lima skenario. Satu study memuat 25 blok: sambutan dan persetujuan, lima mission dengan satu pertanyaan SEQ untuk tiap mission, kuesioner SUS, tiga pertanyaan terbuka, dan penutup. Laporan Maze diunduh pada 10 Desember 2026.
]

== Profil Responden

#isi(level: 2)[
  Study dijawab oleh 9 responden melalui tautan Maze. Kriteria perekrutan adalah pengguna muda yang rutin ngopi, dengan sasaran usia 18-25 tahun. Maze mencatat responden secara anonim dan laporan tidak memuat usia atau pekerjaan, sehingga laporan ini tidak mencantumkan data tersebut. Nama maupun foto responden tidak digunakan.
]

== Skenario dan Tugas Pengujian

#text(size: 7.5pt)[
  #report-table(
    columns: (0.5fr, 2fr, 2fr, 2.4fr),
    [No.], [Skenario], [Keberhasilan], [Jalur ideal],
    [T1], ["Kamu baru minum es kopi susu di Kedai Senja. Catat sesi ini dengan rating 4 dan pastikan harganya tercatat."], [Log tersimpan dengan tempat, menu (harga otomatis atau disesuaikan), dan rating 4.], [Beranda, + Log, Kafe, pilih kafe, pilih menu, bintang 4, ulasan, Simpan.],
    [T2], ["Cari kafe terdekat yang punya colokan, lalu simpan ke Wishlist."], [Status Wishlist tersimpan di Halaman Tempat.], [Jelajah, chip Colokan, pilih Kedai Senja, ketuk Wishlist.],
    [T3], ["Cari rekap ngopimu bulan Desember, lalu bagikan ke Instagram Story."], [Rekap Aftertaste Desember terbuka dan lembar bagikan terbuka.], [Profil, gulir, kartu Aftertaste Desember, Bagikan Story.],
    [T4], ["Beri suka dan komentar di log temanmu."], [Suka dan komentar terkirim.], [Beranda, kartu Sinta, suka, kolom komentar, Kirim.],
    [T5], ["Cek roastery pemasok biji di Kedai Senja, lalu lihat koleksi cap kafe yang sudah kamu kunjungi."], [Bottom sheet Roasted by terbuka dan tab Coffee Passport terbuka.], [Halaman Tempat, Roasted by, Profil, tab Passport.],
  )
]

#isi(level: 2)[
  Instruksi tugas tidak menyebut label tombol yang harus diketuk. Pada T3, posisi gulir tidak terbaca Maze, sehingga keberhasilan ditetapkan pada layar lembar bagikan. Tempat terdekat pada T2 sengaja tidak memiliki colokan agar filter bermakna.
]

== Rekapitulasi Hasil Maze

#isi(level: 2)[
  Semua tugas diselesaikan oleh seluruh responden yang mengerjakannya, tanpa responden yang menyerah (drop-off 0%). Perbedaan kemudahan terlihat pada misclick rate dan SEQ. Maze menampilkan T5 dalam dua blok karena satu blok sempat tersembunyi bagi sebagian peserta: satu responden pada blok pertama dan delapan pada blok kedua. Kedua blok dicantumkan apa adanya.
]

#text(size: 7pt)[
  #report-table(
    columns: (2fr, 0.7fr, 0.9fr, 0.7fr, 0.9fr, 1.1fr, 0.8fr),
    [Tugas], [Responden], [Success rate], [Drop-off], [Misclick rate], [Durasi rata-rata], [SEQ (1-7)],
    [T1 Catat sesi di kafe], [9], [100%], [0%], [41,3%], [53,8 detik], [5,9],
    [T2 Cari kafe bercolokan, simpan Wishlist], [9], [100%], [0%], [32,5%], [27,5 detik], [5,7],
    [T3 Lihat rekap Desember, bagikan], [9], [100%], [0%], [65,8%], [45,4 detik], [4,8],
    [T4 Suka dan komentar di log teman], [9], [100%], [0%], [34,5%], [73,2 detik], [5,9],
    [T5 Roasted by dan Passport (blok 1)], [1], [100%], [0%], [73,9%], [38,8 detik], [5,0],
    [T5 Roasted by dan Passport (blok 2)], [8], [100%], [0%], [66,7%], [67,0 detik], [4,0],
  )
]

#isi(level: 2)[
  Pembagian direct success dan indirect success tidak tersedia pada ekspor laporan, sehingga yang dilaporkan adalah success rate Maze. Heatmap untuk lima layar disajikan pada subbab berikut.
]

== Heatmap Interaksi

#isi(level: 2)[
  Heatmap Maze menampilkan sebaran ketukan responden pada layar prototype. Warna merah menandai area yang paling sering diketuk, sedangkan biru menandai ketukan yang jarang. Lima layar dipilih karena dilalui pada tugas dengan misclick rate tertinggi, yaitu T3 dan T5, serta T1 yang dimulai dari Beranda.
]

#report-figure(
  grid(
    columns: 3,
    gutter: 6pt,
    image("assets/31-heatmap-home.jpg", width: 100%),
    image("assets/32-heatmap-place-page.jpg", width: 100%),
    image("assets/33-heatmap-profile.jpg", width: 100%),
    image("assets/34-heatmap-aftertaste.jpg", width: 100%),
    image("assets/35-heatmap-share-sheet.jpg", width: 100%),
  ),
  placement: none,
  caption: [Heatmap interaksi pada Beranda, Halaman Tempat, Profil, Aftertaste Desember, dan lembar bagikan.],
)

#isi(level: 2)[
  Pada Beranda, ketukan paling padat berada di navigasi bawah, terutama tombol + Log dan ikon lonceng; hanya sebagian kecil berada pada kartu Ramai di teman. Pada Halaman Tempat, ketukan menyebar ke nama kedai, lencana klaim pemilik, baris Pernah ke sini, dan tab di bawahnya, selain tombol Wishlist dan navigasi bawah. Sebaran yang lebar menunjukkan responden mencari sasaran sebelum menemukannya.

  Pada Profil, ketukan terkumpul di bagian atas dan kartu Aftertaste di dasar layar. Ketukan pada kartu baru terjadi setelah responden menggulir, sejalan dengan dugaan bahwa kartu Aftertaste sulit ditemukan. Pada layar Aftertaste, ketukan mengarah ke pojok kanan atas dan bagian bawah layar, bukan ke tombol bagikan. Lembar bagikan tidak memuat ketukan karena merupakan layar tujuan tugas T3.
]

== Hasil Kuesioner SUS

#isi(level: 2)[
  Sembilan responden mengisi kuesioner SUS. Ekspor laporan memuat sembilan dari sepuluh item, yaitu item 1-9. Skor di bawah dihitung dari sembilan item menggunakan rumus SUS (item ganjil: jawaban dikurangi 1; item genap: 5 dikurangi jawaban), lalu diskalakan ke 0-100. Hasilnya merupakan perkiraan, bukan skor SUS penuh.
]

#text(size: 8pt)[
  #report-table(
    columns: (0.5fr, 3fr, 1.2fr, 1.2fr),
    [Item], [Pernyataan], [Rata-rata jawaban (1-5)], [Sumbangan skor (0-4)],
    [1], [Saya rasa saya akan sering menggunakan aplikasi ini.], [4,11], [3,11],
    [2], [Saya merasa aplikasi ini terlalu rumit.], [2,89], [2,11],
    [3], [Saya merasa aplikasi ini mudah digunakan.], [3,67], [2,67],
    [4], [Saya rasa saya membutuhkan bantuan orang teknis.], [3,11], [1,89],
    [5], [Fitur-fitur terintegrasi dengan baik.], [3,89], [2,89],
    [6], [Terlalu banyak ketidakkonsistenan.], [2,78], [2,22],
    [7], [Kebanyakan orang akan cepat belajar.], [3,56], [2,56],
    [8], [Aplikasi ini sangat membingungkan.], [2,44], [2,56],
    [9], [Saya sangat percaya diri menggunakan aplikasi.], [3,67], [2,67],
  )
]

#report-figure(
  image("assets/36-sus-response-chart.jpg", width: 90%),
  placement: none,
  caption: [Sebaran jawaban pernyataan SUS pada laporan Maze (item 1-9).],
)

#isi(level: 2)[
  Jumlah sumbangan skor adalah 21,68 dari maksimum 36. Perkiraan skor SUS adalah 21,68 dibagi 36, dikali 100, yaitu 60,2. Skor ini berada di bawah rata-rata acuan 68. Pada item 4, empat dari sembilan responden setuju atau sangat setuju bahwa mereka membutuhkan bantuan orang teknis. Pada item 2, enam dari sembilan responden menjawab netral bahwa aplikasi terlalu rumit.
]

== Jawaban Pertanyaan Terbuka

#isi(level: 2)[
  Jawaban merupakan bukti awal dari 9 responden dan tidak dapat digeneralisasi.

  *H1: apakah responden akan mencatat setiap sesi ngopi.* Lima responden menjawab positif, dua netral, dan dua negatif. Alasan positif antara lain, "sangat membantu untuk memonitoring pengeluaran dan seberapa banyak ngopi di setiap bulannya" dan "ingin mengetahui kopi dan kafe mana aja yang pernah dicoba". Alasan negatif dan netral antara lain, "tidak begitu penting mencatat kegiatan ngopi yang saya lakukan" dan "80% ngopiku di rumah". Satu responden menyarankan akses lewat web karena enggan mengunduh aplikasi.

  *H2: apakah log teman membantu memutuskan tempat ngopi.* Delapan responden menjawab positif dan satu negatif. Alasannya antara lain, "bisa menjadi referensi terkait tempat ngopi lain" dan "sebagai testimony". Seorang responden menjawab, "mungkin iya, karena aku kurang tahu tempat kayak kafe, jadi ikut aja yang udah pernah diakses teman".

  *H3: apakah Aftertaste, ringkasan pengeluaran, dan koleksi cap membuat tertarik mencoba kafe atau roastery lokal.* Delapan responden menjawab positif dan satu netral. Dua jawaban menyebut kebutuhan nyata: "kesulitan mencari pemasok biji kopi untuk homebrew di area Jogja" dan "bisa mengetahui UMKM mana aja yang beansnya digunakan oleh kafe tersebut".
]

== Analisis Usability Issues

#isi(level: 2)[
  + *Rekap Aftertaste sulit ditemukan (T3).* Semua responden berhasil, tetapi misclick rate 65,8% dan SEQ 4,8. Kemungkinan penyebabnya adalah kartu Aftertaste berada di bawah tab Profil dan baru terlihat setelah menggulir.
  + *Dua tujuan dalam satu tugas (T5).* Misclick rate 66,7%-73,9%, SEQ terendah 4,0 untuk 8 responden, dan durasi 67 detik. Responden perlu membuka bottom sheet Roasted by lalu berpindah ke tab Passport. Tautan Roasted by dan tab Passport kurang menonjol.
  + *Mencatat log membutuhkan banyak ketukan (T1).* Misclick rate 41,3% dan durasi 53,8 detik pada alur enam layar. Responden perlu memilih kafe, menu, lalu rating.
  + *Komentar memakan waktu paling lama (T4).* Durasi 73,2 detik karena tugas memuat dua aksi dan mengetik komentar. SEQ 5,9 menunjukkan tugas tetap dinilai mudah.
  + *Sebagian responden merasa butuh bantuan.* Skor SUS perkiraan 60,2 dan rata-rata item 4 adalah 3,11.
  + *Nilai mencatat log belum merata.* Empat dari sembilan responden tidak positif pada H1.
]

== Rekomendasi Perbaikan Desain

#isi(level: 2)[
  Kelompok hanya menyusun rekomendasi dan tidak mengubah prototype.
]

#text(size: 7pt)[
  #report-table(
    columns: (0.4fr, 1.3fr, 1.2fr, 2.6fr, 1.2fr),
    [No.], [Masalah], [Bukti], [Rekomendasi], [Frame terkait],
    [1], [Rekap Aftertaste sulit ditemukan], [T3: misclick 65,8%, SEQ 4,8], [Tampilkan kartu Aftertaste di bagian atas tab Statistik dan beri tautan dari Beranda atau Profil tanpa menggulir.], [14 Profil, 16 Statistik, 16b Aftertaste],
    [2], [Roasted by dan tab Passport kurang menonjol], [T5: misclick 66,7%-73,9%, SEQ 4,0, durasi 67 detik], [Tampilkan Roasted by sebagai tautan bergaris atau chip, dan beri tab Passport label atau penanda pada tab Profil.], [07a Halaman Tempat, 07c Sheet Roasted by, 15 Passport],
    [3], [Alur log kafe panjang], [T1: misclick 41,3%, durasi 53,8 detik], [Gabungkan langkah memilih menu dan rating, atau tampilkan menu populer kafe di bagian atas.], [10p Pilih Kafe, 10m Pilih Menu, 10r Rating],
    [4], [Pengguna butuh bantuan], [SUS perkiraan 60,2; item 4 rata-rata 3,11], [Tambahkan petunjuk singkat saat pertama kali membuka + Log dan tab Profil.], [04 Beranda, 09 Pilih tipe, 14 Profil],
    [5], [Kolom komentar kurang terlihat], [T4: durasi 73,2 detik], [Beri kolom komentar yang selalu tampak di bawah layar dan tombol Kirim yang kontras.], [13b Detail log, 13c Komentar],
    [6], [Nilai mencatat belum jelas bagi sebagian pengguna], [H1: 4 dari 9 tidak positif], [Tonjolkan manfaat rekap dan pengeluaran pada onboarding. Pertimbangkan versi web pada pengembangan lanjutan.], [Onboarding 01-03],
  )
]

== Kesimpulan

#isi(level: 1)[
  Survei terhadap 22 responden dan wawancara dengan dua pelaku usaha menunjukkan tiga masalah: penikmat kewalahan memilih dan ragu pada kualitas, pelaku usaha kopi kecil sulit dikenal pembeli baru, dan pengalaman ngopi belum memiliki tempat khusus. Ketiganya dijawab dengan Takeran, aplikasi mobile yang menggabungkan log ngopi, diary, jelajah, feed teman, dan halaman usaha yang dapat diklaim.

  Benchmarking terhadap 19 produk menunjukkan produk lokal yang beririsan sudah ada. Kombinasi log sesi ngopi tiga tipe, feed teman, katalog usaha independen, dan Coffee Wallet dalam satu antarmuka Bahasa Indonesia yang gratis belum ditemukan. Penilaian D-F-V dan MoSCoW menempatkan log, halaman tempat dan kopi, jelajah, diary dan profil, serta feed sebagai fitur wajib MVP.

  Prototype hi-fi dengan Material Design 3 dan tema Oat & Forest telah disusun untuk alur penikmat, didahului wireframe low-fidelity. Alur pemilik usaha baru berupa satu layar konsep.

  Pengujian Maze terhadap 9 responden menunjukkan seluruh tugas dapat diselesaikan (success rate 100% dan drop-off 0%). Masalah kebergunaan terbesar ada pada penemuan rekap Aftertaste (T3) dan tugas Roasted by dan Passport (T5), dengan misclick rate di atas 65%. Skor SUS perkiraan 60,2 berada di bawah 68. Jawaban terbuka menunjukkan fitur sosial dan rekap diterima cukup baik (8 dari 9 positif pada H2 dan H3), sedangkan kebiasaan mencatat belum merata (5 dari 9 positif pada H1).

  Hal yang masih terbuka meliputi sampel survei kecil dan didominasi mahasiswa, hanya 9 responden Maze, serta belum adanya wawancara dengan pengelola kedai murni dan penikmat. Langkah berikutnya adalah menerapkan rekomendasi perbaikan, mewawancarai pengelola kedai dan penikmat, lalu mulai membangun versi Flutter.
]

= Lampiran

== Lampiran A. Tautan

#text(size: 8pt)[
  #report-table(
    columns: (2.5fr, 3.5fr),
    [Artefak], [Tautan],
    [File Figma Takeran-App (Low-Fi Wireframe, Design System, UI Design, Prototype)], [#link("https://www.figma.com/design/iHrLlj3BvqFtf8FxW4nfzS/Takeran-App")[Buka file Figma]],
    [FigJam: affinity map, IA, user flow, D-F-V], [#link("https://www.figma.com/board/Su1xcZXau34FW5WLJeBMSP/Figjam---Emphatize")[Buka FigJam]],
    [Laporan hasil pengujian Maze], [#link("https://app.maze.co/report/Takeran-UT/VmNSUkRXLlCNctXo3R-jb_59Ti_P-OFj/intro")[Buka laporan Maze]],
  )
]

== Lampiran B. Pembagian Kontribusi Anggota

#text(size: 8pt)[
  #report-table(
    columns: (1.6fr, 1.5fr, 3fr),
    [Anggota], [Peran utama], [Kontribusi],
    [Atalariq Barra Hadinugraha], [Koordinator, penyusun proposal], [Latar belakang, tujuan dan SDG, benchmarking, D-F-V, Information Architecture, user flow, penyusunan proposal, ekspor FigJam.],
    [Achwan Anwar Hakim], [Define dan pengujian], [Persona, journey map, HMW, rencana dan pelaksanaan usability testing Maze, wiring prototype T1-T5.],
    [Muhammad Naufal Fitriarto], [Design system dan UI], [Design system Atomic, tema Oat & Forest, logo, UI hi-fi, analisis desain karya.],
    [Akhtar Arami Muhammad Aji], [Empathize dan Ideate], [Riset dan affinity map, brainstorming, bahan IA dan user flow, layar pelengkap Figma.],
  )
]

== Lampiran C. Instrumen Survei

#isi(level: 2)[
  Survei awal memuat 19 pertanyaan berikut (Google Form):

  + Berapa usiamu saat ini?
  + Apa kegiatan utamamu saat ini?
  + Seberapa sering kamu minum kopi?
  + Kopi seperti apa yang biasa kamu minum?
  + Pernahkah kamu membeli biji atau bubuk kopi untuk diseduh sendiri?
  + Di mana biasanya kamu membeli biji atau bubuk kopi?
  + Hal apa yang paling kamu pertimbangkan saat memilih biji kopi?
  + Apa kesulitan yang kamu alami saat mencari atau membeli biji kopi?
  + Seberapa tertarik kamu membeli biji kopi dari UMKM lokal Yogyakarta?
  + Apa yang membuatmu percaya pada penjual biji kopi?
  + Bayangkan aplikasi yang memuat daftar penjual biji kopi UMKM di Yogyakarta. Datanya diperiksa admin. Kamu dapat mencari dan menyaring biji kopi, melihat profil penjual, lalu menghubungi penjual lewat WhatsApp. Tidak ada transaksi di aplikasi.
  + Seberapa berguna aplikasi seperti itu bagimu?
  + Fitur mana yang paling kamu butuhkan?
  + Seberapa sering kamu memperhatikan jumlah kafein yang kamu minum?
  + Pernahkah kamu mengalami keluhan setelah minum kopi?
  + Apakah kamu punya kondisi yang membuatmu perlu membatasi kopi?
  + Jika ada pengingat batas kafein harian di aplikasi, seberapa mungkin kamu memakainya?
  + Saran dan harapan untuk aplikasi.
  + Apakah kamu bersedia ikut uji coba prototype?
]

== Lampiran D. Kuesioner SUS

#isi(level: 2)[
  Skala 1 (sangat tidak setuju) sampai 5 (sangat setuju):

  + Saya rasa saya akan sering menggunakan aplikasi ini.
  + Saya merasa aplikasi ini terlalu rumit.
  + Saya merasa aplikasi ini mudah digunakan.
  + Saya rasa saya membutuhkan bantuan orang teknis untuk menggunakan aplikasi ini.
  + Saya merasa fitur-fitur di aplikasi ini terintegrasi dengan baik.
  + Saya merasa ada terlalu banyak ketidakkonsistenan pada aplikasi ini.
  + Saya rasa kebanyakan orang akan cepat belajar menggunakan aplikasi ini.
  + Saya merasa aplikasi ini sangat membingungkan.
  + Saya merasa sangat percaya diri menggunakan aplikasi ini.
  + Saya perlu belajar banyak hal sebelum bisa menggunakan aplikasi ini.
]

== Lampiran E. Transkrip Wawancara dan Data Survei

#isi(level: 2)[
  Transkrip berikut dicantumkan tanpa nama narasumber dan tanpa nama usaha. Ejaan diperbaiki seperlunya, isi tidak diubah. Data survei disebut tersedia sebagai berkas terpisah (Survei-Takeran-Anonim.xlsx) dengan 22 baris jawaban; kolom nama, kontak, peran, dan waktu pengisian telah dihapus. Berkas tersebut tidak disertakan dalam ekspor dokumen sumber.
]

=== Narasumber 1. Pelaku Usaha Rumahan

#isi(level: 3)[
  *Ceritakan sedikit tentang usaha Anda: sejak kapan, apa yang dijual, siapa yang membantu?* "Usaha kopi ini baru jalan dari akhir tahun 2025 kemarin, Mas. Yang dijual sekarang ada dua macam, kopi yang masih bentuk biji sama yang udah digiling bubuk. Karena masih baru mulai dan skalanya rumahan, yang ngerjain ya masih keluarga sendiri aja, saling bantu dari mulai ngolah sampai bungkusin."

  *Pembeli biasanya datang dari mana dan lewat apa memesan?* "Kalau sekarang sih paling banyak dari titipan di warung-warung sama toko deket sini aja. Jadi orang-orang taunya pas lagi belanja di warung terus langsung beli di situ. Paling sesekali ada juga yang nge-chat kalau pas lihat postingan."

  *Siapa pembeli yang paling sering?* "Yang paling sering beli ya perorangan aja, kebanyakan bapak-bapak. Biasanya sih buat stok ngopi harian di rumah aja, nyari kopi tubruk yang rasanya mantap."

  *Terakhir kali mendapat pembeli baru, bagaimana mereka menemukan usaha ini?* "Terakhir dapet pembeli baru itu dari Facebook. Jadi ada bapak-bapak lihat postingan kita di FB, kebetulan dia emang lagi penasaran pengin nyobain kopi Temanggung. Akhirnya langsung ngehubungin terus pesen deh."

  *Apa bagian tersulit dalam mencari pembeli atau mengenalkan produk?* "Paling susah tuh kalau promosi di medsos, Mas, soalnya ngikutin algoritmanya susah. Akunnya kan masih baru, jadi postingan kita tuh sering tenggelam dan susah muncul di beranda orang-orang baru. Jadinya ya muter-muter di kenalan aja."

  *Aplikasi atau media apa yang dipakai untuk berjualan atau promosi?* "Baru pakai yang gratisan sama yang udah biasa dipakai aja kayak WA, IG, sama Facebook. Belum keluar biaya buat iklan-iklan gitu. Kendalanya ya itu tadi, di IG sama FB jangkauannya masih untung-untungan algoritma, jadi yang paling rame ya tetep lewat WA dari orang yang udah kenal atau yang nyasar dari FB."

  *Informasi apa yang paling sering ditanyakan pembeli?* "Paling sering tuh nanyain stok, kayak 'kopinya masih ada nggak?'. Soalnya kita kan bikinnya belum banyak sekaligus, masih skala keluarga, jadi stoknya lumayan sering berubah tergantung lagi ada barang atau nggak. Kalau ngabarinnya sih biasanya tinggal pasang di status WA aja, atau langsung dibales pas ada yang nge-chat nanya."

  *Bagaimana cara meyakinkan pembeli bahwa kualitas produk bagus?* "Nggak perlu banyak dijelasin sih, biasanya cukup dari aroma kopinya aja udah kelihatan. Kalau kopinya masih baru sama bagus tuh baunya langsung kecium wangi banget. Jadi begitu orang nyium aromanya langsung, mereka udah otomatis percaya kalau ini kopinya emang masih fresh dan enak."
]

=== Narasumber 2. Pelaku Usaha Roastery dan Kedai

#isi(level: 3)[
  *Ceritakan sedikit tentang usaha Anda: sejak kapan, apa yang dijual, siapa yang membantu?* Awalnya usaha berfokus pada penjualan biji kopi, kemudian berkembang dengan membuka kedai. Produk yang dijual meliputi biji kopi, minuman kopi, dan minuman non-kopi. Usaha dibantu karyawan dan istri.

  *Pembeli biasanya datang dari mana dan lewat apa memesan?* Dari Instagram dan WhatsApp, rekomendasi pelanggan sebelumnya, pemilik kedai kopi lain, pelanggan yang datang langsung ke kedai, dan Google Maps.

  *Siapa pembeli yang paling sering?* Perorangan yang menyeduh kopi sendiri di rumah, pemilik atau pengelola kedai kopi, dan pekerja.

  *Terakhir kali mendapat pembeli baru, bagaimana mereka menemukan usaha ini?* Pembeli menemukan usaha melalui Instagram, melihat unggahan produk biji kopi, lalu menghubungi lewat DM Instagram untuk menanyakan harga, jenis biji kopi, dan tingkat roasting. Pembeli tertarik mencoba dan membeli.

  *Apa bagian tersulit dalam mencari pembeli atau mengenalkan produk?* Persaingan bisnis kopi cukup tinggi, sulit mendapatkan pelanggan baru, dan tidak semua pelanggan memahami perbedaan jenis dan kualitas kopi.

  *Aplikasi atau media apa yang dipakai untuk berjualan atau promosi?* Google Maps membantu pelanggan menemukan lokasi kedai. Jangkauan Instagram terbatas tanpa iklan berbayar, sementara WhatsApp dan Instagram terkadang ramai dengan pertanyaan pelanggan.

  *Informasi apa yang paling sering ditanyakan pembeli?* Harga biji kopi, jenis dan asal biji, tingkat roasting (light, medium, dark), karakteristik rasa dan aroma, serta ketersediaan stok.

  *Bagaimana cara meyakinkan pembeli bahwa kualitas produk bagus?* Memberikan informasi jenis biji kopi dan rekomendasi, menyediakan tester atau sampel kopi, serta mengandalkan testimoni dan rekomendasi pelanggan.
]

= Daftar Pustaka

#pad(left: 1.2cm)[
  #set par(hanging-indent: 0.75cm)
  #bibliography("references.bib", style: "ieee", title: none)
]
