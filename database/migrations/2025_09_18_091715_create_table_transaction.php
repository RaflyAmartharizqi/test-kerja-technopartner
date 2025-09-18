<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('transactions', function (Blueprint $table) {
            $table->id();
            $table->enum('description', ['Pembelian', 'Penjualan']);
            $table->date('date');
            $table->integer('qty');
            $table->decimal('cost', 15, 4)->nullable();
            $table->decimal('price', 15, 4)->nullable();
            $table->decimal('total_cost', 18, 4)->nullable();
            $table->integer('qty_balance');
            $table->decimal('value_balance', 18, 4)->default(0);
            $table->decimal('hpp', 15, 6)->nullable();
            $table->softDeletes();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('table_transaction');
    }
};
