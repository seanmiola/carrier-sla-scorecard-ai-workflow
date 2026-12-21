-- 1. Carrier KPI Scorecard (On-Time Delivery %, Damage Rate, & Refundable SLA Exposure)
SELECT 
    CarrierName,
    COUNT(*) AS TotalShipments,
    SUM(CASE WHEN ActualDeliveryDate <= PromisedDeliveryDate THEN 1 ELSE 0 END) AS OnTimeShipments,
    CAST(100.0 * SUM(CASE WHEN ActualDeliveryDate <= PromisedDeliveryDate THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS OnTimePct,
    CAST(100.0 * SUM(CAST(DamageReported AS INT)) / COUNT(*) AS DECIMAL(5,1)) AS DamageRatePct,
    SUM(CASE WHEN GuaranteedSLA = 1 AND ActualDeliveryDate > PromisedDeliveryDate THEN FreightCharge ELSE 0 END) AS RecoverableSLACredits
FROM CarrierShipments
GROUP BY CarrierName
ORDER BY OnTimePct ASC;

-- 2. Granular ZIP-Code & Lane Exception Detector
SELECT 
    CarrierName,
    OriginHub,
    DestZip,
    DestState,
    COUNT(*) AS Shipments,
    SUM(CASE WHEN ActualDeliveryDate > PromisedDeliveryDate THEN 1 ELSE 0 END) AS LateCount,
    AVG(DATEDIFF(DAY, PromisedDeliveryDate, ActualDeliveryDate)) AS AvgDaysVariance
FROM CarrierShipments
GROUP BY CarrierName, OriginHub, DestZip, DestState
HAVING SUM(CASE WHEN ActualDeliveryDate > PromisedDeliveryDate THEN 1 ELSE 0 END) > 0
ORDER BY LateCount DESC;

-- 3. Automated Dispute Evidence Extract (Feeds Claude Agent Workflow)
SELECT 
    ShipmentID,
    CarrierName,
    ServiceLevel,
    DestZip,
    ShipDate,
    PromisedDeliveryDate,
    ActualDeliveryDate,
    DATEDIFF(DAY, PromisedDeliveryDate, ActualDeliveryDate) AS DaysLate,
    FreightCharge AS ClaimAmount
FROM CarrierShipments
WHERE GuaranteedSLA = 1 
  AND ActualDeliveryDate > PromisedDeliveryDate
ORDER BY CarrierName, ShipDate;
