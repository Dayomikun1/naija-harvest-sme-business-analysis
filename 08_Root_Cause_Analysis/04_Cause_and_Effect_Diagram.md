# Cause-and-effect (fishbone) diagram
Solid evidence describes accounting drivers; hypotheses require investigation.
```mermaid
flowchart LR
 A["Cost: salaries, rent, utilities increased"] --> Z["Operating loss worsened by NGN 14.16m"]
 B["Commercial: fewer orders, lower volume"] --> Z
 C["Product: Plantain and Cassava decline"] --> B
 D["Customers: institutional and wholesale decline"] --> B
 E["Operations: rising closing stock, higher rejection rate"] -. "possible secondary issue" .-> Z
 F["External: inflation, competition, demand"] -. "unverified" .-> A
 F -. "unverified" .-> B
 G["Management: budgeting and account monitoring"] -. "unverified" .-> A
 G -. "unverified" .-> B
```
Do not add overlapping product/customer/geography impacts. No evidence of actual external or management causes in synthetic data.
