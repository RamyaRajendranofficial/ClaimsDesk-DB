-- NOT part of the Git scripts on purpose. Run it ONLY on your local SQL Server after the others,
-- to test "Git scripts vs live database": the live DB will have a procedure that Git does not have.
USE CLAIMS_DB;
GO
CREATE OR ALTER PROCEDURE dbo.sp_HotfixStatus AS
BEGIN
    UPDATE dbo.Claim SET Status = 'Open' WHERE Status IS NULL;
END
GO
