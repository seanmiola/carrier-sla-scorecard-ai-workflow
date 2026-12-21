CREATE TABLE CarrierShipments (
    ShipmentID VARCHAR(20) PRIMARY KEY,
    CarrierName VARCHAR(50),
    ServiceLevel VARCHAR(30),
    OriginHub VARCHAR(30),
    DestZip VARCHAR(10),
    DestState VARCHAR(2),
    ShipDate DATE,
    PromisedDeliveryDate DATE,
    ActualDeliveryDate DATE,
    FreightCharge DECIMAL(10,2),
    GuaranteedSLA BIT,
    DamageReported BIT
);
