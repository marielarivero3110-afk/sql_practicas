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
)

