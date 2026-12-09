-- Step: 01
-- Goal: Stored procedure spGetAllergenen
--       Haalt alle actieve allergenen op voor de keuzelijst op het scherm Overzicht Allergenen
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            09-12-2026      Backend LJ2                 New
-- **********************************************************************************/

USE backendp1lj2;

DROP PROCEDURE IF EXISTS spGetAllergenen;

DELIMITER $$

CREATE PROCEDURE spGetAllergenen()
BEGIN
    SELECT   ALLE.Id
            ,ALLE.Naam
    FROM     Allergeen AS ALLE
    WHERE    ALLE.IsActief = 1
    ORDER BY ALLE.Naam ASC;
END$$

DELIMITER ;


-- Step: 02
-- Goal: Stored procedure spCountProductenMetAllergenen
--       Telt het aantal regels (product + allergeen) op het scherm Overzicht Allergenen
--       (nodig voor de pagination). p_AllergeenId NULL = alle allergenen
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            09-12-2026      Backend LJ2                 New
-- **********************************************************************************/

DROP PROCEDURE IF EXISTS spCountProductenMetAllergenen;

DELIMITER $$

CREATE PROCEDURE spCountProductenMetAllergenen
(
    IN p_AllergeenId INT UNSIGNED
)
BEGIN
    SELECT   COUNT(PPAL.Id)         AS Totaal
    FROM     ProductPerAllergeen    AS PPAL
    INNER JOIN Product              AS PROD
            ON PROD.Id = PPAL.ProductId
    INNER JOIN Allergeen            AS ALLE
            ON ALLE.Id = PPAL.AllergeenId
    WHERE    PPAL.IsActief = 1
      AND    ALLE.IsActief = 1
      AND    (p_AllergeenId IS NULL OR ALLE.Id = p_AllergeenId);
END$$

DELIMITER ;


-- Step: 03
-- Goal: Stored procedure spGetProductenMetAllergenen
--       Haalt een pagina producten met allergenen op, gesorteerd op naam product (A-Z)
--       (server-side pagination met LIMIT en OFFSET). p_AllergeenId NULL = alle allergenen
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            09-12-2026      Backend LJ2                 New
-- **********************************************************************************/

DROP PROCEDURE IF EXISTS spGetProductenMetAllergenen;

DELIMITER $$

CREATE PROCEDURE spGetProductenMetAllergenen
(
     IN p_AllergeenId INT UNSIGNED
    ,IN p_Limit       INT UNSIGNED
    ,IN p_Offset      INT UNSIGNED
)
BEGIN
    SELECT   PROD.Id                AS ProductId
            ,PROD.Naam              AS ProductNaam
            ,ALLE.Naam              AS AllergeenNaam
            ,ALLE.Omschrijving
            ,MAGA.AantalAanwezig
    FROM     ProductPerAllergeen    AS PPAL
    INNER JOIN Product              AS PROD
            ON PROD.Id = PPAL.ProductId
    INNER JOIN Allergeen            AS ALLE
            ON ALLE.Id = PPAL.AllergeenId
    LEFT JOIN Magazijn              AS MAGA
            ON MAGA.ProductId = PROD.Id
    WHERE    PPAL.IsActief = 1
      AND    ALLE.IsActief = 1
      AND    (p_AllergeenId IS NULL OR ALLE.Id = p_AllergeenId)
    ORDER BY PROD.Naam ASC
            ,ALLE.Naam ASC
    LIMIT    p_Limit
    OFFSET   p_Offset;
END$$

DELIMITER ;


-- Step: 04
-- Goal: Stored procedure spGetLeverancierGegevensByProductId
--       Haalt de leverancier van een product op met de contactgegevens.
--       LEFT JOIN op Contact: een leverancier zonder contactgegevens (ContactId NULL)
--       wordt ook getoond, de adresvelden zijn dan NULL
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            09-12-2026      Backend LJ2                 New
-- **********************************************************************************/

DROP PROCEDURE IF EXISTS spGetLeverancierGegevensByProductId;

DELIMITER $$

CREATE PROCEDURE spGetLeverancierGegevensByProductId
(
    IN p_ProductId INT UNSIGNED
)
BEGIN
    SELECT   PROD.Naam              AS ProductNaam
            ,LEVE.Naam              AS LeverancierNaam
            ,LEVE.ContactPersoon
            ,LEVE.Mobiel
            ,CONT.Stad
            ,CONT.Straat
            ,CONT.Huisnummer
    FROM     ProductPerLeverancier  AS PPLE
    INNER JOIN Product              AS PROD
            ON PROD.Id = PPLE.ProductId
    INNER JOIN Leverancier          AS LEVE
            ON LEVE.Id = PPLE.LeverancierId
    LEFT JOIN Contact               AS CONT
            ON CONT.Id = LEVE.ContactId
    WHERE    PPLE.ProductId = p_ProductId
    ORDER BY PPLE.DatumLevering DESC
    LIMIT    1;
END$$

DELIMITER ;
