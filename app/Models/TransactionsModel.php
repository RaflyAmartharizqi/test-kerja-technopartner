<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class TransactionsModel extends Model
{
    use HasFactory, SoftDeletes;

    protected $table = 'transactions';
    protected $primaryKey = 'id';
    protected $fillable = [
        'description',
        'date',
        'qty',
        'cost',
        'price',
        'total_cost',
        'qty_balance',
        'value_balance',
        'hpp',
    ];
}
