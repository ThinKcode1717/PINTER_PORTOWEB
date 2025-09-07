<?php

namespace App\Models;

use App\Models\Kategori;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Ebook extends Model
{
    use HasFactory;

    protected $table = "ebook";
    protected $fillable = [
        'judul',
        'pengarang',
        'penerbit',
        'tahun_terbit',
        'gambar',
        'file'
    ];

    /**
     * The roles that belong to the Buku
     *
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function kategori_ebook()
    {
        return $this->belongsToMany(Kategori::class, 'kategori_buku', 'ebook_id', 'kategori_id');
    }

}
