Supply Chain Delivery Performance Analytics

📌 Project Overview

This project analyzes a massive supply chain dataset (180,000+ rows) to identify delivery bottlenecks and compare real-world shipping times against strict regional targets. The goal is to highlight structural delivery failures and provide actionable intelligence to improve customer satisfaction.

🛠️ Tech Stack & Skills Demonstrated

Relational Database: PostgreSQL (Local Server Setup & Data Import)
Data Extraction: SQL (Aggregation, Filtering, Joins, Table Creation)
ETL Automation: Microsoft Excel Power Query (M Code, Automated Pipelines)
Data Modeling & Visualization: Excel Data Model, DAX, Interactive PivotCharts

📊 The Process

Phase 1: Database Management & SQL Extraction

Provisioned a local PostgreSQL server and ingested a raw, enterprise-scale CSV dataset.
Engineered a custom SQL script to query the database, pinpointing orders with a 'Late delivery' status.
Created and populated a secondary table (`shipping_targets`) to define ideal shipping days for key operational regions (USA, France, Germany, Australia).
Executed an `INNER JOIN` to stitch real-world transaction data with target metrics. 
(See `Supply Chain Extraction DBeaver.png` for the raw SQL script).

Phase 2: Automated ETL Pipeline (Power Query)

Established a live direct-database connection via ODBC/Npgsql between Microsoft Excel and the PostgreSQL server.
Built an automated Power Query pipeline to clean the incoming data: removing unnecessary columns, filtering for target regions, and executing a `Left Outer Join` to merge tables without writing additional SQL.
Routed the cleaned dataset (56,000+ rows) directly into the Excel Data Model to bypass spreadsheet row limits and optimize performance.
(See `Power Query Dashboard.png` for the automated applied steps).

Phase 3: Dashboarding & Business Intelligence

Constructed an interactive Data Model PivotChart to visualize the performance gap.
Utilized DAX aggregation (Average Value Field Settings) to accurately compare real vs. target shipping days.
Integrated Slicer controls to allow stakeholders to dynamically filter the dashboard by Delivery Status.

💡 Key Business Insights

1. Critical Bottleneck: The United States region is severely missing its aggressive 2-day shipping target, averaging roughly 3.5 days. This 1.5-day delay requires immediate logistical review.
2. Operational Success: The Australian region is overperforming, beating its 5-day target by completing shipments in an average of 3.5 days.
