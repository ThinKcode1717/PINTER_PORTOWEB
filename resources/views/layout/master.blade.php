<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="{{ asset('/img/logo.png') }}" rel="icon">
    <title>P I N T E R</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-9ndCyUaIbzAi2FUVXJi0CjmCapSmO7SnpJef0486qhLnuZ2cdeRhO02iuK6FUUVM" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <!-- Bootstrap 5 -->

    <!-- SwiperJS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.css" />


    <!-- CSS -->


    <link rel="stylesheet" href="{{ asset('css/navbar.css') }}">

    <style>
        .carousel-inner .carousel-item img {
            width: 100%;
            height: 500px;
            filter: opacity();
            /* background-image: url('{{asset("img/perpus.jpeg")}}'); */
            margin: 0 auto;
            background-size: 100% 100%;
            /* filter: hue-rotate(90deg); */
        }




        /* Status-paralax */

        .parallax {
            /* The image used */
            background-image: url('{{ asset("img/galeri/kantor perpus.jpg") }}');

            /* Set a specific height */
            min-height: 10em;
            min-width: 80%;
            grid: center;

            /* Create the parallax scrolling effect */
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
        }

        /* Status-paralax */

        /* Comment Slider */

        .swiper {
            width: 100%;
            height: 18rem;
        }

        .swiper .card {
            font-size: 75%;
        }

        .swiper-button-prev,
        .swiper-button-next {
            color: green;
            margin-top: -3rem;
        }

        /* Comment Slider */

        /* SKM */

        .skm :where(h1, h3) {
            background: linear-gradient(45deg, rgba(4, 84, 27, 1) 0%, rgba(37, 255, 40, 1) 58%, rgba(232, 213, 29, 1) 100%);
            color: transparent;
            background-clip: text;
            -webkit-background-clip: text;
        }

        /* SKM */

        @media screen and (min-width: 576px) {


            .body-CardBook .carousel-inner {
                display: flex;
                padding: 1rem;
            }

            .body-CardBook .carousel-item {
                display: block;
                margin-right: 0;
                flex: 0 0 calc(100%/3);
            }

            .body-CardBook .carousel-item .card {
                margin: 0 .5rem;
            }

        }


        /* ============ desktop view ============ */
        @media all and (min-width: 992px) {
            .dropdown-menu li {
                position: relative;
            }

            .nav-item .submenu {
                display: none;
                position: absolute;
                left: 100%;
                top: -7px;
            }

            .nav-item .submenu-left {
                right: 100%;
                left: auto;
            }

            .dropdown-menu>li:hover {
                background-color: #f1f1f1;
            }

            .dropdown-menu>li:hover>.submenu {
                display: block;
            }
        }

        /* ============ desktop view .end// ============ */

        /* ============ small devices ============ */
        @media (max-width: 991px) {
            .dropdown-menu .dropdown-menu {
                margin-left: 0.7rem;
                margin-right: 0.7rem;
                margin-bottom: .5rem;
            }
        }

        /* ============ small devices .end// ============ */
    </style>
</head>

<body style="margin-top: -1px;">

    <!-- Brand / Logo Dimiliti 3 Surabaya -->
    <div class="brand" style="background-color: #DBDBDB">
        <a class="navbar-brand d-flex justify-content-center" target="_blank" href="https://dilmilti3-surabaya.go.id/">
            <img src="{{ asset('img/kop.png') }}" alt="Logo" width="75%" class="py-2">
        </a>
    </div>
    <!-- Brand / Logo Dimiliti 3 Surabaya -->

    <!-- NavBar -->
    @yield('navbar')
    <!-- NavBar -->

    <!-- content -->
    @yield('content')
    <!-- content -->

    <!-- mini-katalog -->
    @yield('mini-katalog')
    <!-- mini-katalog -->

    <!-- Footer -->
    @yield('footer')
    <!-- Footer -->


    <!-- bootstrap 5 -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>

    <!-- SwiperJS -->
    <script src="https://cdn.jsdelivr.net/npm/swiper@10/swiper-bundle.min.js"></script>

    <!-- galeri -->
    <script src="https://cdn.jsdelivr.net/npm/bs5-lightbox@1.8.3/dist/index.bundle.min.js"></script>

    <script>
        const swiper = new Swiper('.swiper', {
            // Optional parameters
            loop: true,

            // Navigation arrows
            navigation: {
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev',
            },

            // And if we need scrollbar
            scrollbar: {
                el: '.swiper-scrollbar',
                draggable: true,
            },
        });
    </script>

    <script>
        //? fungsi yang memperbaiki navbar yang menggunakan bootstrap 5 dan menggunakan offcanvas dengan sticky top
        const stickyTop = document.querySelector('.sticky-top');
        const offCanvas = document.querySelector('.offcanvas');

        offCanvas.addEventListener('show.bs.offcanvas', function() {
            stickyTop.style.overflow = 'visible';
        });

        offCanvas.addEventListener('hidden.bs.offcanvas', function() {
            stickyTop.style.overflow = 'hidden';
        });
    </script>



</body>

</html>