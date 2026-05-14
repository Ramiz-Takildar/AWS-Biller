#!/bin/bash

USD_TO_INR=83

echo ""
printf "%-55s %15s %15s\n" "SERVICE" "COST (USD)" "COST (INR)"
printf "%-55s %15s %15s\n" "-------------------------------------------------------" "---------------" "---------------"

aws ce get-cost-and-usage \
  --time-period Start=$(date +%Y-%m-01),End=$(date +%Y-%m-%d) \
  --granularity MONTHLY \
  --metrics "UnblendedCost" \
  --group-by Type=DIMENSION,Key=SERVICE \
| jq -r '
.ResultsByTime[].Groups[]
| "\(.Keys[0])\t\(.Metrics.UnblendedCost.Amount)"
' | awk -F '\t' -v rate="$USD_TO_INR" '
{
    usd = $2 + 0
    inr = usd * rate

    total_usd += usd
    total_inr += inr

    printf "%-55s %15s %15s\n",
           $1,
           sprintf("$%.2f", usd),
           sprintf("₹%.2f", inr)
}
END {
    printf "\n%-55s %15s %15s\n",
           "-------------------------------------------------------",
           "---------------",
           "---------------"

    printf "%-55s %15s %15s\n",
           "TOTAL",
           sprintf("$%.2f", total_usd),
           sprintf("₹%.2f", total_inr)
}
'
