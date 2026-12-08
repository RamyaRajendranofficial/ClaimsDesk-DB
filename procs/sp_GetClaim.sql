USE CLAIMS_DB;
GO
CREATE OR ALTER PROCEDURE dbo.sp_GetClaim
    @ClaimId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT c.ClaimNo, c.Amount, c.CustomerId, c.Status,
           (SELECT COUNT(*) FROM dbo.ClaimNote n WHERE n.ClaimId = c.ClaimId) AS Notes
    FROM dbo.Claim c
    WHERE c.ClaimId = @ClaimId;
END
GO
