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
                    <img src="{{ asset('img/noImage.jpg') }}" style="
                    width: 15rem;
                    height: 20rem;
                    border: 0.2rem solid rgb(100, 100, 100);
                    border-radius: 5%;
                    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.5);">
                </div>
                <div class="col-8">
                    <div class="judul-lokasi-buku">
                        <h2>{{ $user->name }}</h2>
                    </div>

                    <table class="table table-borderless mt-4">

                        <tbody>
                            <tr>
                                <td class="col-2 fw-bold ">Alamat</td>
                                <td>: {{ $profile->alamat }}</td>
                            </tr>
                            <tr>
                                <td class="col-2 fw-bold ">No. Identitas</td>
                                <td>: {{ $profile->noIdentitas }}</td>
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