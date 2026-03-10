PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Cliente (
    Cedula INTEGER PRIMARY KEY,
    Nombre TEXT NOT NULL,
    Apellido TEXT NOT NULL,
    Telefono TEXT NOT NULL,
    Direccion TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Clase (
    IDclase INTEGER PRIMARY KEY,
    Nombre_clase TEXT NOT NULL,
    Dia TEXT NOT NULL,
    Horario TEXT NULL
);

CREATE TABLE IF NOT EXISTS Clase_Cliente (
    Cedula INTEGER NOT NULL,
    IDclase INTEGER NOT NULL,
    FOREIGN KEY (Cedula) REFERENCES Cliente (Cedula),
    FOREIGN KEY (IDclase) REFERENCES Clase (IDclase),

    PRIMARY KEY (Cedula, IDclase)
);

INSERT INTO Cliente (Cedula, Nombre, Apellido, Telefono, Direccion)
VALUES
('2303482949','Juan','Sanchez','839938399','San Pedro de Macoris'),
('2328913333','Jovina','Perez','839933882','San Pedro de Macoris'),
('2388823433','Pedro','Cesar','83922222','San Pedro de Macoris'),
('2338777287','Joel','Batista','83998833','San Pedro de Macoris'),
('02338772283','Pepe','Peguero','83992888','San Pedro de Macoris');

INSERT INTO Clase (IDclase, Nombre_clase, Dia, Horario)
VALUES
(1,'Yoga','Lunes','9:00 am'),
(2,'Zumba','Miercoles','10:00 am'),
(3,'Cardio','Sabado','7:00 am'),
(4,'Spinning','Martes','8:00 am'),
(5,'Aerobicos','Jueves','2:00 pm');

INSERT INTO Clase_Cliente (Cedula, IDclase)
VALUES
(02303482949,1),
(02328913333,2),
(02338777287,3),
(02338777287,5),
(02303482949,4);