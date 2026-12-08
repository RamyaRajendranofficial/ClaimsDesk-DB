USE CLAIMS_DB;
GO
CREATE TABLE dbo.ClaimNote (
    NoteId      INT IDENTITY(1,1) PRIMARY KEY,
    ClaimId     INT           NOT NULL,
    Note        NVARCHAR(MAX) NOT NULL,   -- LOB column
    CreatedOn   DATETIME      NOT NULL DEFAULT GETDATE(),
    RowVer      ROWVERSION
);
GO
