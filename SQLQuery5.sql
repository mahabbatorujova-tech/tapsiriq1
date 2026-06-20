/* Tapsiriq 5 Case-1*/

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);
INSERT INTO Customers (CustomerID, FullName, Phone, Email) VALUES
(1, '   ali mammadov   ', '0551234567', 'ali.mammadov@gmail.com'),

(2, 'LEYLA QASIMLI', '+994551112233', 'leyla.qasimli@yahoo.com'),

(3, '  rAsIm  kerimov', '994551234567', 'rasim.kerimovmail.com'),  -- səhv email ( @ yoxdur )

(4, 'nigar HUSEYNOVA   ', '0557654321', '  nigar.huseynova@mail.ru'),

(5, '   ELVIN   ABDULLAYEV', '+994507654321', 'elvin.abdullayev@company.az'),

(6, 'turan', '501234567', 'turan@gmail.com'), -- səhv telefon formatı

(7, '   sevda  memmedova  ', '994507778899', NULL),

(8, 'KAMRAN ISMAYILOV', '0550001122', 'kamran.ismayilov@outlook.com');
select * from Customers
/* Tələb olunur:
Ad və soyadı təmizləyin (sağ-sol boşluqları silin).
Ad və soyadın ilk hərfini böyük edin, qalanlarını kiçik edin.
Bütün telefon nömrələrini vahid formata salın: +994XXXXXXXXX
Email domain hissəsini ayrıca sütun kimi çıxarın.
Email-də "@" olmayan səhv dataları tapın.*/

/* Tapsiriq 5 Case-1*/


CREATE TABLE Cards (
    CardID INT PRIMARY KEY,
    CardNumber VARCHAR(25),
    CustomerName VARCHAR(100)
);
INSERT INTO Cards (CardID, CardNumber, CustomerName) VALUES

-- ✅ Düzgün 16 rəqəmli
(1, '5478123456789123', 'Ali Mammadov'),
(2, '547812345678912', 'Leyla Qasimli'),
(3, '54781234567891234', 'Rasim Kerimov'),
(4, '54781234A6789123', 'Nigar Huseynova'),
(5, '5478-1234-5678-9123', 'Elvin Abdullayev'),
(6, '5478 1234 5678 9123', 'Sevda Memmedova'),
(7, NULL, 'Turan Aliyev'),
(8, 'ABCDEF1234567890', 'Kamran Ismayilov');
select * from Cards
/* Tələb olunur:
Kart nömrəsinin yalnız son 4 rəqəmi görünsün:
 ************9123
Kart nömrəsinin uzunluğu 16 deyilsə, səhv kimi işarələyin.
Kart nömrəsində yalnız rəqəm olub-olmadığını yoxlayın (PATINDEX istifadə edin).*/