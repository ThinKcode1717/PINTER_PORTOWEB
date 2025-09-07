<?php

use App\Http\Controllers\BukuController;
use App\Http\Controllers\EbookController;
use App\Http\Controllers\KatalogController;
use App\Http\Controllers\MemberController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', [BukuController::class, 'showIndex']);

Route::get('/buku/{kategori_id?}', [BukuController::class, 'showBuku'])->name('buku.index');

route::get('/detailBuku/{id}', [BukuController::class, 'detailBuku'])->name('buku.detail');

Route::get('/Ebook/{kategori_id?}', [EbookController::class, 'showEbook'])->name('Ebook.index');

route::get('/detailEbook/{id}', [EbookController::class, 'detailEbook'])->name('Ebook.detail');

Route::post('/download-file', [EbookController::class, 'downloadFile'])->name('download.file');

Route::get('/ebook/{ebook}/download', [EbookController::class, 'downloadFile'])->name('ebook.download');

route::get('/katalog', [KatalogController::class, 'showKatalog'])->name('katalog.index');

route::get('/detailMember/{id}', [MemberController::class, 'detailMember'])->name('member.detail');

route::get('/asset/{string}',[BukuController::class,'getFILE'])->name('getFILE');

Route::get('/asset/{filename}', [BukuController::class, 'customerPublic'])->name('asset');





