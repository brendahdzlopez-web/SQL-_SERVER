-- =============================================
-- Author:      Brenda
-- Create date: 28/04/2026
-- Description: Restituisce la lista di tutti gli studenti
-- =============================================
CREATE PROCEDURE sp_GetAllStudenti 
AS
BEGIN 
    SET NOCOUNT ON;
    SELECT * FROM Studenti;
END
GO

-- =============================================
CREATE PROCEDURE GetStudenteByName
    @Nome NVARCHAR(100) 
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         StudenteId,
         Nome + ' - ' + Cognome AS [Nome Completo],
         ISNULL(CONVERT(NVARCHAR, DataNascita, 103), 'N/D') AS DataNascita,
         ISNULL(CONVERT(NVARCHAR, Email), 'N/D') AS Email, 
         ISNULL(CONVERT(NVARCHAR, Telefono), '000000000') AS Telefono,
         ISNULL(CONVERT(NVARCHAR, CodiceFiscale), 'CF--NULL') AS CodiceFiscale
    FROM Studenti
    WHERE Nome = @Nome;
END   
GO

EXEC sp_GetAllStudenti;

EXEC GetStudenteByName 'Anna';