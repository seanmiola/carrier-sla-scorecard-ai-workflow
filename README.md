# Carrier SLA Scorecard & AI Dispute Workflow (T-SQL + Claude)

## Overview
An end-to-end transportation analytics workflow that tracks carrier on-time delivery (OTD), isolates ZIP-code transit bottlenecks, quantifies Guaranteed Service Refund (GSR) credits, and pairs SQL exception extracts with a structured **Claude AI prompt workflow** to automate carrier dispute packets.

## Business Problem
Manual carrier scorecards and line-by-line delivery audits delay SLA credit recovery and hide recurring regional transit misses until customer complaints spike.

## Solution Architecture
1. **Relational Shipment Schema (`01_schema.sql` & `02_sample_data.sql`):** Tracks parcel and LTL shipments across origin hubs, destination ZIP codes, service levels, guaranteed SLA flags, and damage incidents.
2. **KPI Scorecard & Exception Queries (`03_scorecard_queries.sql`):**
   - Aggregates carrier-level **On-Time Delivery %**, **Damage Rate %**, and **Recoverable SLA Credits**.
   - Pinpoints granular **ZIP-code transit failures** (e.g., recurring 2-day air delays into `75201`).
   - Extracts verified late guaranteed shipments ready for dispute filing.
3. **Claude AI Dispute & QBR Agent (`claude_dispute_agent_prompt.md`):** Structured prompt with strict source-data validation guardrails that converts SQL exception extracts into carrier-specific credit claim emails and routing recommendations.

## Tools Used
* **T-SQL / Azure SQL Database** (KPI aggregations, `CASE` conditional metrics, `DATEDIFF` transit variance)
* **Anthropic Claude** (Structured prompt engineering & source-verified dispute summarization)
## Sample Query Output
<img width="1335" height="161" alt="image" src="https://github.com/user-attachments/assets/21f48d14-798e-478e-8121-3126e3939dc7" />

