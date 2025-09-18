<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\TransactionsModel;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;
use Illuminate\Support\Facades\Validator;
use App\Helper\ApiResponse;
use App\Helper\RecalculateBalance;

class TransactionsController extends Controller
{
    public function index()
    {
        $transactions = TransactionsModel::orderBy('date', 'asc')->get();
        return ApiResponse::success("Get Transactions Successfully", 200, $transactions);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'description' => 'required|in:Pembelian,Penjualan',
            'date' => 'required|date',
            'qty' => 'required|integer|min:1',
            'price' => 'required_if:description,Penjualan|nullable|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return ApiResponse::error("Validation failed", 422, $validator->errors());
        }

        DB::beginTransaction();
        try {
            $tx = TransactionsModel::create(array_merge($request->all(), ['cost' => null, 'total_cost' => null]));

            $all = TransactionsModel::orderBy('date')->orderBy('id')->get();
            $recalc = RecalculateBalance::recalculateBalances($all);

            if ($recalc['hasNegative']) {
                DB::rollBack();
                return response()->json(['message' => 'Operation would cause negative stock at some point.'], 422);
            }

            foreach ($recalc['transactions'] as $r) {
                TransactionsModel::where('id', $r['id'])->update([
                    'cost' => $r['cost'],
                    'total_cost' => $r['total_cost'],
                    'qty_balance' => $r['qty_balance'],
                    'value_balance' => $r['value_balance'],
                    'hpp' => $r['hpp'],
                ]);
            }
            DB::commit();
            return ApiResponse::success("Transaction created successfully", 201, $tx);
        } catch (\Exception $e) {
            return ApiResponse::error("Failed to create transaction", 500, ['error' => $e->getMessage()]);
        }
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'description' => 'required|in:Pembelian,Penjualan',
            'date' => 'required|date',
            'qty' => 'required|integer|min:1',
            'price' => 'required_if:description,Penjualan|nullable|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return ApiResponse::error("Validation failed", 422, $validator->errors());
        }

        $transaction = TransactionsModel::find($id);
        if (!$transaction) {
            return ApiResponse::error("Transaction not found", 404);
        }

        DB::beginTransaction();
        try {
            $tx = TransactionsModel::findOrFail($id);
            $tx->update($request->all());

            $all = TransactionsModel::orderBy('date')->orderBy('id')->get();
            $recalc = RecalculateBalance::recalculateBalances($all);


            if ($recalc['hasNegative']) {
                DB::rollBack();
                return response()->json(['message' => 'Operation would cause negative stock at some point.'], 422);
            }

            foreach ($recalc['transactions'] as $r) {
                TransactionsModel::where('id', $r['id'])->update([
                'cost' => $r['cost'],
                'total_cost' => $r['total_cost'],
                'qty_balance' => $r['qty_balance'],
                'value_balance' => $r['value_balance'],
                'hpp' => $r['hpp'],
                ]);
            }
            DB::commit();
            return ApiResponse::success("Transaction updated successfully", 200, $transaction);
        } catch (\Exception $e) {
            DB::rollBack();
            return ApiResponse::error("Failed to update transaction", 500, ['error' => $e->getMessage()]);
        }
    }

    public function destroy($id)
    {
        $transaction = TransactionsModel::find($id);
        if (!$transaction) {
            return ApiResponse::error("Transaction not found", 404);
        }

        DB::beginTransaction();
        try {
            $all = Transaction::orderBy('date')->orderBy('id')->get();
            $recalc = RecalculateBalance::recalculate($all, $id);

            if ($recalc['hasNegative']) {
                DB::rollBack();
                return response()->json(['message' => 'Operation would cause negative stock at some point.'], 422);
            }

            foreach ($recalc['transactions'] as $r) {
                TransactionsModel::where('id', $r['id'])->update([
                    'cost' => $r['cost'],
                    'total_cost' => $r['total_cost'],
                    'qty_balance' => $r['qty_balance'],
                    'value_balance' => $r['value_balance'],
                    'hpp' => $r['hpp'],
                ]);
            }
            DB::commit();
            return ApiResponse::success("Transaction deleted successfully", 200);
        } catch (\Exception $e) {
            DB::rollBack();
            return ApiResponse::error("Failed to delete transaction", 500, ['error' => $e->getMessage()]);
        }
    }
}
