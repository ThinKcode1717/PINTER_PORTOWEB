<?php

namespace App\Http\Controllers;

use App\Models\buku;
use App\Models\Ebook;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class KatalogController extends Controller
{

    public function showKatalog(Request $request)
    {
        if ($request->has('search')) {
            $buku = buku::where('judul', 'like', '%' . $request->search . '%')->paginate(5);
            return view('page.buku.index', ['buku' => $buku]);
        } else {
            $bukuFav = buku::select('buku.*', DB::raw('COUNT(riwayat_pinjam.id) as borrow_count'))
                ->leftJoin('riwayat_pinjam', 'buku.id', '=', 'riwayat_pinjam.buku_id')
                ->groupBy('buku.id')
                ->orderBy('borrow_count', 'desc')
                ->paginate(5);

                
                $bukuNew = buku::orderBy('created_at', 'desc')->paginate(5);
                $Ebook = Ebook::all();
                
                $cardAnggota = User::select('users.id', 'users.name', 'profile.photoProfile', DB::raw('COUNT(riwayat_pinjam.id) as loan_count'))
                ->leftJoin('riwayat_pinjam', 'users.id', '=', 'riwayat_pinjam.users_id')
                ->leftJoin('profile', 'users.id', '=', 'profile.users_id')
                ->where('users.isAdmin', 0)
                ->groupBy('users.id', 'users.name', 'profile.photoProfile')
                ->get();
            }

            // dd($bukuNew);
        return view('page.katalog.index', compact('bukuFav', 'bukuNew','Ebook', 'cardAnggota'));
    }
}
