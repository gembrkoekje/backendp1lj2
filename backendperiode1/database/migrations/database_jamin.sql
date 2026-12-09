-- Step: 00
-- Goal: Drop existing Jamin tables (in volgorde van de foreign keys)
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- 02            01-11-2026      Backend LJ2                 Leverancier Quality Street toegevoegd,
--                                                           Winegums IsActief = 0, Opmerking VARCHAR(255)
-- 03            25-11-2026      Backend LJ2                 Tabel Contact toegevoegd met relatie naar Leverancier,
--                                                           De Bron IsActief = 0, Opmerking VARCHAR(250),
--                                                           leverdatums volgens opdracht 3
-- 04            09-12-2026      Backend LJ2                 Opdracht 4: product Drop ninja's, leverancier Hom Ken Food
--                                                           zonder contactgegevens (ContactId NULL)
-- **********************************************************************************/

DROP TABLE IF EXISTS ProductPerLeverancier;
DROP TABLE IF EXISTS ProductPerAllergeen;
DROP TABLE IF EXISTS Magazijn;
DROP TABLE IF EXISTS Allergeen;
DROP TABLE IF EXISTS Leverancier;
DROP TABLE IF EXISTS Contact;
DROP TABLE IF EXISTS Product;


-- Step: 01
-- Goal: Create table Product
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS Product
(
     Id                 INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,Naam               VARCHAR(100)                    NOT NULL
    ,Barcode            VARCHAR(20)                     NOT NULL
    ,IsActief           BIT                             NOT NULL    DEFAULT 1
    ,Opmerking          VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt    DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd     DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_Product_Id   PRIMARY KEY CLUSTERED(Id)
) ENGINE=InnoDB;


-- Step: 02
-- Goal: Fill table Product with data
-- **********************************************************************************

INSERT INTO Product
(
     Naam
    ,Barcode
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     ('Mintnopjes', '8719587231278', 1, NULL, NOW(6), NOW(6))
    ,('Schoolkrijt', '8719587326713', 1, NULL, NOW(6), NOW(6))
    ,('Honingdrop', '8719587327836', 1, NULL, NOW(6), NOW(6))
    ,('Zure Beren', '8719587321441', 1, NULL, NOW(6), NOW(6))
    ,('Cola Flesjes', '8719587321237', 1, NULL, NOW(6), NOW(6))
    ,('Turtles', '8719587322245', 1, NULL, NOW(6), NOW(6))
    ,('Witte Muizen', '8719587328256', 1, NULL, NOW(6), NOW(6))
    ,('Reuzen Slangen', '8719587325641', 1, NULL, NOW(6), NOW(6))
    ,('Zoute Rijen', '8719587322739', 1, NULL, NOW(6), NOW(6))
    ,('Winegums', '8719587327527', 0, 'Wordt niet meer geproduceerd', NOW(6), NOW(6))
    ,('Drop Munten', '8719587322345', 1, NULL, NOW(6), NOW(6))
    ,('Kruis Drop', '8719587322265', 1, NULL, NOW(6), NOW(6))
    ,('Zoute Ruitjes', '8719587323256', 1, NULL, NOW(6), NOW(6))
    ,('Drop ninja''s', '8719587323277', 1, NULL, NOW(6), NOW(6));


-- Step: 03
-- Goal: Create table Contact
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            25-11-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS Contact
(
     Id                 INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,Straat             VARCHAR(100)                    NOT NULL
    ,Huisnummer         VARCHAR(10)                     NOT NULL
    ,Postcode           VARCHAR(7)                      NOT NULL
    ,Stad               VARCHAR(100)                    NOT NULL
    ,IsActief           BIT                             NOT NULL    DEFAULT 1
    ,Opmerking          VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt    DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd     DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_Contact_Id   PRIMARY KEY CLUSTERED(Id)
) ENGINE=InnoDB;


-- Step: 04
-- Goal: Fill table Contact with data
-- **********************************************************************************

INSERT INTO Contact
(
     Straat
    ,Huisnummer
    ,Postcode
    ,Stad
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     ('Van Gilslaan', '34', '1045CB', 'Hilvarenbeek', 1, NULL, NOW(6), NOW(6))
    ,('Den Dolderpad', '2', '1067RC', 'Utrecht', 1, NULL, NOW(6), NOW(6))
    ,('Fredo Raalteweg', '257', '1236OP', 'Nijmegen', 1, NULL, NOW(6), NOW(6))
    ,('Bertrand Russellhof', '21', '2034AP', 'Den Haag', 1, NULL, NOW(6), NOW(6))
    ,('Leon van Bonstraat', '213', '145XC', 'Lunteren', 1, NULL, NOW(6), NOW(6))
    ,('Bea van Lingenlaan', '234', '2197FG', 'Sint Pancras', 1, NULL, NOW(6), NOW(6));


-- Step: 05
-- Goal: Create table Leverancier
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS Leverancier
(
     Id                 INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,Naam               VARCHAR(100)                    NOT NULL
    ,ContactPersoon     VARCHAR(100)                    NOT NULL
    ,LeverancierNummer  VARCHAR(20)                     NOT NULL
    ,Mobiel             VARCHAR(15)                     NOT NULL
    ,ContactId          INT             UNSIGNED            NULL    DEFAULT NULL
    ,IsActief           BIT                             NOT NULL    DEFAULT 1
    ,Opmerking          VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt    DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd     DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_Leverancier_Id                       PRIMARY KEY CLUSTERED(Id)
    ,CONSTRAINT     FK_Leverancier_ContactId_Contact_Id     FOREIGN KEY (ContactId) REFERENCES Contact(Id)
) ENGINE=InnoDB;


-- Step: 06
-- Goal: Fill table Leverancier with data
-- **********************************************************************************

INSERT INTO Leverancier
(
     Naam
    ,ContactPersoon
    ,LeverancierNummer
    ,Mobiel
    ,ContactId
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     ('Venco', 'Bert van Linge', 'L1029384719', '06-28493827', 1, 1, NULL, NOW(6), NOW(6))
    ,('Astra Sweets', 'Jasper del Monte', 'L1029284315', '06-39398734', 2, 1, NULL, NOW(6), NOW(6))
    ,('Haribo', 'Sven Stalman', 'L1029324748', '06-24383291', 3, 1, NULL, NOW(6), NOW(6))
    ,('Basset', 'Joyce Stelterberg', 'L1023845773', '06-48293823', 4, 1, NULL, NOW(6), NOW(6))
    ,('De Bron', 'Remco Veenstra', 'L1023857736', '06-34291234', 5, 0, 'Leverancier is niet actief, gegevens kunnen niet gewijzigd worden', NOW(6), NOW(6))
    ,('Quality Street', 'Johan Nooij', 'L1029234586', '06-23458456', 6, 1, NULL, NOW(6), NOW(6))
    ,('Hom Ken Food', 'Hom Ken', 'L1029234599', '06-23458477', NULL, 1, NULL, NOW(6), NOW(6));


-- Step: 07
-- Goal: Create table Allergeen
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS Allergeen
(
     Id                 INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,Naam               VARCHAR(50)                     NOT NULL
    ,Omschrijving       VARCHAR(250)                    NOT NULL
    ,IsActief           BIT                             NOT NULL    DEFAULT 1
    ,Opmerking          VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt    DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd     DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_Allergeen_Id   PRIMARY KEY CLUSTERED(Id)
) ENGINE=InnoDB;


-- Step: 08
-- Goal: Fill table Allergeen with data
-- **********************************************************************************

INSERT INTO Allergeen
(
     Naam
    ,Omschrijving
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     ('Gluten', 'Dit product bevat gluten', 1, NULL, NOW(6), NOW(6))
    ,('Gelatine', 'Dit product bevat gelatine', 1, NULL, NOW(6), NOW(6))
    ,('AZO-Kleurstof', 'Dit product bevat AZO-kleurstoffen', 1, NULL, NOW(6), NOW(6))
    ,('Lactose', 'Dit product bevat lactose', 1, NULL, NOW(6), NOW(6))
    ,('Soja', 'Dit product bevat soja', 1, NULL, NOW(6), NOW(6));


-- Step: 09
-- Goal: Create table Magazijn
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS Magazijn
(
     Id                     INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,ProductId              INT             UNSIGNED        NOT NULL
    ,VerpakkingsEenheid     DECIMAL(6,2)                    NOT NULL
    ,AantalAanwezig         INT             UNSIGNED            NULL    DEFAULT NULL
    ,IsActief               BIT                             NOT NULL    DEFAULT 1
    ,Opmerking              VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt        DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd         DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_Magazijn_Id                      PRIMARY KEY CLUSTERED(Id)
    ,CONSTRAINT     FK_Magazijn_ProductId_Product_Id    FOREIGN KEY (ProductId) REFERENCES Product(Id)
) ENGINE=InnoDB;


-- Step: 10
-- Goal: Fill table Magazijn with data
-- **********************************************************************************

INSERT INTO Magazijn
(
     ProductId
    ,VerpakkingsEenheid
    ,AantalAanwezig
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 5,   453,  1, NULL, NOW(6), NOW(6))
    ,(2, 2.5, 400,  1, NULL, NOW(6), NOW(6))
    ,(3, 5,   1,    1, NULL, NOW(6), NOW(6))
    ,(4, 1,   800,  1, NULL, NOW(6), NOW(6))
    ,(5, 3,   234,  1, NULL, NOW(6), NOW(6))
    ,(6, 2,   345,  1, NULL, NOW(6), NOW(6))
    ,(7, 1,   795,  1, NULL, NOW(6), NOW(6))
    ,(8, 10,  233,  1, NULL, NOW(6), NOW(6))
    ,(9, 2.5, 123,  1, NULL, NOW(6), NOW(6))
    ,(10, 3,  NULL, 1, NULL, NOW(6), NOW(6))
    ,(11, 2,  367,  1, NULL, NOW(6), NOW(6))
    ,(12, 1,  467,  1, NULL, NOW(6), NOW(6))
    ,(13, 5,  20,   1, NULL, NOW(6), NOW(6));


-- Step: 11
-- Goal: Create table ProductPerAllergeen
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS ProductPerAllergeen
(
     Id                         INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,ProductId                  INT             UNSIGNED        NOT NULL
    ,AllergeenId                INT             UNSIGNED        NOT NULL
    ,IsActief                   BIT                             NOT NULL    DEFAULT 1
    ,Opmerking                  VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt            DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd             DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_ProductPerAllergeen_Id                          PRIMARY KEY CLUSTERED(Id)
    ,CONSTRAINT     FK_ProductPerAllergeen_ProductId_Product_Id        FOREIGN KEY (ProductId) REFERENCES Product(Id)
    ,CONSTRAINT     FK_ProductPerAllergeen_AllergeenId_Allergeen_Id    FOREIGN KEY (AllergeenId) REFERENCES Allergeen(Id)
) ENGINE=InnoDB;


-- Step: 12
-- Goal: Fill table ProductPerAllergeen with data
-- **********************************************************************************

INSERT INTO ProductPerAllergeen
(
     ProductId
    ,AllergeenId
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 2, 1, NULL, NOW(6), NOW(6))
    ,(1, 1, 1, NULL, NOW(6), NOW(6))
    ,(1, 3, 1, NULL, NOW(6), NOW(6))
    ,(3, 4, 1, NULL, NOW(6), NOW(6))
    ,(6, 5, 1, NULL, NOW(6), NOW(6))
    ,(9, 2, 1, NULL, NOW(6), NOW(6))
    ,(9, 5, 1, NULL, NOW(6), NOW(6))
    ,(10, 2, 1, NULL, NOW(6), NOW(6))
    ,(12, 4, 1, NULL, NOW(6), NOW(6))
    ,(13, 1, 1, NULL, NOW(6), NOW(6))
    ,(13, 4, 1, NULL, NOW(6), NOW(6))
    ,(13, 5, 1, NULL, NOW(6), NOW(6))
    ,(14, 5, 1, NULL, NOW(6), NOW(6));


-- Step: 13
-- Goal: Create table ProductPerLeverancier
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            29-09-2026      Backend LJ2                 New
-- **********************************************************************************/

CREATE TABLE IF NOT EXISTS ProductPerLeverancier
(
     Id                             INT             UNSIGNED        NOT NULL    AUTO_INCREMENT
    ,LeverancierId                  INT             UNSIGNED        NOT NULL
    ,ProductId                      INT             UNSIGNED        NOT NULL
    ,DatumLevering                  DATE                            NOT NULL
    ,Aantal                         INT             UNSIGNED        NOT NULL
    ,DatumEerstVolgendeLevering     DATE                                NULL    DEFAULT NULL
    ,IsActief                       BIT                             NOT NULL    DEFAULT 1
    ,Opmerking                      VARCHAR(250)                        NULL    DEFAULT NULL
    ,DatumAangemaakt                DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6)
    ,DatumGewijzigd                 DATETIME(6)                     NOT NULL    DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)

    ,CONSTRAINT     PK_ProductPerLeverancier_Id                                PRIMARY KEY CLUSTERED(Id)
    ,CONSTRAINT     FK_ProductPerLeverancier_LeverancierId_Leverancier_Id      FOREIGN KEY (LeverancierId) REFERENCES Leverancier(Id)
    ,CONSTRAINT     FK_ProductPerLeverancier_ProductId_Product_Id              FOREIGN KEY (ProductId) REFERENCES Product(Id)
) ENGINE=InnoDB;


-- Step: 14
-- Goal: Fill table ProductPerLeverancier with data
-- **********************************************************************************

INSERT INTO ProductPerLeverancier
(
     LeverancierId
    ,ProductId
    ,DatumLevering
    ,Aantal
    ,DatumEerstVolgendeLevering
    ,IsActief
    ,Opmerking
    ,DatumAangemaakt
    ,DatumGewijzigd
)
VALUES
     (1, 1, '2023-04-09', 23, '2023-04-16', 1, NULL, NOW(6), NOW(6))
    ,(1, 1, '2023-04-18', 21, '2023-04-25', 1, NULL, NOW(6), NOW(6))
    ,(1, 2, '2023-04-09', 12, '2023-04-16', 1, NULL, NOW(6), NOW(6))
    ,(1, 3, '2023-04-10', 11, '2023-04-17', 1, NULL, NOW(6), NOW(6))
    ,(2, 4, '2023-04-14', 16, '2023-04-21', 1, NULL, NOW(6), NOW(6))
    ,(2, 4, '2023-04-21', 23, '2023-04-28', 1, NULL, NOW(6), NOW(6))
    ,(2, 5, '2023-04-14', 45, '2023-04-21', 1, NULL, NOW(6), NOW(6))
    ,(2, 6, '2023-04-14', 30, '2023-04-21', 1, NULL, NOW(6), NOW(6))
    ,(3, 7, '2023-04-12', 12, '2023-04-19', 1, NULL, NOW(6), NOW(6))
    ,(3, 7, '2023-04-19', 23, '2023-04-26', 1, NULL, NOW(6), NOW(6))
    ,(3, 8, '2023-04-10', 12, '2023-04-17', 1, NULL, NOW(6), NOW(6))
    ,(3, 9, '2023-04-11', 1,  '2023-04-18', 1, NULL, NOW(6), NOW(6))
    ,(4, 10, '2023-04-16', 24, '2023-04-30', 1, NULL, NOW(6), NOW(6))
    ,(5, 11, '2023-04-10', 47, '2023-04-17', 1, NULL, NOW(6), NOW(6))
    ,(5, 11, '2023-04-19', 60, '2023-04-26', 1, NULL, NOW(6), NOW(6))
    ,(5, 12, '2023-04-11', 45, NULL, 1, NULL, NOW(6), NOW(6))
    ,(5, 13, '2023-04-12', 23, NULL, 1, NULL, NOW(6), NOW(6))
    ,(7, 14, '2023-04-14', 20, NULL, 1, NULL, NOW(6), NOW(6));
