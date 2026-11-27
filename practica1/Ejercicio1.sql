DROP TABLE IF EXISTS ParaiZooHuesped;

--1
CREATE TABLE ParaiZooHuesped (
    Animal VARCHAR(50),
    Nombre VARCHAR(50),
    Sexo TEXT CHECK (Sexo IN ('Macho', 'Hembra')),
    FechaNacimiento DATE,
    Especie TEXT CHECK (Especie IN ('Herbivoro', 'Carnivoro', 'Omnivoro')),
    Incorporacion DATE,
    PesoComida DECIMAL(5,2),
    Jaula INTEGER,
    PesoAnimal DECIMAL(5,2)
);

--2
INSERT INTO ParaiZooHuesped (Animal, Nombre, Sexo, FechaNacimiento, Especie, Incorporacion, PesoComida, Jaula, PesoAnimal)
VALUES
('Conejo', 'Parches', 'Macho', '2017-09-20', 'Herbivoro', '2017-09-20', 0.25, 'J-24', 1.50);

--3
INSERT INTO ParaiZooHuesped
(Animal, Nombre, Sexo, FechaNacimiento, Especie, Incorporacion, PesoComida, Jaula, PesoAnimal)
VALUES
('Caballo', 'Spirit', 'Macho',  '2009-08-07', 'Herbivoro', '2019-10-02', 3.00, 15, 230.00),
('Pavo',    'Perla',  'Hembra', '2018-09-21', 'Herbivoro', '2019-10-02', 0.50, 23, 42.00);

--4
INSERT INTO ParaiZooHuesped
(Animal, Nombre, Sexo, FechaNacimiento, Especie, Incorporacion, PesoComida, Jaula, PesoAnimal)
VALUES
('Tigre', 'Fresa', 'Hembra', NULL, 'Carnivoro', '2019-11-20', 4.00, 31, 42.00);

--5
INSERT INTO ParaiZooHuesped
(Animal, Nombre, Sexo, FechaNacimiento, Especie, Incorporacion, PesoComida, Jaula, PesoAnimal)
VALUES
('Cocodrilo', 'Nilo', 'Macho', NULL, 'Carnivoro', '2019-12-12', 5.00, 47, 44.00);

SELECT * FROM ParaiZooHuesped;