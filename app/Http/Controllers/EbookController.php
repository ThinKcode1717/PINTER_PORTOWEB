<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Http;
use App\Models\Ebook;
use App\Models\Kategori;
use Illuminate\Http\Request;

class EbookController extends Controller
{

    public function showEbook(Request $request, $kategori_id = null)
    {
        if ($request->has('search')) {
            $Ebook = Ebook::where('judul', 'like', '%' . $request->search . '%')
                ->orWhere('pengarang', 'like', '%' . $request->search . '%')
                ->orWhere('penerbit', 'like', '%' . $request->search . '%')
                ->orWhere('tahun_terbit', 'like', '%' . $request->search . '%')
                ->orWhere('kode_Ebook', 'like', '%' . $request->search . '%')
                ->paginate(10);
        } elseif ($kategori_id !== null) {
            $kategori = Kategori::find($kategori_id);
            $Ebook = $kategori->kategori_ebook()->paginate(10);
        } else {
            $Ebook = Ebook::paginate(10);
        }

        $kategori = Kategori::all();
        // dd($Ebook);
        return view('page.Ebook.index', compact('Ebook', 'kategori'));
    }

    public function detailEbook($id)
    {

        $Ebook = Ebook::find($id);
        return view('page.Ebook.detail', ['Ebook' => $Ebook]);
    }

    

    public function downloadFile(Request $request)
    {
        $fileUrl = 'http://pinter_app.test/public/files/' . $request->input('file_path');

        $response = Http::get($fileUrl);

        return response($response->body(), $response->status(), [
            'Content-Disposition' => 'attachment; filename="' . $request->file_path . '"',
            'Content-Type' => 'application/pdf', // Ubah sesuai jenis konten
        ]);
    }

}
