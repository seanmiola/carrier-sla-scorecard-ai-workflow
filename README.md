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
ShipmentID	CarrierName	ServiceLevel	DestZip	ShipDate	PromisedDeliveryDate	ActualDeliveryDate	DaysLate	ClaimAmount
SHP-1002	FastParcel Express	2-Day Air	75201	2026-11-02	2026-11-04	2026-11-06	2	58.00
SHP-1004	FastParcel Express	2-Day Air	75201	2026-11-04	2026-11-06	2026-11-09	3	61.25
SHP-1012	FastParcel Express	2-Day Air	75201	2026-11-05	2026-11-07	2026-11-09	2	59.50
SHP-1006	MetroFreight LTL	Standard LTL	60601	2026-11-03	2026-11-06	2026-11-08	2	325.00
SHP-1010	RegionalDirect	Next Day Ground	33602	2026-11-04	2026-11-05	2026-11-07	2	16.00
