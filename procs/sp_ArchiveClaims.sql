USE CLAIMS_DB;
GO
-- TEST TRAP: no code calls this procedure (unused DB object)
CREATE OR ALTER PROCEDURE dbo.sp_ArchiveClaims
AS
BEGIN
    DELETE FROM dbo.Claim WHERE Status = 'Rejected' AND FiledOn < DATEADD(YEAR, -2, GETDATE());
END
GO
