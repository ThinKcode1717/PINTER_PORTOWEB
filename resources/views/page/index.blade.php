@extends('layout.master')



@section('content')

<!-- Navigasi & Search Bar -->
@section('navbar')
@include('part.navbar')
@endsection
<!-- Navigasi & Search Bar -->

<!-- Corousel Foto Perpus -->

<div id="carouselExampleCaptions" class="carousel slide">
    <div class="carousel-inner">
        <div class="carousel-item active">
            <img src="{{asset('img/galeri/foto staf dan kadilmilti.jpg')}}" class="d-block w-100">
            <div class="carousel-caption d-none d-md-block">
                <h5>First slide label</h5>
                <p>Some representative placeholder content for the first slide.</p>
            </div>
        </div>
        <div class="carousel-item">
            <img src="{{asset('img/galeri/kantor perpus.jpg')}}" class="d-block w-100">
            <div class="carousel-caption d-none d-md-block">
                <h5>Second slide label</h5>
                <p>Some representative placeholder content for the second slide.</p>
            </div>
        </div>
        <div class="carousel-item">
            <img src="{{asset('img/galeri/foto buku rak kiri.jpg')}}" class="d-block w-100">
            <div class="carousel-caption d-none d-md-block">
                <h5>Third slide label</h5>
                <p>Some representative placeholder content for the third slide.</p>
            </div>
        </div>
    </div>
    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>
<!-- Corousel Foto Perpus -->

<!-- Kata Pengantar -->

<div class="container-fluid">
    <div class="kata-pengantar row p-5 justify-content-around">
        <div class="col-lg-4 col-md-12 col-sm-12 d-flex align-items-center justify-content-center">
            <img src="{{ asset('svg/Reading glasses.png') }}" style="filter: drop-shadow(0 0 0.75rem grey); width: 27rem;">
        </div>
        <div class="col-lg-8 col-md-12 col-sm-12 shadow p-4 bg-light rounded">
            <h4>Kata Pengantar</h4>
            <p>
                Segala puji hanya milik Allah SWT, Tuhan Yang Maha Esa, yang telah memberikan nikmat sehat dan hidayah-Nya sehingga kami dapat menyelesaikan pengembangan aplikasi ini. Aplikasi ini kami persembahkan sebagai solusi informatif, bertujuan untuk menyajikan informasi terkait koleksi buku yang ada dalam perpustakaan.
            </p>
            <p>
                Aplikasi ini dirancang untuk menjadi sumber informasi atau katalog bagi pengguna dalam mencari dan mengetahui buku-buku yang tersedia di Perpustakaan Pengadilan Militer Tinggi III Surabaya. Dengan tampilan yang sederhana namun efektif, diharapkan pengguna dapat dengan mudah menelusuri daftar buku yang tersedia beserta informasi terkait seperti judul, pengarang, dan status ketersediaan.
            </p>
            <p>
                Kami mengharapkan bahwa aplikasi ini dapat memberikan kemudahan bagi pengguna dalam mengakses informasi buku tanpa harus secara fisik datang ke perpustakaan. Meskipun begitu, kami juga sangat menghargai masukan dan saran demi penyempurnaan aplikasi ini, seiring dengan semangat terus berkembangnya teknologi.
            </p>
            <p>
                Dengan rendah hati, kami menyampaikan terima kasih kepada semua pihak yang telah memberikan dukungan, bimbingan, serta sumbangsihnya dalam pengembangan aplikasi ini. Semoga aplikasi ini dapat memberikan manfaat dan mendukung peningkatan akses informasi bagi semua pihak yang membutuhkan.
            </p>
            <br>
            <p class="text-end">
                Salam hormat,
            </p>
            <p class="text-end">
                Staff Pengadilan Militer Tinggi 3 Surabaya
            </p>




        </div>

    </div>

    <!-- Kata Pengantar -->

</div>

<!-- mini-katalog -->

<div class="container display-NewBook">
    <div class="row justify-content-center p-5 mb-4">
        <div class="row justify-content-between">
            <div class="col-9">
                <h4>Buku Kami</h4>
                <p style="font-size: 0.8rem;">berikut adalah buku yang ada pada perpustkaan dilmilti 3 surabaya miliki, kami harap buku ini dapat membantu para pembaca mendapatkan ilmu yang bermanfaat bagi negara dan bangsa</p>
            </div>
            <div class="col-2">
                <a href="/buku" class="btn btn-sm btn-outline-success">Lihat Semua</a>
            </div>
        </div>

        <div class="slide-card-book row row-cols-lg-5 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">


            @foreach($buku as $index =>$bN)
            <div class="col p-2">
                <div class="row justify-content-center" style="margin-left: -65px;">

                    <div class="card p-2 mt-2 mb-2 mx-2 border border-1" style="width: 13rem;">

                        @isset($bN->gambar)
                        <img src="http://pinter_app.test/images/cover_buku/{{ $bN->gambar }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                        @else
                        <img src="{{ asset('img/noImage.jpg') }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                        @endisset
                        <div class="card-body">
                            <h5 class="card-title" style="font-size: 0.8rem;">{{ $bN->judul }}</h5>
                            <p class="card-text" style="font-size: 0.75rem;">{{ $bN->deskripsi }}</p>

                        </div>
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <!-- Button Edit -->
                            <a href="/detailBuku/{{ $bN->id }}" class="btn btn-sm btn-outline-dark"><span>Detail</span></a>
                            <!-- End Button Edit -->
                        </div>
                    </div>
                </div>
            </div>
            @endforeach

        </div>
    </div>
</div>

<!-- mini-katalog -->

<!-- Awal Status Perpus -->

<div class="parallax p-5">

    <div class="row row-cols-lg-3 rows-cols-md-2 row-cols-sm-1 justify-content-evenly gap-3 p-5">

        <div class="col bg-light rounded border border-4" style="--bs-bg-opacity: .85; width: 20%; box-shadow: 0.5rem 0.5rem 1rem rgba(0, 0, 0, 0.4);">
            <div class="row d-flex justify-content-center align-items-center p-3">
                <div class="col text-center">
                    <img src="{{ asset('svg/book-solid.svg')}}" style="width: 3.5rem;">
                </div>
                <div class="col d-inline text-center">
                    <div>
                        <h5>
                            Total Buku
                        </h5>
                    </div>
                    <span>
                        <h6>
                            {{ $totalJumlah }}
                        </h6>
                    </span>
                </div>
            </div>
        </div>
        <div class="col bg-light rounded border border-4" style="--bs-bg-opacity: .85; width: 20%; box-shadow: 0.5rem 0.5rem 1rem rgba(0, 0, 0, 0.4);">
            <div class="row d-flex justify-content-center align-items-center p-3">
                <div class="col text-center">
                    <img src="{{ asset('svg/journal-check.svg')}}" style="width: 3.5rem;">
                </div>
                <div class="col d-inline text-center">
                    <div>
                        <h5>
                            Total Peminjaman
                        </h5>
                    </div>
                    <span>
                        <h6>
                            {{ $totalPinjam }}
                        </h6>
                    </span>
                </div>
            </div>
        </div>
        <div class="col bg-light rounded border border-4" style="--bs-bg-opacity: .85; width: 20%; box-shadow: 0.5rem 0.5rem 1rem rgba(0, 0, 0, 0.4);">
            <div class="row d-flex justify-content-center align-items-center p-3">
                <div class="col text-center">
                    <img src="{{ asset('svg/users-solid.svg')}}" style="width: 3.5rem;">
                </div>
                <div class="col d-inline text-center">
                    <div>
                        <h5>
                            Total Member
                        </h5>
                    </div>
                    <span>
                        <h6>
                            {{ $totalAnggota }}
                        </h6>
                    </span>
                </div>
            </div>
        </div>

    </div>

</div>


<!-- Akhir Status Perpus -->

<!-- Galeri -->

<section id="gallery" class="gallery my-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-10 text-center">
                <h2>Gallery Foto</h2>
                <p>Lorem ipsum dolor sit amet consectetur, adipisicing elit. Sequi, commodi laudantium.</p>
            </div>
        </div>

        <!-- row-cols-lg-4 = 4 foto
            row-col-md-3 = 3 foto
            row-cols-sm-2 = dua foto
            row-cols-1 = satu foto -->

        <div class="row row-cols-lg-6 row-cols-md-3 row-cols-sm-2 row-cols-2 justify-content-center align-items-center p-5">

            <div class="col mt-3">
                <a href="{{ asset('img/galeri/foto buku rak kiri.jpg') }}" data-gallery="example-gallery" data-toggle="lightbox" data-caption="This describes the image">
                    <img src="{{ asset('img/galeri/foto buku rak kiri.jpg') }}" alt="foto 5" class="img-fluid w-100 rounded" style="box-shadow: 0.33rem 0.33rem 1rem rgba(0, 0, 0, 0.7);">
                </a>
            </div>

            <div class="col mt-3">
                <a href="{{ asset('img/galeri/foto rak buku.jpg') }}" data-gallery="example-gallery" data-toggle="lightbox" data-caption="This describes the image">
                    <img src="{{ asset('img/galeri/foto rak buku.jpg') }}" alt="foto 6" class="img-fluid w-100 rounded" style="box-shadow: 0.33rem 0.33rem 1rem rgba(0, 0, 0, 0.7);">
                </a>
            </div>
            <div class="col mt-3">
                <a href="{{ asset('img/galeri/kantor perpus.jpg') }}" data-gallery="example-gallery" data-toggle="lightbox" data-caption="This describes the image">
                    <img src="{{ asset('img/galeri/kantor perpus.jpg') }}" alt="foto 7" class="img-fluid w-100 rounded" style="box-shadow: 0.33rem 0.33rem 1rem rgba(0, 0, 0, 0.7);">
                </a>
            </div>

            <div class="col mt-3">
                <a href="{{ asset('img/galeri/foto staf dan kadilmilti.jpg') }}" data-gallery="example-gallery" data-toggle="lightbox" data-caption="This describes the image">
                    <img src="{{ asset('img/galeri/foto staf dan kadilmilti.jpg') }}" alt="foto 8" class="img-fluid w-100 rounded" style="box-shadow: 0.33rem 0.33rem 1rem rgba(0, 0, 0, 0.5);">
                </a>
            </div>
        </div>
    </div>
</section>

<!-- Galeri -->

<!-- Video  -->

<div class="container text-center w-100 p-5">
    <video width="75%" height="auto" style="border: 5px solid grey; border-radius: 1rem; box-shadow: 0.5rem 0.5rem 1rem rgba(0, 0, 0, 0.5);" controls>
        <source src="{{ asset('vid/Kenapa Harus Baca Buku Tiap Hari_ Efeknya Bagus Banget.mp4') }}" type="video/mp4">
        Your browser does not support the video tag.
    </video>
</div>



<!-- Video  -->

<!-- testimonial -->

<div class="container mt-5">

    <!-- Slider main container -->
    <div class="swiper">
        <!-- Additional required wrapper -->
        <div class="swiper-wrapper">
            <!-- Slides -->

            <div class="swiper-slide">
                <div class="row justify-content-center">

                    <div class="col-4">
                        <div class="card">
                            <div class="row p-4">
                                <div class="col-4 d-grid align-items-center">
                                    <img src="https://picsum.photos/500" class="rounded-circle border border-2" width="120">
                                </div>
                                <div class="col-8">
                                    <div class="card-body">
                                        <h5 class="card-title">Card title</h5>
                                        <p class="card-text">Some quick example text to build on the card title and
                                            make up
                                            the
                                            bulk of
                                            the card's
                                            content.</p>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <div class="col-4">
                        <div class="card">
                            <div class="row p-4">
                                <div class="col-4 d-grid align-items-center">
                                    <img src="https://picsum.photos/500" class="rounded-circle border border-2" width="120">
                                </div>
                                <div class="col-8">
                                    <div class="card-body">
                                        <h5 class="card-title">Card title</h5>
                                        <p class="card-text">Some quick example text to build on the card title and
                                            make up
                                            the
                                            bulk of
                                            the card's
                                            content.</p>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>

            </div>

            <div class="swiper-slide">
                <div class="row justify-content-center">

                    <div class="col-4">
                        <div class="card">
                            <div class="row p-4">
                                <div class="col-4 d-grid align-items-center">
                                    <img src="https://picsum.photos/500" class="rounded-circle border border-2" width="120">
                                </div>
                                <div class="col-8">
                                    <div class="card-body">
                                        <h5 class="card-title">Card title</h5>
                                        <p class="card-text">Some quick example text to build on the card title and
                                            make up
                                            the
                                            bulk of
                                            the card's
                                            content.</p>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>

            </div>
        </div>

        <!-- If we need navigation buttons -->
        <div class="swiper-button-prev"></div>
        <div class="swiper-button-next"></div>

        <!-- If we need scrollbar -->
        <div class="swiper-scrollbar"></div>
    </div>

</div>

<!-- testimonial -->

<div class="container mt-5">
    <div class="swiper">
        <div class="swiper-wrapper">
            @foreach($data as $index => $item)
            @if($index % 3 == 0)
            <div class="swiper-slide">
                <div class="row justify-content-center">
                    @endif
                    <div class="col-4">
                        <div class="card">
                            <div class="row p-4">
                                <div class="col-4 d-grid align-items-center">
                                    @isset($item->gambar)
                                    <img src="http://pinter_app.test/images/cover_buku/{{ $item->gambar }}" class="rounded border border-2" width="120">
                                    @else
                                    <img src="http://pinter_app.test/images/cover_buku/noImage.jpg" class="rounded border border-2" width="120">
                                    @endisset

                                </div>
                                <div class="col-8">
                                    <div class="card-body">
                                        <h6 class="card-title">{{ $item->judul }}</h6>

                                        <p class="text-success" style="font-size:0.8rem;">
                                            @foreach ($item->kategori_buku as $kategori )
                                            {{ $kategori->nama, }},
                                            @endforeach
                                        </p>
                                        <p class="card-text">Status : {{ $item->status }}</p>
                                    </div>
                                </div>
                                
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <!-- Button Edit -->
                                    <a href="/detailBuku/{{ $bN->id }}" class="btn btn-sm btn-outline-dark"><span>Detail</span></a>
                                    <!-- End Button Edit -->
                                </div>
                            </div>


                        </div>
                    </div>
                    @if(($index + 1) % 3 == 0 || ($index + 1) == count($data))
                </div>
            </div>
            @endif
            @endforeach
        </div>
        <div class="swiper-button-prev"></div>
        <div class="swiper-button-next"></div>
        <div class="swiper-scrollbar"></div>
    </div>
</div>



<!-- Form pengaduan -->

<div class="container">
    <div class="row">
        <div class="col-5">

        </div>
        <div class="col-7">

        </div>
    </div>
</div>

<!-- Form pengaduan -->

<!-- SKM -->

<div class="skm container p-5">
    <div class="text-center">
        <h1 class="fw-bold">Bantu Kami Untuk Meningkatkan Aplikasi ini</h1>
        <h3 class="fw-medium">Terima Kasih</h3>
        <a href=" https://forms.gle/3gp3LfBcHcL4Zvhb6" class="btn btn-sm btn-success mt-4" target="_blank"><i class="bi bi-card-checklist "></i> Klik disini!</a>
    </div>
</div>

<!-- SKM -->

<!-- Footer -->
@section('footer')
@include('part.footer')
@endsection
<!-- Footer -->

@endsection