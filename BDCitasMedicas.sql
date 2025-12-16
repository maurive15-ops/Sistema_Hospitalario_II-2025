
CREATE DATABASE DB_CitasMedicas1;
GO

USE DB_CitasMedicas1;
GO



CREATE TABLE paciente (
    id_paciente INT IDENTITY(1,1) PRIMARY KEY,   
    dni VARCHAR(8),                             
    nombres VARCHAR(100),                                           
    telefono VARCHAR(15),                        
    direccion VARCHAR(150),                      
    correo VARCHAR(100)                          
);
GO

INSERT INTO paciente (dni, nombres, telefono, direccion, correo)
VALUES 
('74581236', 'Carlos Ramírez', '987456321', 'Av. Los Olivos 150', 'carlos.ramirez@mail.com'),
('81234567', 'María Torres', '956123478', 'Jr. Puno 456', 'maria.torres@mail.com'),
('70321458', 'Luis Fernández', '945789632', 'Av. Colonial 789', 'luis.fernandez@mail.com'),
('79012546', 'Ana Morales', '999456123', 'Calle Lima 321', 'ana.morales@mail.com'),
('81259874', 'José Paredes', '978123456', 'Jr. Grau 102', 'jose.paredes@mail.com'),
('72648951', 'Miguel Herrera', '987321654', 'Av. Arequipa 1200', 'miguel.herrera@mail.com'),
('74851293', 'Sofía Valverde', '912456789', 'Calle San Martín 450', 'sofia.valverde@mail.com'),
('70984512', 'Rosa Quispe', '934568712', 'Jr. Trujillo 220', 'rosa.quispe@mail.com'),
('71549823', 'Pedro Salazar', '945781236', 'Av. La Marina 980', 'pedro.salazar@mail.com'),
('75412896', 'Lucía Andrade', '987654321', 'Calle Los Cedros 321', 'lucia.andrade@mail.com'),
('70234589', 'Andrés Palomino', '956874123', 'Av. Progreso 500', 'andres.palomino@mail.com'),
('74123658', 'Daniela Rivas', '985432167', 'Jr. Libertad 745', 'daniela.rivas@mail.com'),
('73458912', 'Kevin Gonzales', '912345678', 'Av. El Sol 300', 'kevin.gonzales@mail.com'),
('71895423', 'Mariela Huamán', '967813245', 'Calle Miraflores 120', 'mariela.huaman@mail.com'),
('79451236', 'Jorge Cárdenas', '954123678', 'Jr. Amazonas 780', 'jorge.cardenas@mail.com');

GO



CREATE TABLE Medicos (
    IdMedico INT PRIMARY KEY IDENTITY(1,1),      
    DNI VARCHAR(8) NOT NULL UNIQUE,              
    Nombres VARCHAR(100) NOT NULL,
    Especialidad VARCHAR(100) NOT NULL,          
    Telefono VARCHAR(15),
    Email VARCHAR(100)
);
GO

INSERT INTO Medicos (DNI, Nombres,Especialidad, Telefono, Email) VALUES
('45871236', 'Dr. Juan Pérez', 'Pediatría', '987654321', 'juan.perez@clinica.com'),
('47851263', 'Dra. Rosa Salazar', 'Ginecología', '956845123', 'rosa.salazar@clinica.com'),
('47651234', 'Dr. Pedro Castillo', 'Medicina General', '945632147', 'pedro.castillo@clinica.com'),
('49875612', 'Dra. Laura Sánchez', 'Cardiología', '954789123', 'laura.sanchez@clinica.com'),
('45698712', 'Dr. Miguel Torres', 'Dermatología', '912345678', 'miguel.torres@clinica.com'),
('76895867', 'Dra. Carmen Jara', 'Pediatria', '97968573', 'carmenJJara@gmail.com'),
('28574967', 'Dr. Alfonso Torrejon', 'Psiquiatria', '905466711', 'AlfonsoTsan@yahoo.com'),
('24758692', 'Dr. William Paredes', 'Traumotologia', '984563245', 'WilliamHu@gmail.com'),
('12345678', 'Dr. Carlos Ramirez', 'Cardiologia', '987654321', 'c.ramirez@example.com'),
('23456789', 'Dra. Maria Lopez', 'Pediatria', '912345678', 'm.lopez@example.com'),
('34567890', 'Dra. Lucia Vargas', 'Dermatologia', '923456789', 'l.vargas@example.com'),
('45678901', 'Dr. Jorge Castro', 'Neurologia', '934567890', 'j.castro@example.com'),
('56789012', 'Dr. Ricardo Santos', 'Traumatologia', '945678901', 'r.santos@example.com'),
('67890123', 'Dr. Miguel Huaman', 'Oncologia', '956789012', 'm.huaman@example.com'),
('78901234', 'Dra. Paola Rios', 'Ginecologia', '967890123', 'p.rios@example.com'),
('89012345', 'Dra. Diana Martinez', 'Oftalmologia', '978901234', 'd.martinez@example.com');

CREATE TABLE Consultorio (
    id_consultorio INT IDENTITY(1,1) PRIMARY KEY,
    num_consultorio VARCHAR(3),                  
    especialidad_asignada VARCHAR(30),           
    piso VARCHAR(3),                             
    estado VARCHAR(20)                           
);
GO

INSERT INTO Consultorio (num_consultorio, especialidad_asignada, piso, estado)
VALUES
('101', 'Pediatría', '1', 'Disponible'),
('102', 'Ginecología', '1', 'Ocupado'),
('201', 'Medicina General', '2', 'Disponible'),
('202', 'Cardiología', '2', 'Mantenimiento'),
('301', 'Dermatología', '3', 'Disponible'),
('103', 'Neurología', '1', 'Ocupado'),
('203', 'Traumatología', '2', 'Disponible'),
('204', 'Oftalmología', '2', 'Disponible'),
('302', 'Psiquiatría', '3', 'Ocupado'),
('303', 'Gastroenterología', '3', 'Disponible'),
('304', 'Reumatología', '3', 'Mantenimiento'),
('401', 'Urología', '4', 'Disponible'),
('402', 'Otorrinolaringología', '4', 'Ocupado'),
('403', 'Endocrinología', '4', 'Disponible'),
('404', 'Nefrología', '4', 'Disponible');


CREATE TABLE tb_citas (
    id INT IDENTITY(1,1) PRIMARY KEY,
    IdMedico INT NOT NULL,                      
    id_paciente INT NOT NULL,
	id_consultorio INT NOT NULL,
    fecha DATE NOT NULL,                         
    hora TIME(0) NOT NULL     	
	FOREIGN KEY (IdMedico) REFERENCES Medicos(IdMedico),
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente),
    FOREIGN KEY (id_consultorio) REFERENCES Consultorio(id_consultorio)
);
GO

INSERT INTO tb_citas (IdMedico, id_paciente, id_consultorio, fecha, hora)
VALUES
(1, 1, 1, '2025-11-15', '08:00'),   
(2, 2, 2, '2025-11-15', '09:30'),   
(3, 3, 3, '2025-11-16', '10:00'),   
(4, 4, 4, '2025-11-16', '11:15'),   
(5, 5, 5, '2025-11-17', '12:45'),   
(1, 3, 1, '2025-11-18', '08:30'),   
(3, 1, 3, '2025-11-18', '10:30'),   
(4, 2, 4, '2025-11-19', '14:00'),   
(2, 5, 2, '2025-11-20', '15:40'),   
(5, 4, 5, '2025-11-21', '16:20');   

CREATE PROCEDURE ListarPacientes
AS
BEGIN
    SELECT * FROM paciente;
END
GO

CREATE PROCEDURE InsertarPacientes
    @dni VARCHAR(8),
    @nombres VARCHAR(100),
    @telefono VARCHAR(15),
    @direccion VARCHAR(150),
    @correo VARCHAR(100)
AS
BEGIN
    INSERT INTO paciente(dni, nombres, telefono, direccion, correo)
    VALUES(@dni, @nombres, @telefono, @direccion, @correo);
END
GO


CREATE PROCEDURE actualizarPacientes
    @id_paciente INT,
    @dni VARCHAR(8),
    @nombres VARCHAR(100),
    @telefono VARCHAR(15),
    @direccion VARCHAR(150),
    @correo VARCHAR(100)
AS
BEGIN
    UPDATE paciente
    SET dni = @dni,
        nombres = @nombres,
        telefono = @telefono,
        direccion = @direccion,
        correo = @correo
    WHERE id_paciente = @id_paciente;
END
GO


CREATE PROCEDURE eliminarPacientes
    @id_paciente INT
AS
BEGIN
    DELETE FROM paciente WHERE id_paciente = @id_paciente;
END
GO




CREATE PROCEDURE SP_ListarMedicos
AS
BEGIN
    SELECT * FROM Medicos;
END
GO



CREATE PROCEDURE SP_InsertarMedico
    @DNI VARCHAR(8),
    @Nombres VARCHAR(100),
    @Especialidad VARCHAR(100),
    @Telefono VARCHAR(15),
    @Email VARCHAR(100)
AS
BEGIN
    INSERT INTO Medicos (DNI, Nombres, Especialidad, Telefono, Email)
    VALUES (@DNI, @Nombres, @Especialidad, @Telefono, @Email);
END
GO


CREATE PROCEDURE SP_ActualizarMedico
    @IdMedico INT,
    @DNI VARCHAR(8),
    @Nombres VARCHAR(100),
    @Especialidad VARCHAR(100),
    @Telefono VARCHAR(15),
    @Email VARCHAR(100)
AS
BEGIN
    UPDATE Medicos
    SET DNI = @DNI,
        Nombres = @Nombres,
        Especialidad = @Especialidad,
        Telefono = @Telefono,
        Email = @Email
    WHERE IdMedico = @IdMedico;
END
GO


CREATE PROCEDURE SP_EliminarMedico
    @IdMedico INT
AS
BEGIN
    DELETE FROM Medicos WHERE IdMedico = @IdMedico;
END
GO





CREATE PROCEDURE listar_cons
AS
BEGIN
    SELECT * FROM Consultorio;
END
GO


CREATE PROCEDURE insert_cons
    @num_consultorio VARCHAR(3),
    @especialidad_asignada VARCHAR(30),
    @piso VARCHAR(3),
    @estado VARCHAR(20)
AS
BEGIN
    INSERT INTO Consultorio(num_consultorio, especialidad_asignada, piso, estado)
    VALUES(@num_consultorio, @especialidad_asignada, @piso, @estado);
END
GO


CREATE PROCEDURE editar_cons
    @id_consultorio INT,
    @num_consultorio VARCHAR(3),
    @especialidad_asignada VARCHAR(30),
    @piso VARCHAR(3),
    @estado VARCHAR(20)
AS
BEGIN
    UPDATE Consultorio
    SET num_consultorio = @num_consultorio,
        especialidad_asignada = @especialidad_asignada,
        piso = @piso,
        estado = @estado
    WHERE id_consultorio = @id_consultorio;
END
GO


CREATE PROCEDURE eliminar_cons
    @id_consultorio INT
AS
BEGIN
    DELETE FROM Consultorio WHERE id_consultorio = @id_consultorio;
END
GO



CREATE PROCEDURE usp_Listar_Registro
AS
BEGIN
    SELECT  c.id,
            c.fecha,
            c.hora,
			c.id_paciente,
			p.dni AS dni_paciente,
            p.nombres AS paciente,
			c.IdMedico,
            m.Nombres AS Medicos,
			c.id_consultorio,
            con.num_consultorio,
            con.especialidad_asignada
    FROM tb_citas c
    INNER JOIN paciente p ON c.id_paciente = p.id_paciente
    INNER JOIN Medicos m ON c.IdMedico = m.IdMedico
    INNER JOIN Consultorio con ON c.id_consultorio = con.id_consultorio;
END
GO


CREATE PROCEDURE usp_Buscar_Registro
@id INT = NULL,
 @dni VARCHAR(8) = NULL,
 @nombre VARCHAR(100) = NULL
AS
BEGIN
    SELECT  c.id,
            c.fecha,
            c.hora,
            c.id_paciente,
            p.dni AS dni_paciente,
            p.nombres AS paciente,
            c.IdMedico,
            m.Nombres AS Medicos,
            c.id_consultorio,
            con.num_consultorio,
            con.especialidad_asignada
    FROM tb_citas c
    INNER JOIN paciente p ON c.id_paciente = p.id_paciente
    INNER JOIN Medicos m ON c.IdMedico = m.IdMedico
    INNER JOIN Consultorio con ON c.id_consultorio = con.id_consultorio
    WHERE (@id IS NULL OR c.id = @id)
      AND (@dni IS NULL OR LTRIM(RTRIM(p.dni)) LIKE '%' + LTRIM(RTRIM(@dni)) + '%')
      AND (@nombre IS NULL OR p.nombres LIKE '%' + @nombre + '%');
END
GO



CREATE PROCEDURE usp_Insertar_Registro
    @IdMedico INT,
    @id_paciente INT,
    @id_consultorio INT,
    @fecha DATE,
    @hora TIME
AS
BEGIN
    INSERT INTO tb_citas (IdMedico, id_paciente, id_consultorio, fecha, hora)
    VALUES (@IdMedico, @id_paciente, @id_consultorio, @fecha, @hora);
END
GO


CREATE PROCEDURE usp_Actualizar_Registro
    @id_citas INT,
    @fecha DATE,
    @hora TIME
AS
BEGIN
    UPDATE tb_citas
    SET fecha = @fecha,
        hora = @hora
    WHERE id = @id_citas;
END
GO



CREATE PROCEDURE usp_Eliminar_Registro
    @id_citas INT
AS
BEGIN
    DELETE FROM tb_citas WHERE id = @id_citas;
END
GO




CREATE PROCEDURE usp_Validar_Consultorio_Disponible
    @id_consultorio INT,
    @fecha DATE,
    @hora TIME
AS
BEGIN
    SELECT *
    FROM tb_citas
    WHERE id_consultorio = @id_consultorio
      AND fecha = @fecha
      AND hora = @hora;
END;
GO


CREATE PROCEDURE usp_Validar_Medico_Disponible
    @IdMedico INT,
    @fecha DATE,
    @hora TIME
AS
BEGIN
    SELECT *
    FROM tb_citas
    WHERE IdMedico = @IdMedico
      AND fecha = @fecha
      AND hora = @hora;
END;
GO

CREATE PROCEDURE usp_Validar_Paciente_Dia
    @id_paciente INT,
    @fecha DATE
AS
BEGIN
    SELECT *
    FROM tb_citas
    WHERE id_paciente = @id_paciente
      AND fecha = @fecha;
END;
GO

CREATE PROCEDURE usp_Validar_Intervalo
    @IdMedico INT,
    @fecha DATE,
    @hora TIME,
    @intervalo_minutos INT
AS
BEGIN
    SELECT *
    FROM tb_citas
    WHERE IdMedico = @IdMedico
      AND fecha = @fecha
      AND (
            ABS(
                DATEDIFF(MINUTE, hora, @hora)
            ) < @intervalo_minutos
          );
END;
GO

CREATE PROCEDURE usp_Ver_Disponibilidad
    @IdMedico INT,
    @id_consultorio INT,
    @fecha DATE
AS
BEGIN
    SELECT 
        id,
        IdMedico,
        id_paciente,
        id_consultorio,
        fecha,
        hora
    FROM tb_citas
    WHERE fecha = @fecha
      AND (IdMedico = @IdMedico OR id_consultorio = @id_consultorio)
    ORDER BY hora;
END;
GO
