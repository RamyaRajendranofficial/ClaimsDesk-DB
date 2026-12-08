USE CLAIMS_DB;
GO
CREATE OR ALTER TRIGGER dbo.trg_ClaimAudit ON dbo.Claim AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.ClaimNote (ClaimId, Note) SELECT ClaimId, 'Status changed to ' + Status FROM inserted;
END
GO
