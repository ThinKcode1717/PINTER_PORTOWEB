@extends('layout.master')


@section('content')

<!-- Navigasi & Search Bar -->
@section('navbar')
@include('part.navbar')
@endsection
<!-- Navigasi & Search Bar -->

<section id="head" class="head" style="margin-top: -3.5rem;">

    <!-- foto pembuka -->
    <div id="carouselExampleSlidesOnly" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="{{ asset('img/library1.jpg') }}" class="d-block w-100" alt="...">
            </div>
            <div class="carousel-item">
                <img src="{{ asset('img/law.jpg') }}" class="d-block w-100" alt="...">
            </div>
            <div class="carousel-item">
                <img src="{{ asset('img/StackOfBook.jpg') }}" class="d-block w-100" alt="...">
            </div>
        </div>
    </div>
    <!-- foto pembuka -->

    <!-- Search Bar -->

    <nav class="navbar d-flex justify-content-center">
        <div class="container bg-body-tertiary w-50 p-2 rounded row justify-content-center shadow" style="margin:-5rem 0;">
            <form class="navbar-search" action="/buku" method="GET">
                <div class="input-group rounded">
                    <input type="search" name="search" class="form-control bg-light border-1 border-success" placeholder="Search" aria-label="Search" aria-describedby="basic-addon2">
                    <div class="input-group-append">
                        <button class="btn btn-success" type="submit">
                            <i class="bi bi-search"></i>
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </nav>

    <!-- Search Bar -->

    <section id="pengumuman" class="pengumuman">
        <div class="row row-cols-lg-4 row-cols-md-2 row-cols-sm-1 justify-content-center p-5">

            <div class="col">
                <div class="col bg-danger p-4 border border-1 rounded shadow-sm text-white mb-2 mt-2">
                    <h4 class="border-bottom border-light mb-3">Peringatan</h4>
                    <p>
                        Berhati-hatilah terhadap penipuan yang mengatas namakan Pengadilan Militer Tinggi 3 Surabaya
                    </p>
                </div>
                <div class="col bg-success p-4 border border-1 rounded shadow-sm text-white mb-2">
                    <h4 class="border-bottom border-light mb-3">Waktu Layanan</h4>
                    <p>
                        Pukul 08:00 WIB sampai dengan 16:00 WIB
                    </p>
                </div>
            </div>

            <div class="col bg-light p-3 pb-0 border border-1 rounded shadow-sm ">
                <h5 class="border-bottom border-dark mb-3">Peminjaman</h5>
                <ul class="fw-medium">
                    <li>Peminjaman hanya dilakukan di tempat, website untuk informasi buku.</li>
                    <li>Maksimal 3 buku dipinjam per anggota.</li>
                    <li>Harus menjadi anggota untuk meminjam buku.</li>
                    <li>Verifikasi identitas diperlukan.</li>
                    <li>Batas waktu peminjaman 7 hari.</li>
                    <li>Denda keterlambatan akan dikenakan.</li>
                    <li>Buku harus dikembalikan dalam kondisi baik.</li>
                    <li>Etika dan tata tertib dijaga.</li>
                </ul>
            </div>
        </div>
    </section>


</section>

<!-- main-content -->

<section id="main-content" class="main-content">

    <div class="container">
        <div class="row row-cols-lg-6 row-cols-md-4 row-cols-sm-1 justify-content-center">
            <div class="col">
                <a href="/buku" class="btn btn-outline-success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" class="bi bi-book mb-1" viewBox="0 0 16 16">
                        <path d="M1 2.828c.885-.37 2.154-.769 3.388-.893 1.33-.134 2.458.063 3.112.752v9.746c-.935-.53-2.12-.603-3.213-.493-1.18.12-2.37.461-3.287.811V2.828zm7.5-.141c.654-.689 1.782-.886 3.112-.752 1.234.124 2.503.523 3.388.893v9.923c-.918-.35-2.107-.692-3.287-.81-1.094-.111-2.278-.039-3.213.492V2.687zM8 1.783C7.015.936 5.587.81 4.287.94c-1.514.153-3.042.672-3.994 1.105A.5.5 0 0 0 0 2.5v11a.5.5 0 0 0 .707.455c.882-.4 2.303-.881 3.68-1.02 1.409-.142 2.59.087 3.223.877a.5.5 0 0 0 .78 0c.633-.79 1.814-1.019 3.222-.877 1.378.139 2.8.62 3.681 1.02A.5.5 0 0 0 16 13.5v-11a.5.5 0 0 0-.293-.455c-.952-.433-2.48-.952-3.994-1.105C10.413.809 8.985.936 8 1.783z" /><span class="fw-bold ms-2">Buku</span>
                    </svg>
                </a>
            </div>
            <div class="col">
                <a href="/Ebook" class="btn btn-outline-success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" class="bi bi-book mb-1" viewBox="0 0 16 16">
                        <path d="M1 2.828c.885-.37 2.154-.769 3.388-.893 1.33-.134 2.458.063 3.112.752v9.746c-.935-.53-2.12-.603-3.213-.493-1.18.12-2.37.461-3.287.811V2.828zm7.5-.141c.654-.689 1.782-.886 3.112-.752 1.234.124 2.503.523 3.388.893v9.923c-.918-.35-2.107-.692-3.287-.81-1.094-.111-2.278-.039-3.213.492V2.687zM8 1.783C7.015.936 5.587.81 4.287.94c-1.514.153-3.042.672-3.994 1.105A.5.5 0 0 0 0 2.5v11a.5.5 0 0 0 .707.455c.882-.4 2.303-.881 3.68-1.02 1.409-.142 2.59.087 3.223.877a.5.5 0 0 0 .78 0c.633-.79 1.814-1.019 3.222-.877 1.378.139 2.8.62 3.681 1.02A.5.5 0 0 0 16 13.5v-11a.5.5 0 0 0-.293-.455c-.952-.433-2.48-.952-3.994-1.105C10.413.809 8.985.936 8 1.783z" /><span class="fw-bold ms-2">Ebook</span>
                    </svg>
                </a>
            </div>
        </div>
    </div>

    <div class="container display-TopBook">
        <div class="row justify-content-center p-5 mb-4">
            <div class="row justify-content-between">
                <div class="col-9">
                    <h4>Buku Terfavorit Kami</h4>
                    <p style="font-size: 0.8rem;">berikut adalah buku yang ada pada perpustkaan dilmilti 3 surabaya miliki, kami harap buku ini dapat membantu para pembaca mendapatkan ilmu yang bermanfaat bagi negara dan bangsa</p>
                </div>
                <div class="col-2">
                    <a href="/buku" class="btn btn-sm btn-outline-success">Lihat Semua</a>
                </div>
            </div>


            <div class="slide-card-book row row-cols-lg-5 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">


                @foreach($bukuFav as $bF)
                <div class="col p-2">
                    <div class="row justify-content-center" style="margin-left: -65px;">

                        <div class="card p-2 mt-2 mb-2 mx-2 border border-1" style="width: 13rem;">
                            @isset($bF->gambar)
                            <img src="http://pinter_app.test/images/cover_buku/{{ $bF->gambar }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                            @else
                            <img src="{{ asset('img/noImage.jpg') }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                            @endisset
                            <div class="card-body">
                                <h5 class="card-title" style="font-size: 0.8rem;">{{ $bF->judul }}</h5>
                                <p class="card-text" style="font-size: 0.75rem;">{{ $bF->deskripsi }}</p>

                            </div>
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <!-- Button Edit -->
                                <a href="/detailBuku/{{ $bF->id }}" class="btn btn-sm btn-outline-dark"><span>Detail</span></a>
                                <!-- End Button Edit -->
                            </div>
                        </div>
                    </div>
                </div>
                @endforeach

            </div>
        </div>
    </div>

    <div class="container display-NewBook">
        <div class="row justify-content-center p-5 mb-4">
            <div class="row justify-content-between">
                <div class="col-9">
                    <h4>Buku Terbaru Kami</h4>
                    <p style="font-size: 0.8rem;">berikut adalah buku yang ada pada perpustkaan dilmilti 3 surabaya miliki, kami harap buku ini dapat membantu para pembaca mendapatkan ilmu yang bermanfaat bagi negara dan bangsa</p>
                </div>
                <div class="col-2">
                    <a href="/buku" class="btn btn-sm btn-outline-success">Lihat Semua</a>
                </div>
            </div>

            <div class="slide-card-book row row-cols-lg-5 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">


                @foreach($bukuNew as $bN)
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
    </div>

    <div class="container display-Ebook">
        <div class="row justify-content-center p-5 mb-4">
            <div class="row justify-content-between">
                <div class="col-9">
                    <h4>E Book Kami</h4>
                    <p style="font-size: 0.8rem;">berikut adalah buku yang ada pada perpustkaan dilmilti 3 surabaya miliki, kami harap buku ini dapat membantu para pembaca mendapatkan ilmu yang bermanfaat bagi negara dan bangsa</p>
                </div>
                <div class="col-2">
                    <a href="/Ebook" class="btn btn-sm btn-outline-success">Lihat Semua</a>
                </div>
            </div>

            <div class="slide-card-book row row-cols-lg-5 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">


                @foreach($Ebook as $Eb)
                <div class="col p-2">
                    <div class="row justify-content-center" style="margin-left: -65px;">

                        <div class="card p-2 mt-2 mb-2 mx-2 border border-1" style="width: 13rem;">

                            @isset($Eb->gambar)
                            <img src="http://pinter_app.test/images/cover_buku/{{ $Eb->gambar }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                            @else
                            <img src="{{ asset('img/noImage.jpg') }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                            @endisset

                            <div class="card-body">
                                <h5 class="card-title" style="font-size: 0.8rem;">{{ $Eb->judul }}</h5>
                                <p class="card-text" style="font-size: 0.75rem;">{{ $Eb->deskripsi }}</p>

                            </div>
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <!-- Button Edit -->
                                <a href="/detailEbook/{{ $Eb->id }}" class="btn btn-sm btn-outline-dark"><span>Detail</span></a>
                                <!-- End Button Edit -->
                            </div>
                        </div>
                    </div>
                </div>
                @endforeach

            </div>
        </div>
    </div>
    </div>

    <div class="container display-member">
        <div class="row justify-content-center p-5 mb-4">
            <h4>Anggota Terbaru</h4>
            <p style="font-size: 0.8rem;">Pengunjung terbaik kami, ada di sini. Nama dan foto Anda juga bisa muncul di sini. Rajin-rajinlah berkunjung dan membaca</p>

            <div class="slide-card-member row justify-content-center row-cols-lg-4 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">

                @foreach($cardAnggota as $ca)
                <a href="/detailMember/{{ $ca->id }}" class="col link-dark p-2 link-offset-2 link-underline link-underline-opacity-0">
                    <div class="card" style="width: 10m;">
                        <div class="card-body">
                            <div class="cover-book text-center">
                                @isset($ca->photoProfile)
                                <img src="http://pinter_app.test/images/photoProfile/{{ $ca->photoProfile }}" class="rounded-circle" alt="Foto Profil" width="150">
                                @else
                                <img src="{{ asset('img/noImage.jpg') }}" alt="Default Foto Profil" class="rounded-circle" width="150">
                                @endisset

                            </div>
                            <div class="card-id-anggota row justify-content-center text-center p-2">
                                <h5>{{ $ca->name }}</h5>

                                <div class="col-6 border-top border-1 border-dark">
                                    {{ $ca->loan_count }}
                                </div>

                            </div>
                        </div>
                    </div>
                </a>
                @endforeach


            </div>
        </div>
    </div>

</section>


<!-- Footer -->
@section('footer')
@include('part.footer')
@endsection
<!-- Footer -->

@endsection