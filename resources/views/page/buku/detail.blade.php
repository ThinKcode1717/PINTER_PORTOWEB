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
                <img src="{{ asset('img/library1.jpg') }}" class="d-block w-100">
            </div>
            <div class="carousel-item">
                <img src="{{ asset('img/law.jpg') }}" class="d-block w-100">
            </div>
            <div class="carousel-item">
                <img src="{{ asset('img/StackOfBook.jpg') }}" class="d-block w-100">
            </div>
        </div>
    </div>
    <!-- foto pembuka -->

    <!-- Search Bar -->

    <nav class="navbar d-flex justify-content-center">
        <div class="container bg-body-tertiary w-50 p-2 rounded row justify-content-center shadow" style="margin:-5rem 0;">
            <form class="w-100 row justify-content-center" role="search" action="/buku" method="get">
                <div class="col-10">
                    <input class="form-control me-2 w-100" type="search" placeholder="Search" aria-label="Search">
                </div>
                <div class="col-2">
                    <button class="btn btn-outline-success" type="submit">Search</button>
                </div>
            </form>
        </div>
    </nav>

    <!-- Search Bar -->

    <!-- main-content -->

    <section class="container-fluid detail-buku p-5 " id="detail-buku">
        <div class="container p-5">
            <div class="row gap-4">
                <div class="col-4 row justify-content-center align-items-center">
                    @isset($buku->gambar)
                    <img src="http://pinter_app.test/images/cover_buku/{{ $buku->gambar }}" class="border border-2 border-secondary shadow rounded p-0" style="
                    width: 15rem;
                    height: 20rem;">
                    @else
                    <img src="{{ asset('img/noImage.jpg') }}" style="
                    width: 15rem;
                    height: 20rem;">
                    @endisset
                </div>
                <div class="col-8">
                    <div class="judul-lokasi-buku">
                        <h2>{{ $buku->judul }}</h2>
                        <h6>Buku ada di {{ $buku->penempatan }}</h6>
                    </div>

                    <table class="table table-borderless mt-4">

                        <tbody>
                            <tr>
                                <td class="col-2 fw-bold ">Kode Buku</td>
                                <td>: {{ $buku->kode_buku }}</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">Pengarang</td>
                                <td>: {{ $buku->pengarang }}</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">Penerbit</td>
                                <td>: {{ $buku->penerbit }}</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">Tahun Terbit</td>
                                <td>: {{ $buku->tahun_terbit }}</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">Status</td>
                                <td>: {{ $buku->status }} ( {{ $buku->stock }} )</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">Deskripsi</td>
                                <td>: {{ $buku->deskripsi }}</td>
                            </tr>
                        </tbody>

                    </table>

                </div>
            </div>

            <div class="d-md-flex justify-content-md-end">
                <a href="/katalog" class="btn btn-sm btn-primary">Kembali</a>
            </div>
        </div>
    </section>


    <!-- main-content -->


    <!-- Footer -->
    @section('footer')
    @include('part.footer')
    @endsection
    <!-- Footer -->

    @endsection