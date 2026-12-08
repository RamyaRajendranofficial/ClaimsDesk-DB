USE CLAIMS_DB;
GO
INSERT INTO dbo.Claim (ClaimNo, CustomerId, Amount, Reason, Status, FiledOn) VALUES
 ('CLM-1001', 1, 42000, 'Accident repair', 'Open', '2026-10-01'),
 ('CLM-1002', 2, 18500, 'Hospital bill', 'Approved', '2026-09-12'),
 ('CLM-1003', 1, 7300,  'Windshield', 'Rejected', '2024-02-20');
INSERT INTO dbo.ClaimNote (ClaimId, Note) VALUES (1, 'Surveyor visit booked');
GO
