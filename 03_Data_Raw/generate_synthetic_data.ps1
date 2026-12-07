$ErrorActionPreference = "Stop"
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$rand = [System.Random]::new(20261122)
function Pick($arr) { return $arr[$rand.Next(0,$arr.Count)] }
$products = @(
 [pscustomobject]@{ProductID="P001";ProductName="Garri";Category="Cassava";UnitOfMeasure="1kg pack";StandardSellingPrice_NGN=1850},
 [pscustomobject]@{ProductID="P002";ProductName="Cassava Flour";Category="Cassava";UnitOfMeasure="1kg pack";StandardSellingPrice_NGN=2300},
 [pscustomobject]@{ProductID="P003";ProductName="Plantain Flour";Category="Plantain";UnitOfMeasure="1kg pack";StandardSellingPrice_NGN=4200},
 [pscustomobject]@{ProductID="P004";ProductName="Maize Flour";Category="Grain";UnitOfMeasure="1kg pack";StandardSellingPrice_NGN=1950}
)
$states=@("Lagos","Ogun","Oyo","Abuja","Rivers","Kano","Delta","Edo","Enugu","Kaduna")
$types=@("Wholesaler","Retailer","Institutional")
$channels=@("Direct Sales","Distributor","Referral","Online")
$customers=@()
for($i=1;$i -le 30;$i++){
 $customers += [pscustomobject]@{CustomerID=("C{0:D3}" -f $i);CustomerName=("Customer Account {0:D2}" -f $i);CustomerType=(Pick $types);State=$states[($i-1)%10];AcquisitionChannel=(Pick $channels);CustomerStartDate="2023-01-01";CustomerStatus="Active"}
}
$products | Export-Csv (Join-Path $base "Products_Synthetic.csv") -NoTypeInformation -Encoding UTF8
$customers | Export-Csv (Join-Path $base "Customers_Synthetic.csv") -NoTypeInformation -Encoding UTF8
$months=@()
for($k=0;$k -lt 24;$k++){ $months += [pscustomobject]@{Year=2024+[math]::Floor($k/12);Month=($k%12)+1} }
$monthlySold=@{}
foreach($mo in $months){foreach($p in $products){$monthlySold["$($mo.Year)-$($mo.Month)-$($p.ProductID)"]=0}}
$sales=@()
for($n=1;$n -le 2500;$n++){
 $mo=Pick $months; $p=Pick $products; $c=Pick $customers; $qty=$rand.Next(8,66)
 $key="$($mo.Year)-$($mo.Month)-$($p.ProductID)"; $monthlySold[$key]+=$qty
 $price=[math]::Round($p.StandardSellingPrice_NGN*(0.94+$rand.NextDouble()*0.14),2)
 $cost=[math]::Round($p.StandardSellingPrice_NGN*(0.57+$rand.NextDouble()*0.15),2)
 $discRate=Pick @(0,0,0.01,0.02,0.03)
 $discount=[math]::Round($qty*$price*$discRate,2)
 $day=$rand.Next(1,[datetime]::DaysInMonth($mo.Year,$mo.Month)+1)
 $dt=Get-Date -Year $mo.Year -Month $mo.Month -Day $day
 $sales += [pscustomobject]@{SalesLineID=("SL{0:D5}" -f $n);InvoiceID=("INV{0:D5}" -f $n);InvoiceDate=$dt.ToString("yyyy-MM-dd");ProductID=$p.ProductID;CustomerID=$c.CustomerID;QuantitySold=$qty;UnitSellingPrice_NGN=$price;DiscountAmount_NGN=$discount;UnitCostAtSale_NGN=$cost}
}
$sales | Sort-Object InvoiceDate | Export-Csv (Join-Path $base "Sales_Synthetic.csv") -NoTypeInformation -Encoding UTF8
$production=@(); $inventory=@(); $opening=@{}
foreach($p in $products){$opening[$p.ProductID]=$rand.Next(250,501)}
foreach($mo in $months){
 foreach($p in $products){
  $prodId=$p.ProductID; $sold=$monthlySold["$($mo.Year)-$($mo.Month)-$prodId"]
  $writeoff=[math]::Max(0,[math]::Round($sold*(0.001+$rand.NextDouble()*0.007)))
  $targetClose=$rand.Next(250,651)
  $accepted=[math]::Max(100,$sold+$writeoff+$targetClose-$opening[$prodId])
  $rejected=[math]::Round($accepted*(0.015+$rand.NextDouble()*0.03))
  $produced=$accepted+$rejected
  $hours=[math]::Round($produced/(24+$rand.NextDouble()*10),1)
  $dt=Get-Date -Year $mo.Year -Month $mo.Month -Day 1
  $receipts=$produced-$rejected
  $close=$opening[$prodId]+$receipts-$sold-$writeoff
  $production += [pscustomobject]@{ProductionRecordID=("PR{0}{1:D2}{2}" -f $mo.Year,$mo.Month,$prodId.Substring(3,1));Month=$dt.ToString("yyyy-MM-dd");ProductID=$prodId;UnitsProduced=$produced;UnitsRejected=$rejected;ProductionHours=$hours;ProductionBatchCount=$rand.Next(2,6)}
  $inventory += [pscustomobject]@{InventoryRecordID=("IN{0}{1:D2}{2}" -f $mo.Year,$mo.Month,$prodId.Substring(3,1));Month=$dt.ToString("yyyy-MM-dd");ProductID=$prodId;OpeningStock=$opening[$prodId];ProductionReceipts=$receipts;UnitsSold=$sold;StockWriteOffs=$writeoff;ClosingStock=$close}
  $opening[$prodId]=$close
 }
}
$production | Export-Csv (Join-Path $base "Production_Synthetic.csv") -NoTypeInformation -Encoding UTF8
$inventory | Export-Csv (Join-Path $base "Inventory_Synthetic.csv") -NoTypeInformation -Encoding UTF8
$cats=@(
 @("Salaries","Fixed","Administration",2100000),@("Rent","Fixed","Administration",900000),@("Insurance","Fixed","Administration",180000),
 @("Utilities","Variable","Production",650000),@("Transportation","Variable","Distribution",520000),@("Marketing","Variable","Sales",430000),
 @("Repairs and Maintenance","Variable","Production",300000),@("Office Expenses","Fixed","Administration",160000),@("Professional Fees","Fixed","Administration",220000),@("Communication","Fixed","Administration",95000)
)
$expenses=@()
foreach($mo in $months){
 $season=1.0; if($mo.Month -in @(11,12,1,2)){$season=1.08}
 $idx=($mo.Year-2024)*12+($mo.Month-1); $trend=1+0.012*$idx
 for($j=0;$j -lt $cats.Count;$j++){
  $cat=$cats[$j]; $amt=[math]::Round($cat[3]*$season*$trend*(0.92+$rand.NextDouble()*0.16),2)
  $dt=Get-Date -Year $mo.Year -Month $mo.Month -Day 1
  $expenses += [pscustomobject]@{ExpenseID=("EX{0}{1:D2}{2:D2}" -f $mo.Year,$mo.Month,($j+1));Month=$dt.ToString("yyyy-MM-dd");ExpenseCategory=$cat[0];Amount_NGN=$amt;CostType=$cat[1];Department=$cat[2];Description=("Illustrative {0} expense for {1}" -f $cat[0],$dt.ToString("MMM yyyy"))}
 }
}
$expenses | Export-Csv (Join-Path $base "Expenses_Synthetic.csv") -NoTypeInformation -Encoding UTF8
Write-Output "Created 6 synthetic tables."
Write-Output "Products: $($products.Count); Customers: $($customers.Count); Sales: $($sales.Count); Production: $($production.Count); Inventory: $($inventory.Count); Expenses: $($expenses.Count)"
$errors=0; foreach($r in $inventory){if(($r.OpeningStock+$r.ProductionReceipts-$r.UnitsSold-$r.StockWriteOffs) -ne $r.ClosingStock){$errors++}}
Write-Output "Inventory reconciliation errors: $errors"
Write-Output "All data files saved to: $base"


