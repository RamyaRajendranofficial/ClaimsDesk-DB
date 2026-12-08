USE CLAIMS_DB;
GO
CREATE OR ALTER PROCEDURE dbo.sp_ListClaims
    @Status VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ClaimId, ClaimNo, Amount, Status
    FROM dbo.Claim
    WHERE Status = @Status
    ORDER BY FiledOn DESC;
END
GO
