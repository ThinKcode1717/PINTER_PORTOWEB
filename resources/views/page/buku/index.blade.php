@extends('layout.master')


@section('content')

<!-- Navigasi -->

@section('navbar')
@include('part.navbar')
@endsection
<!-- Navigasi -->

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


    <!-- main-content -->

    <div class="container ">

        <div class="row">

            <div class="col-sm-2">

                <div class="card mt-5 mx-4">
                    <div class="card-header text-center fs-5 fw-bold">
                        Kategori
                    </div>
                    @isset($kategori)
                    <div class=" list-group list-kategori text-center">
                        <a class="btn btn-sm btn-outline-dark m-2" href="{{ route('buku.index') }}">Semua Kategori</a>

                        @foreach($kategori as $k)
                        <a href="{{ route('buku.index', ['kategori_id' => $k->id]) }}" class="btn btn-sm btn-outline-dark m-2">{{ $k->nama }}</a>
                        @endforeach
                    </div>
                    @else
                    <p>Tidak Ada Kategori</p>
                    @endisset

                </div>

            </div>

            <div id="daftarBuku" class=" col-sm-10">
                <div class="slide-card-book row row-cols-lg-5 row-cols-md-4 row-cols-sm-3 row-cols-2 mt-4">

                    @foreach($buku as $dt)
                    <div class="col p-2">
                        <div class="row justify-content-center" style="margin-left: -65px;">

                            <div class="card p-2 mt-2 mb-2 mx-2 border border-1" style="width: 13rem;">
                                @isset($dt->gambar)
                                <img src="http://pinter_app.test/images/cover_buku/{{ $dt->gambar }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                                @else
                                <img src="{{ asset('img/noImage.jpg') }}" class="card-img-top" style="width: 9.5rem; display: grid; align-self: center;">
                                @endisset
                                <div class="card-body">
                                    <h5 class="card-title" style="font-size: 0.8rem;">{{ $dt->judul }}</h5>
                                    <p class="card-text" style="font-size: 0.75rem;">{{ $dt->deskripsi }}</p>
                                    <p class="card-text m-0">Kategori : </p>
                                    <p class="text-success" style="font-size:0.8rem;">
                                        @foreach ($dt->kategori_buku as $kategori )
                                        {{ $kategori->nama, }},
                                        @endforeach
                                    </p>
                                    <small class="text-body-secondary">{{ $dt->status }}</small>
                                </div>
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <!-- Button Edit -->
                                    <a href="/detailBuku/{{ $dt->id }}" class="btn btn-sm btn-outline-dark"><span>Detail</span></a>
                                    <!-- End Button Edit -->
                                </div>
                            </div>
                        </div>
                    </div>
                    @endforeach

                </div>
                <div class="d-flex justify-content-center">
                    <nav>
                        {{ $buku->links() }}
                    </nav>
                </div>
            </div>

        </div>
    </div>

    </div>

    <!-- main-content -->


    <!-- Footer -->
    @section('footer')
    @include('part.footer')
    @endsection
    <!-- Footer -->

    @endsection