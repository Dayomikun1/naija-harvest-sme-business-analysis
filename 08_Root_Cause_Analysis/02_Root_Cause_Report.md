# Naija Harvest Foods — Root Cause Analysis
Date: 3 December 2026 | Period: 2024–2025 | Synthetic data, estimated results
## Executive conclusion
All 24 months are loss-making. Annual operating loss widened from NGN 28,754,200.97 to 42,918,378.65 (49.26%). Higher expenses explain 71.02% of deterioration; lower gross profit explains 28.98%. These are accounting drivers, not proven real-world causal mechanisms.
## Financial bridge
Revenue: 123,456,539.69 to 110,917,757.01 (-12,538,782.68). Gross profit: 43,625,546.82 to 39,520,742.24 (-4,104,804.58). Expenses: 72,379,747.79 to 82,439,120.89 (+10,059,373.10). Operating profit change: -14,164,177.68; bridge residual zero. Gross margin improved 35.34% to 35.63%; revenue effect on GP -4,430,800.12, margin effect +325,995.54. Worst month Dec 2025 loss 4,700,601.61; best Aug 2024 loss 1,738,315.81.
## Commercial drivers
Volume effect = (43,259-47,766)*2024 revenue per unit = -11,648,842.78; revenue/unit and mix effect = -889,939.90; residual zero. Orders fell 1,317 to 1,183; all 30 customers purchased both years; average order value 93,740.73 to 93,759.73. Invoice IDs are synthetic order proxies. Product revenue changes: Plantain -6,061,734.79; Cassava -5,641,575.83; Maize -1,644,284.18; Garri +808,812.12. Segment changes: Institutional -8,879,004.55; Wholesaler -5,447,591.05; Retailer +1,787,812.92. Institutional orders 376 to 326; wholesale 518 to 450. Geographic declines: Enugu -4,474,253.01, Abuja -2,855,501.91, Kano -2,779,535.38; Edo +2,223,609.11. Product, segment and geography are overlapping views of the same revenue decline; do not add them.
## Cost Pareto
Salaries +3,935,446.08; Rent +1,729,387.10; Utilities +1,128,436.94: combined 67.53% of expense growth. Fixed expenses grew 6,725,266.14 (66.86% of increase); variable grew 3,334,106.96. Full-period fixed share 65.49%. All ten expense categories increased. Payroll headcount, rates, lease terms, tariffs and usage are unavailable; cost inflation or inefficiency cannot be established.
## Operations
Production 49,546 to 45,419; rejection rate 2.93% to 3.09%; accepted units/hour 27.59 to 28.08; write-offs 198 to 192; closing stock 1,706 to 2,269 (+33.0%). Inventory balance, sales/inventory and production/inventory checks each returned zero exceptions. Inventory accumulation merits review but stockout, demand forecasting failure and avoidable waste are not proven. No monetary valuation of waste available; do not add waste costs to COGS.
## Break-even diagnostic
At 2025 gross margin and unchanged operating expenses, annual revenue required to cover expenses = 231,371,220.80 (+108.60% versus actual). At unchanged revenue and margin, expenses would need to fall by 42,918,378.65 (52.06%). These are static sensitivities, not forecasts; variable operating expenses may rise with revenue. Gross margin is not contribution margin.
## Five Whys — cost branch
1. Why loss? Gross profit below expenses (verified).
2. Why worsening? Expenses grew while gross profit declined (verified).
3. Why expenses grew? Salaries, rent and utilities lead increases (verified).
4. Why these costs grew? Possible headcount/pay changes, lease increases, energy prices or usage (hypotheses).
5. Why not contained? Possible budgeting, procurement or capacity planning gaps (hypotheses). Request payroll, leases, invoices and budgets before concluding.
## Five Whys — revenue branch
1. Why gross profit fell? Revenue fell despite slightly better margin (verified).
2. Why revenue fell? Lower volume accounts for 92.90% of decline (verified).
3. Why volume fell? Fewer orders, especially institutional and wholesale (verified association).
4. Why fewer orders? Possible demand, competition, service, pricing or ordering cycles (unverified).
5. Why not addressed? Possible account monitoring or retention process gaps (unverified). Request order history, lost-order reasons, interviews and competitor data.
## Fishbone (cause categories)
Commercial: fewer orders; institutional/wholesale weakness. Cost: payroll, rent, utilities increases. Product: Plantain and Cassava declines. Operations: slightly higher rejection and rising stock; efficiency improved. External: inflation, competition, demand shifts unverified. Management: budgeting/account management gaps unverified. Effect: worsening operating loss.
## Priority and validation plan
P1 Cost growth — Finance/HR: reconcile payroll, leases, energy bills; 30 days; quantify rate versus usage/headcount effects. P1 Order frequency — Sales: interview institutional and wholesale accounts; 30 days; track orders/customer, units and repeat order rate. P2 Product/geography — Commercial: review Plantain/Cassava and Enugu/Abuja/Kano; 45 days; measure revenue recovery and gross profit. P2 Inventory — Operations: assess demand forecast, ageing and service levels; 45 days; track closing stock and rejection. P3 Margin/mix — Finance: analyse SKU prices, discounts and unit costs; 60 days; track gross margin and revenue/unit. Targets and owners are proposed, not agreed.
## Evidence and limitations
01_Root_Cause_Queries.sql and Evidence CSV files are reproducible SQL extracts. Annual figures reconcile with Phase C. Synthetic data cannot establish actual management decisions, market conditions, cash flows or causality. No operating expense allocation to products/customers. Phase C full-period PDF and screenshot tasks remain separate.
