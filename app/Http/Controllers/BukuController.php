<?php

namespace App\Http\Controllers;

use App\Models\buku;
use App\Models\Kategori;
use App\Models\Peminjaman;
use App\Models\User;
use App\Models\Profile;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Svg\Tag\Rect;

class BukuController extends Controller
{

    public function showIndex(Request $request)
    {
        $buku = buku::paginate(10);
        $data = buku::all();
        $totalJumlah = buku::sum('stock');
        $user = User::all()->where('isAdmin', '0');
        $profile = Profile::first();
        $totalAnggota = User::where('isAdmin', 0)->count();
        $totalPinjam = Peminjaman::count();
        return view('page.index', compact('totalJumlah','data', 'buku', 'profile', 'totalAnggota', 'totalPinjam'));
    }

    public function detailBuku($id, Request $request)
    {
        if ($request->has('search')) {
            $buku = buku::where('judul', 'like', '%' . $request->search . '%')->paginate(6);
            return view('page.buku.index', ['buku' => $buku]);
        } else {
            $buku = buku::find($id);
            return view('page.buku.detail', ['buku' => $buku]);
        }
    }

    public function showBuku(Request $request, $kategori_id = null)
    {

        if ($request->has('search')) {
            $buku = buku::where('judul', 'like', '%' . $request->search . '%')
                ->orWhere('pengarang', 'like', '%' . $request->search . '%')
                ->orWhere('penerbit', 'like', '%' . $request->search . '%')
                ->orWhere('tahun_terbit', 'like', '%' . $request->search . '%')
                ->orWhere('kode_buku', 'like', '%' . $request->search . '%')
                ->paginate(10);
        } elseif ($kategori_id !== null) {
            $kategori = Kategori::find($kategori_id);
            $buku = $kategori->kategori_buku()->paginate(10);
        } else {
            $buku = buku::paginate(10);
        }

        $kategori = Kategori::all();
        // dd($kategori);

        return view('page.buku.index', compact('buku', 'kategori'));
    }
    
}
