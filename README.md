# customer_relationship_management
AN end to end data preparation and executive analytics project using My SQL to clean raw CRM records and extract sales performance metrics
# CRM Sales Pipeline Data Engineering & Executive Analytics Pipeline

## 🚀 Project Overview
Real-world CRM data is frequently unstructured and filled with operational entry errors. This project implements a structured two-phase MySQL data pipeline to transform raw, dirty sales event logs into a production-ready analytical schema (Star Schema design) and extracts high-level executive performance metrics.

## 🛠️ Tech Stack & Technical Competencies
* *Database Engine:* MySQL / MySQL Workbench
* *Architecture:* Star Schema Design (Fact & Dimension Tables)
* *SQL Highlights:* Conditional Aggregation, Advanced String Parsing, Multi-Criteria Relational Joins, Type Casting, Relational Integrity Audits.

---

## 🔧 Phase 1: Data Preparation & Engineering Pipeline
1. *Schema Normalization:* Standardized mixed-case text entries across disconnected platform logs using uniform text styling constraints.
2. *Structural Error Mitigation:* Applied conditional CASE WHEN logical handling to resolve data-entry anomalies (e.g., transforming structural typos like 'technolgy' into standardized 'Technology' classifications).
3. *Relational Integrity Validation:* Executed an anti-join relational audit to identify orphan records between sales pipeline entries and master corporate account tables, verifying 100% data integrity with zero mismatched entries.

## 📈 Phase 2: Executive Business Intelligence Analytics
Using the clean dimensional modeling layer, the pipeline calculates critical business performance KPIs:
* *The Win Rate KPI:* Analyzed 6,711 total completed sales opportunities to isolate a macro-conversion efficiency rate of *63.15%* (4,238 closed-won contracts).
* *Revenue Concentration:* Discovered that the *Retail* sector represents the primary engine of financial growth, leading the enterprise layout with 799 won deals generating *1,867,528* in gross valuation.
* *Sales Velocity:* Leveraged native date-differential tracking arrays (DATEDIFF) to discover an average cross-platform sales cycle duration of *51.8 days* to successfully advance a prospect to a finalized closed-won milestone.
*
<img width="547" height="196" alt="image" src="https://github.com/user-attachments/assets/962b233d-1cc3-49c1-ad95-7927be23db00" />
<img width="430" height="236" alt="image" src="https://github.com/user-attachments/assets/fde8f9f3-1185-4fe3-b5b4-3420d57384df" />
<img width="505" height="87" alt="image" src="https://github.com/user-attachments/assets/1e301dad-a73e-4b99-998f-394d084a2865" />


