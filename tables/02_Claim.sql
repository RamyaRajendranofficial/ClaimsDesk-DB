USE CLAIMS_DB;
GO
-- TEST TRAP: no primary key (DMS readiness / data assessment finding)
CREATE TABLE dbo.Claim (
    ClaimId     INT IDENTITY(1,1) NOT NULL,
    ClaimNo     VARCHAR(20)   NOT NULL,
    CustomerId  INT           NOT NULL,   -- customer lives in CUSTOMER_DB (cross-database reference, no FK)
    Amount      DECIMAL(12,2) NOT NULL,
    Reason      NVARCHAR(400) NULL,
    Status      VARCHAR(20)   NOT NULL,
    FiledOn     DATETIME      NOT NULL
);
GO
