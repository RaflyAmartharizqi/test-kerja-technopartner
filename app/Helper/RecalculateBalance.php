<?php

namespace App\Helper;

class RecalculateBalance
{
    public static function recalculateBalances($collection)
    {
        $prevQty = 0;
        $prevValue = 0.0;
        $prevHpp = 0.0;

        $result = [];
        $hasNegative = false;

        foreach ($collection as $row) {
            $description = $row->description;
            $qty = (int) $row->qty;


            if ($description === 'Pembelian') {
                $cost = (float) $row->price;
            } else {
                $cost = $prevHpp;
            }

            $totalCost = $qty * $cost;

            $qtyBalance = $prevQty + $qty;
            $valueBalance = $prevValue + $totalCost;

            $hpp = $qtyBalance != 0 ? ($valueBalance / $qtyBalance) : $prevHpp;

            if ($qtyBalance < 0) {
                $hasNegative = true;
            }


            $result[] = [
                'id' => $row->id,
                'cost' => $cost, 6,
                'total_cost' => round($totalCost, 4),
                'qty_balance' => $qtyBalance,
                'value_balance' => round($valueBalance, 4),
                'hpp' => round($hpp, 6),
            ];

            $prevQty = $qtyBalance;
            $prevValue = $valueBalance;
            $prevHpp = $hpp;
        }
        return ['transactions' => $result, 'hasNegative' => $hasNegative];
    }
}