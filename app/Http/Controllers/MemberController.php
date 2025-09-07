<?php

namespace App\Http\Controllers;

use App\Models\buku;
use App\Models\User;
use App\Models\Profile;
use Illuminate\Http\Request;

class MemberController extends Controller
{
    public function detailMember($id, Request $request)
    {
        if ($request->has('search')) {
            $buku = buku::where('judul', 'like', '%' . $request->search . '%')->paginate(6);
            return view('page.katalog.index', ['buku' => $buku]);
        } else {
            $user = User::find($id);
            $profile = Profile::where('id', $id)->first();
            return view('page.member.detail', ['user' => $user, 'profile' => $profile]);
        }
    }
}