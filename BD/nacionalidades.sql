-- Nacionalidades como tabla de validación (CodeType y CodeMast de DataFlex)
-- Ejecutar DESPUÉS de futbol.sql. Se puede ejecutar varias veces sin problema.

USE futbol;

CREATE TABLE IF NOT EXISTS `codetype` (
  `Type` varchar(10) NOT NULL,
  `Description` varchar(30) NOT NULL,
  `Comment` mediumtext,
  PRIMARY KEY (`Type`)
);

CREATE TABLE IF NOT EXISTS `codemast` (
  `Type` varchar(10) NOT NULL,
  `Code` varchar(10) NOT NULL,
  `Description` varchar(30) NOT NULL,
  PRIMARY KEY (`Type`, `Code`)
);

INSERT IGNORE INTO codetype (Type, Description)
VALUES ('NACION', 'Nacionalidades');

INSERT IGNORE INTO codemast (Type, Code, Description) VALUES
('NACION', 'ALE', 'Alemán'),
('NACION', 'ARG', 'Argentino'),
('NACION', 'BEL', 'Belga'),
('NACION', 'BRA', 'Brasileño'),
('NACION', 'COL', 'Colombiano'),
('NACION', 'EGI', 'Egipcio'),
('NACION', 'ESC', 'Escocés'),
('NACION', 'ESL', 'Esloveno'),
('NACION', 'ESP', 'Español'),
('NACION', 'FRA', 'Francés'),
('NACION', 'HUN', 'Húngaro'),
('NACION', 'ING', 'Inglés'),
('NACION', 'ITA', 'Italiano'),
('NACION', 'MOZ', 'Mozambiqueño'),
('NACION', 'NEE', 'Neerlandés'),
('NACION', 'NOR', 'Noruego'),
('NACION', 'POL', 'Polaco'),
('NACION', 'POR', 'Portugués'),
('NACION', 'URU', 'Uruguayo');

-- Pasar la nacionalidad de nombre completo a código
SET SQL_SAFE_UPDATES = 0;

UPDATE jugador j
JOIN codemast c ON c.Type = 'NACION' AND c.Description = j.Nacionalidad
SET j.Nacionalidad = c.Code;

UPDATE entrenador e
JOIN codemast c ON c.Type = 'NACION' AND c.Description = e.Nacionalidad
SET e.Nacionalidad = c.Code;

SET SQL_SAFE_UPDATES = 1;