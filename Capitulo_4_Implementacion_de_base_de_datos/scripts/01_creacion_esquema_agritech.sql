-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- MOTOR:    Microsoft SQL Server (T-SQL)
-- ARCHIVO:  01_creacion_esquema_agritech.sql
-- DESCRIPCIÓN: Modelo físico completo (41 tablas): PK, FK simples y compuestas
--              (multiempresa), NOT NULL, UNIQUE, CHECK, DEFAULT, columnas
--              calculadas, índices únicos filtrados y seguridad a nivel de
--              fila (RLS).
-- ORDEN DE EJECUCIÓN:
--   01_creacion_esquema_agritech.sql      (este script)
--   02_triggers_procedimientos.sql
--   03_carga_datos_agritech.sql
--   04_consultas/*.sql
-- =============================================================================

USE master;
GO

-- Si la base ya existe se elimina para recrearla desde cero.
-- ADVERTENCIA: borra todos los datos de AgriTechDB.
IF DB_ID('AgriTechDB') IS NOT NULL
BEGIN
    ALTER DATABASE AgriTechDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AgriTechDB;
END
GO

CREATE DATABASE AgriTechDB;
GO

USE AgriTechDB;
GO

-- =============================================================================
-- MÓDULO 1: SEGURIDAD, ACCESOS Y MULTIEMPRESA
-- =============================================================================

CREATE TABLE dbo.Empresa (
    id_empresa  INT IDENTITY(1,1) NOT NULL,
    ruc         CHAR(11)          NOT NULL,
    nombre      VARCHAR(150)      NOT NULL,
    direccion   VARCHAR(200)      NOT NULL,
    estado      BIT               NOT NULL CONSTRAINT DF_Empresa_Estado DEFAULT 1,
    CONSTRAINT PK_Empresa PRIMARY KEY (id_empresa),
    CONSTRAINT UQ_Empresa_Ruc UNIQUE (ruc),
    CONSTRAINT UQ_Empresa_Nombre UNIQUE (nombre),
    CONSTRAINT CK_Empresa_Ruc CHECK (LEN(ruc) = 11 AND ruc NOT LIKE '%[^0-9]%')
);
GO

CREATE TABLE dbo.Rol (
    id_rol      INT IDENTITY(1,1) NOT NULL,
    nombre_rol  VARCHAR(50)       NOT NULL,
    descripcion VARCHAR(MAX)      NULL,
    estado      BIT               NOT NULL CONSTRAINT DF_Rol_Estado DEFAULT 1,
    CONSTRAINT PK_Rol PRIMARY KEY (id_rol),
    CONSTRAINT UQ_Rol_NombreRol UNIQUE (nombre_rol)
);
GO

CREATE TABLE dbo.Trabajador (
    id_trabajador    INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    dni              CHAR(8)           NOT NULL,
    nombres          VARCHAR(100)      NOT NULL,
    apellidos        VARCHAR(100)      NOT NULL,
    telefono         VARCHAR(20)       NULL,
    direccion        VARCHAR(200)      NULL,
    fecha_nacimiento DATE              NOT NULL,
    fecha_ingreso    DATE              NOT NULL CONSTRAINT DF_Trabajador_FechaIngreso DEFAULT CAST(GETDATE() AS DATE),
    cargo            VARCHAR(100)      NOT NULL,
    estado           BIT               NOT NULL CONSTRAINT DF_Trabajador_Estado DEFAULT 1,
    CONSTRAINT PK_Trabajador PRIMARY KEY (id_trabajador),
    CONSTRAINT FK_Trabajador_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_Trabajador_Empresa_Dni UNIQUE (id_empresa, dni),
    CONSTRAINT UQ_Trabajador_Empresa_Id UNIQUE (id_empresa, id_trabajador),
    CONSTRAINT CK_Trabajador_Dni CHECK (LEN(dni) = 8 AND dni NOT LIKE '%[^0-9]%'),
    CONSTRAINT CK_Trabajador_Fechas CHECK (fecha_ingreso >= fecha_nacimiento)
);
GO

CREATE TABLE dbo.Usuario (
    id_usuario      INT IDENTITY(1,1) NOT NULL,
    id_empresa      INT               NOT NULL,
    id_trabajador   INT               NULL,
    email           VARCHAR(150)      NOT NULL,
    contrasena_hash VARCHAR(255)      NOT NULL,
    nombre_usuario  VARCHAR(100)      NOT NULL,
    fecha_creacion  DATETIME2(0)      NOT NULL CONSTRAINT DF_Usuario_FechaCreacion DEFAULT SYSDATETIME(),
    ultimo_acceso   DATETIME2(0)      NULL,
    estado          BIT               NOT NULL CONSTRAINT DF_Usuario_Estado DEFAULT 1,
    CONSTRAINT PK_Usuario PRIMARY KEY (id_usuario),
    CONSTRAINT FK_Usuario_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    -- FK compuesta: el trabajador debe pertenecer a la misma empresa que el usuario
    CONSTRAINT FK_Usuario_Trabajador FOREIGN KEY (id_empresa, id_trabajador) REFERENCES dbo.Trabajador(id_empresa, id_trabajador),
    CONSTRAINT UQ_Usuario_Email UNIQUE (email),
    CONSTRAINT UQ_Usuario_Empresa_NombreUsuario UNIQUE (id_empresa, nombre_usuario),
    CONSTRAINT UQ_Usuario_Empresa_Id UNIQUE (id_empresa, id_usuario),
    CONSTRAINT CK_Usuario_Email CHECK (email LIKE '%_@__%.__%')
);
GO

-- Un trabajador tiene como máximo un usuario (relación 1 a 0..1)
CREATE UNIQUE INDEX UX_Usuario_Trabajador
    ON dbo.Usuario (id_trabajador)
    WHERE id_trabajador IS NOT NULL;
GO

CREATE TABLE dbo.Usuario_Rol (
    id_usuario       INT          NOT NULL,
    id_rol           INT          NOT NULL,
    fecha_asignacion DATETIME2(0) NOT NULL CONSTRAINT DF_UsuarioRol_Fecha DEFAULT SYSDATETIME(),
    estado           BIT          NOT NULL CONSTRAINT DF_UsuarioRol_Estado DEFAULT 1,
    CONSTRAINT PK_Usuario_Rol PRIMARY KEY (id_usuario, id_rol),
    CONSTRAINT FK_UsuarioRol_Usuario FOREIGN KEY (id_usuario) REFERENCES dbo.Usuario(id_usuario),
    CONSTRAINT FK_UsuarioRol_Rol FOREIGN KEY (id_rol) REFERENCES dbo.Rol(id_rol)
);
GO

-- =============================================================================
-- MÓDULO 2: GESTIÓN LABORAL Y PLANIFICACIÓN
-- =============================================================================

CREATE TABLE dbo.Tipo_Labor (
    id_tipo_labor INT IDENTITY(1,1) NOT NULL,
    id_empresa    INT               NOT NULL,
    nombre_labor  VARCHAR(100)      NOT NULL,
    descripcion   VARCHAR(MAX)      NULL,
    estado        BIT               NOT NULL CONSTRAINT DF_TipoLabor_Estado DEFAULT 1,
    CONSTRAINT PK_Tipo_Labor PRIMARY KEY (id_tipo_labor),
    CONSTRAINT FK_TipoLabor_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_TipoLabor_Empresa_Nombre UNIQUE (id_empresa, nombre_labor),
    CONSTRAINT UQ_TipoLabor_Empresa_Id UNIQUE (id_empresa, id_tipo_labor)
);
GO

CREATE TABLE dbo.Registro_Labor (
    id_registro_labor INT IDENTITY(1,1) NOT NULL,
    id_trabajador     INT               NOT NULL,
    id_tipo_labor     INT               NOT NULL,
    fecha_labor       DATE              NOT NULL CONSTRAINT DF_RegistroLabor_Fecha DEFAULT CAST(GETDATE() AS DATE),
    horas_invertidas  DECIMAL(5,2)      NOT NULL,
    observaciones     VARCHAR(MAX)      NULL,
    fecha_registro    DATETIME2(0)      NOT NULL CONSTRAINT DF_RegistroLabor_FechaReg DEFAULT SYSDATETIME(),
    estado            BIT               NOT NULL CONSTRAINT DF_RegistroLabor_Estado DEFAULT 1,
    CONSTRAINT PK_Registro_Labor PRIMARY KEY (id_registro_labor),
    CONSTRAINT FK_RegistroLabor_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT FK_RegistroLabor_TipoLabor FOREIGN KEY (id_tipo_labor) REFERENCES dbo.Tipo_Labor(id_tipo_labor),
    CONSTRAINT CK_RegistroLabor_Horas CHECK (horas_invertidas > 0 AND horas_invertidas <= 24)
);
GO

CREATE TABLE dbo.Planificacion_Actividad (
    id_planificacion INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    id_tipo_labor    INT               NOT NULL,
    id_trabajador    INT               NOT NULL,
    fecha_programada DATE              NOT NULL,
    hora_programada  TIME(0)           NOT NULL,
    estado_ejecucion VARCHAR(50)       NOT NULL CONSTRAINT DF_Planificacion_Estado DEFAULT 'Pendiente',
    observaciones    VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Planificacion_Actividad PRIMARY KEY (id_planificacion),
    CONSTRAINT FK_Planificacion_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    -- FK compuestas: tipo de labor y trabajador deben ser de la misma empresa
    CONSTRAINT FK_Planificacion_TipoLabor FOREIGN KEY (id_empresa, id_tipo_labor) REFERENCES dbo.Tipo_Labor(id_empresa, id_tipo_labor),
    CONSTRAINT FK_Planificacion_Trabajador FOREIGN KEY (id_empresa, id_trabajador) REFERENCES dbo.Trabajador(id_empresa, id_trabajador),
    CONSTRAINT UQ_Planificacion_Trabajador_Horario UNIQUE (id_empresa, id_trabajador, fecha_programada, hora_programada),
    CONSTRAINT CK_Planificacion_Estado CHECK (estado_ejecucion IN ('Pendiente', 'En Progreso', 'Completada', 'Vencida'))
);
GO

-- =============================================================================
-- MÓDULO 3: GESTIÓN AGRÍCOLA
-- =============================================================================

CREATE TABLE dbo.Parcela (
    id_parcela       INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    nombre_parcela   VARCHAR(100)      NOT NULL,
    tamano_hectareas DECIMAL(10,2)     NOT NULL,
    ubicacion        VARCHAR(200)      NULL,
    tipo_suelo       VARCHAR(100)      NULL,
    estado           VARCHAR(20)       NOT NULL CONSTRAINT DF_Parcela_Estado DEFAULT 'Disponible',
    observaciones    VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Parcela PRIMARY KEY (id_parcela),
    CONSTRAINT FK_Parcela_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_Parcela_Empresa_Nombre UNIQUE (id_empresa, nombre_parcela),
    CONSTRAINT UQ_Parcela_Empresa_Id UNIQUE (id_empresa, id_parcela),
    CONSTRAINT CK_Parcela_Tamano CHECK (tamano_hectareas > 0),
    CONSTRAINT CK_Parcela_Estado CHECK (estado IN ('Disponible', 'En uso', 'Inactiva'))
);
GO

CREATE TABLE dbo.Especie_Cultivo (
    id_especie_cultivo  INT IDENTITY(1,1) NOT NULL,
    nombre_cultivo      VARCHAR(100)      NOT NULL,
    descripcion         VARCHAR(MAX)      NULL,
    tipo_cultivo        VARCHAR(50)       NOT NULL,
    ciclo_dias_promedio INT               NOT NULL,
    estado              BIT               NOT NULL CONSTRAINT DF_EspecieCultivo_Estado DEFAULT 1,
    CONSTRAINT PK_Especie_Cultivo PRIMARY KEY (id_especie_cultivo),
    CONSTRAINT UQ_EspecieCultivo_Nombre UNIQUE (nombre_cultivo),
    CONSTRAINT CK_EspecieCultivo_Dias CHECK (ciclo_dias_promedio > 0)
);
GO

CREATE TABLE dbo.Ciclo_Siembra (
    id_ciclo_siembra   INT IDENTITY(1,1) NOT NULL,
    id_parcela         INT               NOT NULL,
    id_especie_cultivo INT               NOT NULL,
    fecha_inicio       DATE              NOT NULL,
    fecha_fin_esperada DATE              NOT NULL,
    fecha_fin_real     DATE              NULL,
    area_sembrada      DECIMAL(10,2)     NOT NULL,
    estado             VARCHAR(20)       NOT NULL CONSTRAINT DF_CicloSiembra_Estado DEFAULT 'En curso',
    observaciones      VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Ciclo_Siembra PRIMARY KEY (id_ciclo_siembra),
    CONSTRAINT FK_CicloSiembra_Parcela FOREIGN KEY (id_parcela) REFERENCES dbo.Parcela(id_parcela),
    CONSTRAINT FK_CicloSiembra_Cultivo FOREIGN KEY (id_especie_cultivo) REFERENCES dbo.Especie_Cultivo(id_especie_cultivo),
    CONSTRAINT UQ_CicloSiembra_Parcela_Cultivo_Inicio UNIQUE (id_parcela, id_especie_cultivo, fecha_inicio),
    CONSTRAINT CK_CicloSiembra_Area CHECK (area_sembrada > 0),
    CONSTRAINT CK_CicloSiembra_FechaEsp CHECK (fecha_fin_esperada >= fecha_inicio),
    CONSTRAINT CK_CicloSiembra_FechaReal CHECK (fecha_fin_real IS NULL OR fecha_fin_real >= fecha_inicio),
    CONSTRAINT CK_CicloSiembra_Estado CHECK (estado IN ('En curso', 'Finalizado', 'Cancelado', 'Siniestrado')),
    -- Un ciclo en curso no tiene fecha de fin real; uno cerrado sí
    CONSTRAINT CK_CicloSiembra_EstadoFecha CHECK (
        (estado = 'En curso' AND fecha_fin_real IS NULL) OR
        (estado <> 'En curso' AND fecha_fin_real IS NOT NULL)
    )
);
GO

CREATE TABLE dbo.Cosecha (
    id_cosecha        INT IDENTITY(1,1) NOT NULL,
    id_ciclo_siembra  INT               NOT NULL,
    fecha_cosecha     DATE              NOT NULL CONSTRAINT DF_Cosecha_Fecha DEFAULT CAST(GETDATE() AS DATE),
    cantidad_obtenida DECIMAL(12,2)     NOT NULL,
    unidad_medida     VARCHAR(20)       NOT NULL CONSTRAINT DF_Cosecha_Unidad DEFAULT 'kg',
    calidad           VARCHAR(50)       NOT NULL CONSTRAINT DF_Cosecha_Calidad DEFAULT 'Primera',
    observaciones     VARCHAR(MAX)      NULL,
    fecha_registro    DATETIME2(0)      NOT NULL CONSTRAINT DF_Cosecha_FechaReg DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Cosecha PRIMARY KEY (id_cosecha),
    CONSTRAINT FK_Cosecha_CicloSiembra FOREIGN KEY (id_ciclo_siembra) REFERENCES dbo.Ciclo_Siembra(id_ciclo_siembra),
    CONSTRAINT CK_Cosecha_Cantidad CHECK (cantidad_obtenida > 0),
    CONSTRAINT CK_Cosecha_Unidad CHECK (unidad_medida IN ('kg', 't', 'saco')),
    CONSTRAINT CK_Cosecha_Calidad CHECK (calidad IN ('Primera', 'Segunda', 'Tercera', 'Descarte'))
);
GO

-- =============================================================================
-- MÓDULO 4: GESTIÓN GANADERA, GENEALOGÍA Y REPRODUCCIÓN
-- =============================================================================

CREATE TABLE dbo.Especie_Animal (
    id_especie_animal INT IDENTITY(1,1) NOT NULL,
    nombre_especie    VARCHAR(100)      NOT NULL,
    descripcion       VARCHAR(MAX)      NULL,
    dias_gestacion    INT               NOT NULL,
    estado            BIT               NOT NULL CONSTRAINT DF_EspecieAnimal_Estado DEFAULT 1,
    CONSTRAINT PK_Especie_Animal PRIMARY KEY (id_especie_animal),
    CONSTRAINT UQ_EspecieAnimal_Nombre UNIQUE (nombre_especie),
    CONSTRAINT CK_EspecieAnimal_Gestacion CHECK (dias_gestacion > 0)
);
GO

CREATE TABLE dbo.Raza (
    id_raza           INT IDENTITY(1,1) NOT NULL,
    id_especie_animal INT               NOT NULL,
    nombre_raza       VARCHAR(100)      NOT NULL,
    descripcion       VARCHAR(MAX)      NULL,
    estado            BIT               NOT NULL CONSTRAINT DF_Raza_Estado DEFAULT 1,
    CONSTRAINT PK_Raza PRIMARY KEY (id_raza),
    CONSTRAINT FK_Raza_EspecieAnimal FOREIGN KEY (id_especie_animal) REFERENCES dbo.Especie_Animal(id_especie_animal),
    CONSTRAINT UQ_Raza_Especie_Nombre UNIQUE (id_especie_animal, nombre_raza)
);
GO

CREATE TABLE dbo.Corral (
    id_corral        INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    nombre_corral    VARCHAR(100)      NOT NULL,
    tipo_corral      VARCHAR(20)       NOT NULL,
    capacidad_maxima INT               NOT NULL,
    ubicacion        VARCHAR(200)      NULL,
    estado           VARCHAR(50)       NOT NULL CONSTRAINT DF_Corral_Estado DEFAULT 'En uso',
    CONSTRAINT PK_Corral PRIMARY KEY (id_corral),
    CONSTRAINT FK_Corral_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_Corral_Empresa_Nombre UNIQUE (id_empresa, nombre_corral),
    CONSTRAINT UQ_Corral_Empresa_Id UNIQUE (id_empresa, id_corral),
    CONSTRAINT CK_Corral_Tipo CHECK (tipo_corral IN ('Establo', 'Poza', 'Galpón', 'Jaula')),
    CONSTRAINT CK_Corral_Capacidad CHECK (capacidad_maxima > 0),
    CONSTRAINT CK_Corral_Estado CHECK (estado IN ('En uso', 'Mantenimiento', 'Inactivo'))
);
GO

-- Lote: grupo de animales menores (cuyes) manejado como unidad en una poza.
-- cantidad_actual es una desnormalización controlada: solo la modifica el
-- trigger de Movimiento_Lote.
CREATE TABLE dbo.Lote_Animal (
    id_lote_animal   INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    id_raza          INT               NOT NULL,
    id_corral        INT               NOT NULL,
    codigo_lote      VARCHAR(100)      NOT NULL,
    sexo             VARCHAR(10)       NOT NULL,
    etapa            VARCHAR(20)       NOT NULL,
    fecha_creacion   DATE              NOT NULL CONSTRAINT DF_LoteAnimal_Fecha DEFAULT CAST(GETDATE() AS DATE),
    fecha_cierre     DATE              NULL,
    cantidad_inicial INT               NOT NULL,
    cantidad_actual  INT               NOT NULL,
    proposito        VARCHAR(50)       NOT NULL,
    estado           VARCHAR(10)       NOT NULL CONSTRAINT DF_LoteAnimal_Estado DEFAULT 'Activo',
    CONSTRAINT PK_Lote_Animal PRIMARY KEY (id_lote_animal),
    CONSTRAINT FK_LoteAnimal_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT FK_LoteAnimal_Raza FOREIGN KEY (id_raza) REFERENCES dbo.Raza(id_raza),
    -- FK compuesta: el corral debe ser de la misma empresa que el lote
    CONSTRAINT FK_LoteAnimal_Corral FOREIGN KEY (id_empresa, id_corral) REFERENCES dbo.Corral(id_empresa, id_corral),
    CONSTRAINT UQ_LoteAnimal_Empresa_Codigo UNIQUE (id_empresa, codigo_lote),
    CONSTRAINT UQ_LoteAnimal_Empresa_Id UNIQUE (id_empresa, id_lote_animal),
    CONSTRAINT CK_LoteAnimal_Sexo CHECK (sexo IN ('Macho', 'Hembra', 'Mixto')),
    CONSTRAINT CK_LoteAnimal_Etapa CHECK (etapa IN ('Recría', 'Engorde', 'Reposición')),
    CONSTRAINT CK_LoteAnimal_Proposito CHECK (proposito IN ('Carne', 'Pie de cría', 'Engorde')),
    CONSTRAINT CK_LoteAnimal_CantInicial CHECK (cantidad_inicial > 0),
    CONSTRAINT CK_LoteAnimal_CantActual CHECK (cantidad_actual >= 0 AND cantidad_actual <= cantidad_inicial),
    CONSTRAINT CK_LoteAnimal_Estado CHECK (estado IN ('Activo', 'Cerrado')),
    CONSTRAINT CK_LoteAnimal_Cierre CHECK (
        (estado = 'Activo' AND fecha_cierre IS NULL) OR
        (estado = 'Cerrado' AND fecha_cierre IS NOT NULL AND fecha_cierre >= fecha_creacion)
    )
);
GO

CREATE TABLE dbo.Animal (
    id_animal        INT IDENTITY(1,1) NOT NULL,
    id_empresa       INT               NOT NULL,
    id_raza          INT               NOT NULL,
    id_corral        INT               NOT NULL,
    id_padre         INT               NULL,
    id_madre         INT               NULL,
    id_lote_origen   INT               NULL,
    codigo_arete     VARCHAR(50)       NOT NULL,
    sexo             CHAR(1)           NOT NULL,
    fecha_nacimiento DATE              NOT NULL,
    proposito        VARCHAR(50)       NOT NULL,
    estado_vital     VARCHAR(50)       NOT NULL CONSTRAINT DF_Animal_EstadoVital DEFAULT 'Vivo',
    fecha_baja       DATE              NULL,
    causa_baja       VARCHAR(200)      NULL,
    CONSTRAINT PK_Animal PRIMARY KEY (id_animal),
    CONSTRAINT FK_Animal_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT FK_Animal_Raza FOREIGN KEY (id_raza) REFERENCES dbo.Raza(id_raza),
    -- FK compuestas: corral y lote de origen deben ser de la misma empresa
    CONSTRAINT FK_Animal_Corral FOREIGN KEY (id_empresa, id_corral) REFERENCES dbo.Corral(id_empresa, id_corral),
    CONSTRAINT FK_Animal_LoteOrigen FOREIGN KEY (id_empresa, id_lote_origen) REFERENCES dbo.Lote_Animal(id_empresa, id_lote_animal),
    CONSTRAINT UQ_Animal_Empresa_CodigoArete UNIQUE (id_empresa, codigo_arete),
    CONSTRAINT UQ_Animal_Empresa_Id UNIQUE (id_empresa, id_animal),
    CONSTRAINT CK_Animal_Sexo CHECK (sexo IN ('M', 'F')),
    CONSTRAINT CK_Animal_Proposito CHECK (proposito IN ('Carne', 'Leche', 'Pie de cría', 'Doble propósito')),
    CONSTRAINT CK_Animal_EstadoVital CHECK (estado_vital IN ('Vivo', 'Muerto', 'Vendido', 'Descartado')),
    -- Un animal vivo no tiene baja; uno muerto, vendido o descartado sí
    CONSTRAINT CK_Animal_Baja CHECK (
        (estado_vital = 'Vivo' AND fecha_baja IS NULL AND causa_baja IS NULL) OR
        (estado_vital <> 'Vivo' AND fecha_baja IS NOT NULL)
    ),
    CONSTRAINT CK_Animal_FechaBaja CHECK (fecha_baja IS NULL OR fecha_baja >= fecha_nacimiento),
    CONSTRAINT CK_Animal_NoAutoPadre CHECK (id_padre IS NULL OR id_padre <> id_animal),
    CONSTRAINT CK_Animal_NoAutoMadre CHECK (id_madre IS NULL OR id_madre <> id_animal),
    CONSTRAINT CK_Animal_PadresDistintos CHECK (id_padre IS NULL OR id_madre IS NULL OR id_padre <> id_madre)
);
GO

-- FK recursivas compuestas: padre y madre deben ser de la misma empresa
ALTER TABLE dbo.Animal ADD
    CONSTRAINT FK_Animal_Padre FOREIGN KEY (id_empresa, id_padre) REFERENCES dbo.Animal(id_empresa, id_animal),
    CONSTRAINT FK_Animal_Madre FOREIGN KEY (id_empresa, id_madre) REFERENCES dbo.Animal(id_empresa, id_animal);
GO

-- Pesaje individual o por lote. En un lote, peso_registrado es el PESO PROMEDIO
-- por animal de la muestra pesada (cantidad_pesada).
CREATE TABLE dbo.Control_Peso (
    id_control_peso INT IDENTITY(1,1) NOT NULL,
    id_animal       INT               NULL,
    id_lote_animal  INT               NULL,
    fecha_pesaje    DATE              NOT NULL CONSTRAINT DF_ControlPeso_Fecha DEFAULT CAST(GETDATE() AS DATE),
    peso_registrado DECIMAL(10,2)     NOT NULL,
    unidad_medida   VARCHAR(20)       NOT NULL CONSTRAINT DF_ControlPeso_Unidad DEFAULT 'kg',
    cantidad_pesada INT               NULL,
    observaciones   VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Control_Peso PRIMARY KEY (id_control_peso),
    CONSTRAINT FK_ControlPeso_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_ControlPeso_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT CK_ControlPeso_Peso CHECK (peso_registrado > 0),
    CONSTRAINT CK_ControlPeso_Unidad CHECK (unidad_medida IN ('kg', 'g')),
    CONSTRAINT CK_ControlPeso_Xor CHECK (
        (id_animal IS NOT NULL AND id_lote_animal IS NULL) OR
        (id_animal IS NULL AND id_lote_animal IS NOT NULL)
    ),
    -- La muestra solo aplica (y es obligatoria) en pesajes de lote
    CONSTRAINT CK_ControlPeso_Muestra CHECK (
        (id_lote_animal IS NULL AND cantidad_pesada IS NULL) OR
        (id_lote_animal IS NOT NULL AND cantidad_pesada > 0)
    )
);
GO

-- Índices únicos filtrados para evitar doble pesaje en el mismo día
CREATE UNIQUE INDEX UX_ControlPeso_Animal_Fecha
    ON dbo.Control_Peso (id_animal, fecha_pesaje)
    WHERE id_animal IS NOT NULL;
GO

CREATE UNIQUE INDEX UX_ControlPeso_Lote_Fecha
    ON dbo.Control_Peso (id_lote_animal, fecha_pesaje)
    WHERE id_lote_animal IS NOT NULL;
GO

-- fecha_parto_esperada la calcula el trigger trg_Empadre_Procesar a partir
-- de Especie_Animal.dias_gestacion.
CREATE TABLE dbo.Empadre (
    id_empadre           INT IDENTITY(1,1) NOT NULL,
    id_padre             INT               NOT NULL,
    id_madre             INT               NOT NULL,
    id_trabajador        INT               NOT NULL,
    fecha_empadre        DATE              NOT NULL,
    tipo_empadre         VARCHAR(50)       NOT NULL CONSTRAINT DF_Empadre_Tipo DEFAULT 'Monta natural',
    fecha_parto_esperada DATE              NULL,
    estado_gestacion     VARCHAR(50)       NOT NULL CONSTRAINT DF_Empadre_Estado DEFAULT 'Pendiente',
    CONSTRAINT PK_Empadre PRIMARY KEY (id_empadre),
    CONSTRAINT FK_Empadre_Padre FOREIGN KEY (id_padre) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_Empadre_Madre FOREIGN KEY (id_madre) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_Empadre_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT UQ_Empadre_Padre_Madre_Fecha UNIQUE (id_padre, id_madre, fecha_empadre),
    CONSTRAINT CK_Empadre_PadresDistintos CHECK (id_padre <> id_madre),
    CONSTRAINT CK_Empadre_Tipo CHECK (tipo_empadre IN ('Monta natural', 'Inseminación artificial', 'Transferencia embrionaria')),
    CONSTRAINT CK_Empadre_FechaParto CHECK (fecha_parto_esperada IS NULL OR fecha_parto_esperada > fecha_empadre),
    CONSTRAINT CK_Empadre_Estado CHECK (estado_gestacion IN ('Confirmada', 'Fallida', 'Pendiente'))
);
GO

-- id_lote_destino: lote de destete al que pasaron las crías (varios partos
-- pueden alimentar un mismo lote).
CREATE TABLE dbo.Parto (
    id_parto          INT IDENTITY(1,1) NOT NULL,
    id_empadre        INT               NOT NULL,
    id_lote_destino   INT               NULL,
    fecha_parto_real  DATE              NOT NULL,
    crias_vivas       INT               NOT NULL CONSTRAINT DF_Parto_Vivas DEFAULT 0,
    crias_muertas     INT               NOT NULL CONSTRAINT DF_Parto_Muertas DEFAULT 0,
    peso_camada_total DECIMAL(10,2)     NOT NULL,
    complicaciones    VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Parto PRIMARY KEY (id_parto),
    CONSTRAINT FK_Parto_Empadre FOREIGN KEY (id_empadre) REFERENCES dbo.Empadre(id_empadre),
    CONSTRAINT FK_Parto_LoteDestino FOREIGN KEY (id_lote_destino) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT UQ_Parto_Empadre UNIQUE (id_empadre),
    CONSTRAINT CK_Parto_Vivas CHECK (crias_vivas >= 0),
    CONSTRAINT CK_Parto_Muertas CHECK (crias_muertas >= 0),
    CONSTRAINT CK_Parto_TotalCrias CHECK (crias_vivas + crias_muertas > 0),
    CONSTRAINT CK_Parto_Peso CHECK (peso_camada_total >= 0)
);
GO

-- =============================================================================
-- MÓDULO 5: SANIDAD Y ALIMENTACIÓN
-- =============================================================================

CREATE TABLE dbo.Enfermedad (
    id_enfermedad     INT IDENTITY(1,1) NOT NULL,
    id_especie_animal INT               NOT NULL,
    nombre_enfermedad VARCHAR(100)      NOT NULL,
    descripcion       VARCHAR(MAX)      NULL,
    tipo_enfermedad   VARCHAR(50)       NOT NULL,
    sintomas          VARCHAR(MAX)      NULL,
    gravedad          VARCHAR(20)       NOT NULL,
    estado            BIT               NOT NULL CONSTRAINT DF_Enfermedad_Estado DEFAULT 1,
    CONSTRAINT PK_Enfermedad PRIMARY KEY (id_enfermedad),
    CONSTRAINT FK_Enfermedad_Especie FOREIGN KEY (id_especie_animal) REFERENCES dbo.Especie_Animal(id_especie_animal),
    CONSTRAINT UQ_Enfermedad_Especie_Nombre UNIQUE (id_especie_animal, nombre_enfermedad),
    CONSTRAINT CK_Enfermedad_Tipo CHECK (tipo_enfermedad IN ('Viral', 'Bacteriana', 'Parasitaria', 'Metabólica', 'Fúngica')),
    CONSTRAINT CK_Enfermedad_Gravedad CHECK (gravedad IN ('Leve', 'Moderada', 'Grave'))
);
GO

-- Diagnóstico individual o de brote en un lote (cantidad_afectada).
CREATE TABLE dbo.Diagnostico (
    id_diagnostico    INT IDENTITY(1,1) NOT NULL,
    id_animal         INT               NULL,
    id_lote_animal    INT               NULL,
    id_enfermedad     INT               NOT NULL,
    id_trabajador     INT               NOT NULL,
    fecha_diagnostico DATETIME2(0)      NOT NULL CONSTRAINT DF_Diagnostico_Fecha DEFAULT SYSDATETIME(),
    resultado         VARCHAR(20)       NOT NULL,
    cantidad_afectada INT               NULL,
    observaciones     VARCHAR(MAX)      NULL,
    estado            BIT               NOT NULL CONSTRAINT DF_Diagnostico_Estado DEFAULT 1,
    CONSTRAINT PK_Diagnostico PRIMARY KEY (id_diagnostico),
    CONSTRAINT FK_Diagnostico_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_Diagnostico_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_Diagnostico_Enfermedad FOREIGN KEY (id_enfermedad) REFERENCES dbo.Enfermedad(id_enfermedad),
    CONSTRAINT FK_Diagnostico_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT CK_Diagnostico_Resultado CHECK (resultado IN ('Positivo', 'Negativo', 'Sospechoso')),
    CONSTRAINT CK_Diagnostico_Xor CHECK (
        (id_animal IS NOT NULL AND id_lote_animal IS NULL) OR
        (id_animal IS NULL AND id_lote_animal IS NOT NULL)
    ),
    CONSTRAINT CK_Diagnostico_Afectados CHECK (
        (id_lote_animal IS NULL AND cantidad_afectada IS NULL) OR
        (id_lote_animal IS NOT NULL AND cantidad_afectada > 0)
    )
);
GO

-- El medicamento y la dosis se registran en Aplicacion_Insumo (salida de almacén).
CREATE TABLE dbo.Tratamiento_Sanitario (
    id_tratamiento   INT IDENTITY(1,1) NOT NULL,
    id_diagnostico   INT               NULL,
    id_animal        INT               NULL,
    id_lote_animal   INT               NULL,
    id_enfermedad    INT               NULL,
    id_trabajador    INT               NOT NULL,
    tipo_tratamiento VARCHAR(50)       NOT NULL,
    cantidad_tratada INT               NULL,
    descripcion      VARCHAR(MAX)      NULL,
    fecha_aplicacion DATETIME2(0)      NOT NULL CONSTRAINT DF_Tratamiento_Fecha DEFAULT SYSDATETIME(),
    observaciones    VARCHAR(MAX)      NULL,
    estado           BIT               NOT NULL CONSTRAINT DF_Tratamiento_Estado DEFAULT 1,
    CONSTRAINT PK_Tratamiento_Sanitario PRIMARY KEY (id_tratamiento),
    CONSTRAINT FK_Tratamiento_Diagnostico FOREIGN KEY (id_diagnostico) REFERENCES dbo.Diagnostico(id_diagnostico),
    CONSTRAINT FK_Tratamiento_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_Tratamiento_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_Tratamiento_Enfermedad FOREIGN KEY (id_enfermedad) REFERENCES dbo.Enfermedad(id_enfermedad),
    CONSTRAINT FK_Tratamiento_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT CK_Tratamiento_Tipo CHECK (tipo_tratamiento IN ('Curativo', 'Preventivo', 'Vacunación', 'Desparasitación', 'Vitaminización')),
    -- Un tratamiento curativo siempre indica la enfermedad tratada
    CONSTRAINT CK_Tratamiento_Curativo CHECK (tipo_tratamiento <> 'Curativo' OR id_enfermedad IS NOT NULL),
    CONSTRAINT CK_Tratamiento_Xor CHECK (
        (id_animal IS NOT NULL AND id_lote_animal IS NULL) OR
        (id_animal IS NULL AND id_lote_animal IS NOT NULL)
    ),
    CONSTRAINT CK_Tratamiento_Cantidad CHECK (
        (id_lote_animal IS NULL AND cantidad_tratada IS NULL) OR
        (id_lote_animal IS NOT NULL AND cantidad_tratada > 0)
    )
);
GO

CREATE TABLE dbo.Racion_Dieta (
    id_racion                   INT IDENTITY(1,1) NOT NULL,
    id_especie_animal           INT               NOT NULL,
    nombre_racion               VARCHAR(100)      NOT NULL,
    descripcion                 VARCHAR(MAX)      NULL,
    etapa_destino               VARCHAR(50)       NOT NULL,
    cantidad_diaria_recomendada DECIMAL(10,2)     NOT NULL,
    unidad_medida               VARCHAR(20)       NOT NULL CONSTRAINT DF_RacionDieta_Unidad DEFAULT 'kg',
    estado                      BIT               NOT NULL CONSTRAINT DF_RacionDieta_Estado DEFAULT 1,
    CONSTRAINT PK_Racion_Dieta PRIMARY KEY (id_racion),
    CONSTRAINT FK_RacionDieta_Especie FOREIGN KEY (id_especie_animal) REFERENCES dbo.Especie_Animal(id_especie_animal),
    CONSTRAINT UQ_RacionDieta_Especie_Nombre UNIQUE (id_especie_animal, nombre_racion),
    CONSTRAINT CK_RacionDieta_Cantidad CHECK (cantidad_diaria_recomendada > 0),
    CONSTRAINT CK_RacionDieta_Unidad CHECK (unidad_medida IN ('kg', 'g'))
);
GO

-- id_kardex (opcional): salida de almacén de la que proviene el alimento.
-- Su FK se crea al final del módulo 6, porque Kardex_Inventario se crea después.
CREATE TABLE dbo.Consumo_Alimentacion (
    id_consumo        INT IDENTITY(1,1) NOT NULL,
    id_racion         INT               NOT NULL,
    id_animal         INT               NULL,
    id_lote_animal    INT               NULL,
    id_corral         INT               NULL,
    id_kardex         INT               NULL,
    fecha_consumo     DATE              NOT NULL CONSTRAINT DF_Consumo_Fecha DEFAULT CAST(GETDATE() AS DATE),
    cantidad_asignada DECIMAL(10,2)     NOT NULL,
    unidad_medida     VARCHAR(20)       NOT NULL CONSTRAINT DF_Consumo_Unidad DEFAULT 'kg',
    observaciones     VARCHAR(MAX)      NULL,
    fecha_registro    DATETIME2(0)      NOT NULL CONSTRAINT DF_Consumo_FechaReg DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Consumo_Alimentacion PRIMARY KEY (id_consumo),
    CONSTRAINT FK_Consumo_Racion FOREIGN KEY (id_racion) REFERENCES dbo.Racion_Dieta(id_racion),
    CONSTRAINT FK_Consumo_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_Consumo_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_Consumo_Corral FOREIGN KEY (id_corral) REFERENCES dbo.Corral(id_corral),
    CONSTRAINT CK_Consumo_Cantidad CHECK (cantidad_asignada > 0),
    CONSTRAINT CK_Consumo_Unidad CHECK (unidad_medida IN ('kg', 'g')),
    CONSTRAINT CK_Consumo_XorTriple CHECK (
        (CASE WHEN id_animal IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_lote_animal IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_corral IS NOT NULL THEN 1 ELSE 0 END) = 1
    )
);
GO

-- =============================================================================
-- MÓDULO 6: INVENTARIO E INSUMOS
-- =============================================================================

CREATE TABLE dbo.Categoria_Insumo (
    id_categoria_insumo INT IDENTITY(1,1) NOT NULL,
    nombre_categoria    VARCHAR(100)      NOT NULL,
    descripcion         VARCHAR(MAX)      NULL,
    estado              BIT               NOT NULL CONSTRAINT DF_CategoriaInsumo_Estado DEFAULT 1,
    CONSTRAINT PK_Categoria_Insumo PRIMARY KEY (id_categoria_insumo),
    CONSTRAINT UQ_CategoriaInsumo_Nombre UNIQUE (nombre_categoria)
);
GO

CREATE TABLE dbo.Insumo (
    id_insumo           INT IDENTITY(1,1) NOT NULL,
    id_empresa          INT               NOT NULL,
    id_categoria_insumo INT               NOT NULL,
    nombre_insumo       VARCHAR(150)      NOT NULL,
    unidad_medida       VARCHAR(50)       NOT NULL,
    stock_minimo        DECIMAL(10,2)     NOT NULL CONSTRAINT DF_Insumo_StockMin DEFAULT 0,
    estado              BIT               NOT NULL CONSTRAINT DF_Insumo_Estado DEFAULT 1,
    CONSTRAINT PK_Insumo PRIMARY KEY (id_insumo),
    CONSTRAINT FK_Insumo_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT FK_Insumo_Categoria FOREIGN KEY (id_categoria_insumo) REFERENCES dbo.Categoria_Insumo(id_categoria_insumo),
    CONSTRAINT UQ_Insumo_Empresa_Nombre UNIQUE (id_empresa, nombre_insumo),
    CONSTRAINT CK_Insumo_StockMin CHECK (stock_minimo >= 0)
);
GO

CREATE TABLE dbo.Kardex_Inventario (
    id_kardex        INT IDENTITY(1,1) NOT NULL,
    id_insumo        INT               NOT NULL,
    id_trabajador    INT               NOT NULL,
    tipo_movimiento  VARCHAR(20)       NOT NULL,
    cantidad         DECIMAL(10,2)     NOT NULL,
    fecha_movimiento DATETIME2(0)      NOT NULL CONSTRAINT DF_Kardex_Fecha DEFAULT SYSDATETIME(),
    costo_unitario   DECIMAL(10,2)     NULL,
    observaciones    VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Kardex_Inventario PRIMARY KEY (id_kardex),
    CONSTRAINT FK_Kardex_Insumo FOREIGN KEY (id_insumo) REFERENCES dbo.Insumo(id_insumo),
    CONSTRAINT FK_Kardex_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT CK_Kardex_Tipo CHECK (tipo_movimiento IN ('ENTRADA', 'SALIDA', 'MERMA')),
    CONSTRAINT CK_Kardex_Cantidad CHECK (cantidad > 0),
    CONSTRAINT CK_Kardex_Costo CHECK (costo_unitario IS NULL OR costo_unitario >= 0)
);
GO

-- Relación diferida: el consumo de alimento puede salir del almacén
ALTER TABLE dbo.Consumo_Alimentacion ADD
    CONSTRAINT FK_Consumo_Kardex FOREIGN KEY (id_kardex) REFERENCES dbo.Kardex_Inventario(id_kardex);
GO

CREATE TABLE dbo.Aplicacion_Insumo (
    id_aplicacion_insumo INT IDENTITY(1,1) NOT NULL,
    id_kardex            INT               NOT NULL,
    id_ciclo_siembra     INT               NULL,
    id_tratamiento       INT               NULL,
    id_trabajador        INT               NOT NULL,
    dosis_aplicada       DECIMAL(10,2)     NOT NULL,
    fecha_aplicacion     DATE              NOT NULL CONSTRAINT DF_Aplicacion_Fecha DEFAULT CAST(GETDATE() AS DATE),
    observaciones        VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Aplicacion_Insumo PRIMARY KEY (id_aplicacion_insumo),
    CONSTRAINT FK_Aplicacion_Kardex FOREIGN KEY (id_kardex) REFERENCES dbo.Kardex_Inventario(id_kardex),
    CONSTRAINT FK_Aplicacion_CicloSiembra FOREIGN KEY (id_ciclo_siembra) REFERENCES dbo.Ciclo_Siembra(id_ciclo_siembra),
    CONSTRAINT FK_Aplicacion_Tratamiento FOREIGN KEY (id_tratamiento) REFERENCES dbo.Tratamiento_Sanitario(id_tratamiento),
    CONSTRAINT FK_Aplicacion_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT CK_Aplicacion_Dosis CHECK (dosis_aplicada > 0),
    CONSTRAINT CK_Aplicacion_Xor CHECK (
        (id_ciclo_siembra IS NOT NULL AND id_tratamiento IS NULL) OR
        (id_ciclo_siembra IS NULL AND id_tratamiento IS NOT NULL)
    )
);
GO

-- =============================================================================
-- MÓDULO 7: COMERCIALIZACIÓN Y VENTAS
-- =============================================================================

CREATE TABLE dbo.Cliente (
    id_cliente          INT IDENTITY(1,1) NOT NULL,
    id_empresa          INT               NOT NULL,
    tipo_documento      VARCHAR(20)       NOT NULL,
    numero_documento    VARCHAR(20)       NOT NULL,
    nombre_razon_social VARCHAR(150)      NOT NULL,
    telefono            VARCHAR(20)       NULL,
    direccion           VARCHAR(200)      NULL,
    estado              BIT               NOT NULL CONSTRAINT DF_Cliente_Estado DEFAULT 1,
    CONSTRAINT PK_Cliente PRIMARY KEY (id_cliente),
    CONSTRAINT FK_Cliente_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_Cliente_Empresa_Documento UNIQUE (id_empresa, tipo_documento, numero_documento),
    CONSTRAINT UQ_Cliente_Empresa_Id UNIQUE (id_empresa, id_cliente),
    CONSTRAINT CK_Cliente_TipoDoc CHECK (tipo_documento IN ('DNI', 'RUC', 'Pasaporte'))
);
GO

-- monto_total es una desnormalización controlada: lo recalcula el trigger
-- trg_DetalleVenta_RecalcularMonto a partir del detalle.
CREATE TABLE dbo.Venta (
    id_venta           INT IDENTITY(1,1) NOT NULL,
    id_empresa         INT               NOT NULL,
    id_cliente         INT               NOT NULL,
    id_usuario         INT               NOT NULL,
    fecha_venta        DATETIME2(0)      NOT NULL CONSTRAINT DF_Venta_Fecha DEFAULT SYSDATETIME(),
    tipo_comprobante   VARCHAR(50)       NOT NULL,
    numero_comprobante VARCHAR(50)       NOT NULL,
    monto_total        DECIMAL(12,2)     NOT NULL CONSTRAINT DF_Venta_Monto DEFAULT 0,
    estado             VARCHAR(50)       NOT NULL CONSTRAINT DF_Venta_Estado DEFAULT 'Pagado',
    CONSTRAINT PK_Venta PRIMARY KEY (id_venta),
    CONSTRAINT FK_Venta_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    -- FK compuestas: cliente y usuario deben ser de la misma empresa que la venta
    CONSTRAINT FK_Venta_Cliente FOREIGN KEY (id_empresa, id_cliente) REFERENCES dbo.Cliente(id_empresa, id_cliente),
    CONSTRAINT FK_Venta_Usuario FOREIGN KEY (id_empresa, id_usuario) REFERENCES dbo.Usuario(id_empresa, id_usuario),
    CONSTRAINT UQ_Venta_Empresa_Comprobante UNIQUE (id_empresa, tipo_comprobante, numero_comprobante),
    CONSTRAINT CK_Venta_TipoComp CHECK (tipo_comprobante IN ('Boleta', 'Factura', 'Recibo Interno')),
    CONSTRAINT CK_Venta_Monto CHECK (monto_total >= 0),
    CONSTRAINT CK_Venta_Estado CHECK (estado IN ('Pagado', 'Pendiente', 'Anulado'))
);
GO

-- subtotal es una columna calculada (cantidad x precio_unitario): no se
-- almacena por separado, por lo que no rompe la 3FN.
CREATE TABLE dbo.Detalle_Venta (
    id_detalle_venta INT IDENTITY(1,1) NOT NULL,
    id_venta         INT               NOT NULL,
    id_animal        INT               NULL,
    id_lote_animal   INT               NULL,
    id_cosecha       INT               NULL,
    cantidad         DECIMAL(10,2)     NOT NULL,
    precio_unitario  DECIMAL(12,2)     NOT NULL,
    subtotal         AS CAST(cantidad * precio_unitario AS DECIMAL(12,2)) PERSISTED,
    CONSTRAINT PK_Detalle_Venta PRIMARY KEY (id_detalle_venta),
    CONSTRAINT FK_DetalleVenta_Venta FOREIGN KEY (id_venta) REFERENCES dbo.Venta(id_venta),
    CONSTRAINT FK_DetalleVenta_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT FK_DetalleVenta_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_DetalleVenta_Cosecha FOREIGN KEY (id_cosecha) REFERENCES dbo.Cosecha(id_cosecha),
    CONSTRAINT CK_DetalleVenta_Cantidad CHECK (cantidad > 0),
    CONSTRAINT CK_DetalleVenta_Precio CHECK (precio_unitario >= 0),
    -- Un animal individual se vende de a uno; un lote, por número entero de animales
    CONSTRAINT CK_DetalleVenta_CantidadEntera CHECK (
        (id_animal IS NULL OR cantidad = 1) AND
        (id_lote_animal IS NULL OR cantidad = FLOOR(cantidad))
    ),
    CONSTRAINT CK_DetalleVenta_XorTriple CHECK (
        (CASE WHEN id_animal IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_lote_animal IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_cosecha IS NOT NULL THEN 1 ELSE 0 END) = 1
    )
);
GO

-- Índices únicos filtrados para evitar ítems duplicados en un mismo comprobante
CREATE UNIQUE INDEX UX_DetalleVenta_Venta_Animal
    ON dbo.Detalle_Venta (id_venta, id_animal)
    WHERE id_animal IS NOT NULL;
GO

CREATE UNIQUE INDEX UX_DetalleVenta_Venta_Lote
    ON dbo.Detalle_Venta (id_venta, id_lote_animal)
    WHERE id_lote_animal IS NOT NULL;
GO

CREATE UNIQUE INDEX UX_DetalleVenta_Venta_Cosecha
    ON dbo.Detalle_Venta (id_venta, id_cosecha)
    WHERE id_cosecha IS NOT NULL;
GO

-- =============================================================================
-- MÓDULO 8: SINIESTROS E INCIDENCIAS
-- =============================================================================

-- Catálogo global de eventos que dañan la producción (desastres naturales,
-- plagas, brotes, incendios, etc.)
CREATE TABLE dbo.Tipo_Siniestro (
    id_tipo_siniestro INT IDENTITY(1,1) NOT NULL,
    nombre_siniestro  VARCHAR(100)      NOT NULL,
    categoria         VARCHAR(30)       NOT NULL,
    descripcion       VARCHAR(MAX)      NULL,
    estado            BIT               NOT NULL CONSTRAINT DF_TipoSiniestro_Estado DEFAULT 1,
    CONSTRAINT PK_Tipo_Siniestro PRIMARY KEY (id_tipo_siniestro),
    CONSTRAINT UQ_TipoSiniestro_Nombre UNIQUE (nombre_siniestro),
    CONSTRAINT CK_TipoSiniestro_Categoria CHECK (categoria IN ('Climático', 'Geológico/Hídrico', 'Biológico', 'Otro'))
);
GO

-- Historial de siniestros ocurridos en cada empresa
CREATE TABLE dbo.Evento_Siniestro (
    id_evento_siniestro   INT IDENTITY(1,1) NOT NULL,
    id_empresa            INT               NOT NULL,
    id_tipo_siniestro     INT               NOT NULL,
    id_trabajador_reporta INT               NOT NULL,
    fecha_inicio          DATE              NOT NULL,
    fecha_fin             DATE              NULL,
    severidad             VARCHAR(20)       NOT NULL,
    descripcion           VARCHAR(MAX)      NOT NULL,
    estado                VARCHAR(20)       NOT NULL CONSTRAINT DF_EventoSiniestro_Estado DEFAULT 'Activo',
    fecha_registro        DATETIME2(0)      NOT NULL CONSTRAINT DF_EventoSiniestro_FechaReg DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Evento_Siniestro PRIMARY KEY (id_evento_siniestro),
    CONSTRAINT FK_EventoSiniestro_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT FK_EventoSiniestro_Tipo FOREIGN KEY (id_tipo_siniestro) REFERENCES dbo.Tipo_Siniestro(id_tipo_siniestro),
    CONSTRAINT FK_EventoSiniestro_Trabajador FOREIGN KEY (id_empresa, id_trabajador_reporta) REFERENCES dbo.Trabajador(id_empresa, id_trabajador),
    CONSTRAINT CK_EventoSiniestro_Severidad CHECK (severidad IN ('Leve', 'Moderada', 'Grave', 'Catastrófica')),
    CONSTRAINT CK_EventoSiniestro_Estado CHECK (estado IN ('Activo', 'Finalizado')),
    CONSTRAINT CK_EventoSiniestro_Fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio),
    CONSTRAINT CK_EventoSiniestro_Cierre CHECK (
        (estado = 'Activo' AND fecha_fin IS NULL) OR
        (estado = 'Finalizado' AND fecha_fin IS NOT NULL)
    )
);
GO

-- Qué fue afectado por cada siniestro y cuánto se perdió.
-- Exactamente uno de: parcela, ciclo de siembra, corral, lote o animal.
CREATE TABLE dbo.Afectacion_Siniestro (
    id_afectacion       INT IDENTITY(1,1) NOT NULL,
    id_evento_siniestro INT               NOT NULL,
    id_parcela          INT               NULL,
    id_ciclo_siembra    INT               NULL,
    id_corral           INT               NULL,
    id_lote_animal      INT               NULL,
    id_animal           INT               NULL,
    porcentaje_dano     DECIMAL(5,2)      NOT NULL,
    cantidad_perdida    DECIMAL(12,2)     NULL,
    unidad_medida       VARCHAR(20)       NULL,
    perdida_estimada    DECIMAL(12,2)     NOT NULL CONSTRAINT DF_Afectacion_Perdida DEFAULT 0,
    observaciones       VARCHAR(MAX)      NULL,
    CONSTRAINT PK_Afectacion_Siniestro PRIMARY KEY (id_afectacion),
    CONSTRAINT FK_Afectacion_Evento FOREIGN KEY (id_evento_siniestro) REFERENCES dbo.Evento_Siniestro(id_evento_siniestro),
    CONSTRAINT FK_Afectacion_Parcela FOREIGN KEY (id_parcela) REFERENCES dbo.Parcela(id_parcela),
    CONSTRAINT FK_Afectacion_Ciclo FOREIGN KEY (id_ciclo_siembra) REFERENCES dbo.Ciclo_Siembra(id_ciclo_siembra),
    CONSTRAINT FK_Afectacion_Corral FOREIGN KEY (id_corral) REFERENCES dbo.Corral(id_corral),
    CONSTRAINT FK_Afectacion_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_Afectacion_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT CK_Afectacion_Porcentaje CHECK (porcentaje_dano > 0 AND porcentaje_dano <= 100),
    CONSTRAINT CK_Afectacion_Cantidad CHECK (cantidad_perdida IS NULL OR cantidad_perdida >= 0),
    CONSTRAINT CK_Afectacion_PerdidaSoles CHECK (perdida_estimada >= 0),
    -- En un lote, la pérdida se expresa en número entero de animales
    CONSTRAINT CK_Afectacion_Lote CHECK (
        id_lote_animal IS NULL OR
        (cantidad_perdida IS NOT NULL AND cantidad_perdida = FLOOR(cantidad_perdida))
    ),
    CONSTRAINT CK_Afectacion_XorQuintuple CHECK (
        (CASE WHEN id_parcela IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_ciclo_siembra IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_corral IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_lote_animal IS NOT NULL THEN 1 ELSE 0 END) +
        (CASE WHEN id_animal IS NOT NULL THEN 1 ELSE 0 END) = 1
    )
);
GO

-- Catálogo de incidencias operativas propio de cada empresa
CREATE TABLE dbo.Tipo_Incidencia (
    id_tipo_incidencia INT IDENTITY(1,1) NOT NULL,
    id_empresa         INT               NOT NULL,
    nombre_incidencia  VARCHAR(100)      NOT NULL,
    prioridad_sugerida VARCHAR(10)       NOT NULL CONSTRAINT DF_TipoIncidencia_Prioridad DEFAULT 'Media',
    descripcion        VARCHAR(MAX)      NULL,
    estado             BIT               NOT NULL CONSTRAINT DF_TipoIncidencia_Estado DEFAULT 1,
    CONSTRAINT PK_Tipo_Incidencia PRIMARY KEY (id_tipo_incidencia),
    CONSTRAINT FK_TipoIncidencia_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_TipoIncidencia_Empresa_Nombre UNIQUE (id_empresa, nombre_incidencia),
    CONSTRAINT UQ_TipoIncidencia_Empresa_Id UNIQUE (id_empresa, id_tipo_incidencia),
    CONSTRAINT CK_TipoIncidencia_Prioridad CHECK (prioridad_sugerida IN ('Baja', 'Media', 'Alta', 'Crítica'))
);
GO

-- Problemas operativos del día a día reportados por los trabajadores
CREATE TABLE dbo.Incidencia (
    id_incidencia             INT IDENTITY(1,1) NOT NULL,
    id_empresa                INT               NOT NULL,
    id_tipo_incidencia        INT               NOT NULL,
    id_trabajador_reporta     INT               NOT NULL,
    id_trabajador_responsable INT               NULL,
    id_parcela                INT               NULL,
    id_corral                 INT               NULL,
    fecha_reporte             DATETIME2(0)      NOT NULL CONSTRAINT DF_Incidencia_FechaReporte DEFAULT SYSDATETIME(),
    fecha_cierre              DATETIME2(0)      NULL,
    prioridad                 VARCHAR(10)       NOT NULL,
    descripcion               VARCHAR(MAX)      NOT NULL,
    solucion                  VARCHAR(MAX)      NULL,
    estado                    VARCHAR(20)       NOT NULL CONSTRAINT DF_Incidencia_Estado DEFAULT 'Abierta',
    CONSTRAINT PK_Incidencia PRIMARY KEY (id_incidencia),
    CONSTRAINT FK_Incidencia_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    -- FK compuestas: todo lo referenciado debe ser de la misma empresa
    CONSTRAINT FK_Incidencia_Tipo FOREIGN KEY (id_empresa, id_tipo_incidencia) REFERENCES dbo.Tipo_Incidencia(id_empresa, id_tipo_incidencia),
    CONSTRAINT FK_Incidencia_Reporta FOREIGN KEY (id_empresa, id_trabajador_reporta) REFERENCES dbo.Trabajador(id_empresa, id_trabajador),
    CONSTRAINT FK_Incidencia_Responsable FOREIGN KEY (id_empresa, id_trabajador_responsable) REFERENCES dbo.Trabajador(id_empresa, id_trabajador),
    CONSTRAINT FK_Incidencia_Parcela FOREIGN KEY (id_empresa, id_parcela) REFERENCES dbo.Parcela(id_empresa, id_parcela),
    CONSTRAINT FK_Incidencia_Corral FOREIGN KEY (id_empresa, id_corral) REFERENCES dbo.Corral(id_empresa, id_corral),
    CONSTRAINT CK_Incidencia_Prioridad CHECK (prioridad IN ('Baja', 'Media', 'Alta', 'Crítica')),
    CONSTRAINT CK_Incidencia_Estado CHECK (estado IN ('Abierta', 'En atención', 'Cerrada')),
    CONSTRAINT CK_Incidencia_Ubicacion CHECK (id_parcela IS NULL OR id_corral IS NULL),
    CONSTRAINT CK_Incidencia_Fechas CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_reporte),
    -- Una incidencia cerrada debe tener fecha de cierre y solución
    CONSTRAINT CK_Incidencia_Cierre CHECK (
        (estado <> 'Cerrada' AND fecha_cierre IS NULL) OR
        (estado = 'Cerrada' AND fecha_cierre IS NOT NULL AND solucion IS NOT NULL)
    )
);
GO

-- =============================================================================
-- MÓDULO 9: TRAZABILIDAD, ALERTAS Y REPORTES
-- =============================================================================

-- Movimientos de un lote (salidas y traslados). Es la única forma de
-- modificar Lote_Animal.cantidad_actual. Los registros no se editan ni borran.
CREATE TABLE dbo.Movimiento_Lote (
    id_movimiento_lote INT IDENTITY(1,1) NOT NULL,
    id_lote_animal     INT               NOT NULL,
    id_trabajador      INT               NULL,
    tipo_movimiento    VARCHAR(30)       NOT NULL,
    cantidad           INT               NULL,
    id_corral_destino  INT               NULL,
    id_detalle_venta   INT               NULL,
    id_afectacion      INT               NULL,
    fecha_movimiento   DATE              NOT NULL CONSTRAINT DF_MovimientoLote_Fecha DEFAULT CAST(GETDATE() AS DATE),
    motivo             VARCHAR(200)      NULL,
    fecha_registro     DATETIME2(0)      NOT NULL CONSTRAINT DF_MovimientoLote_FechaReg DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Movimiento_Lote PRIMARY KEY (id_movimiento_lote),
    CONSTRAINT FK_MovimientoLote_Lote FOREIGN KEY (id_lote_animal) REFERENCES dbo.Lote_Animal(id_lote_animal),
    CONSTRAINT FK_MovimientoLote_Trabajador FOREIGN KEY (id_trabajador) REFERENCES dbo.Trabajador(id_trabajador),
    CONSTRAINT FK_MovimientoLote_Corral FOREIGN KEY (id_corral_destino) REFERENCES dbo.Corral(id_corral),
    CONSTRAINT FK_MovimientoLote_DetalleVenta FOREIGN KEY (id_detalle_venta) REFERENCES dbo.Detalle_Venta(id_detalle_venta),
    CONSTRAINT FK_MovimientoLote_Afectacion FOREIGN KEY (id_afectacion) REFERENCES dbo.Afectacion_Siniestro(id_afectacion),
    CONSTRAINT CK_MovimientoLote_Tipo CHECK (tipo_movimiento IN ('Muerte', 'Venta', 'Traslado', 'Saca a reproductor', 'Descarte')),
    -- Un traslado cambia de corral a todo el lote; los demás movimientos restan animales
    CONSTRAINT CK_MovimientoLote_Datos CHECK (
        (tipo_movimiento = 'Traslado' AND id_corral_destino IS NOT NULL AND cantidad IS NULL) OR
        (tipo_movimiento <> 'Traslado' AND id_corral_destino IS NULL AND cantidad > 0)
    ),
    CONSTRAINT CK_MovimientoLote_Venta CHECK (id_detalle_venta IS NULL OR tipo_movimiento = 'Venta'),
    CONSTRAINT CK_MovimientoLote_Siniestro CHECK (id_afectacion IS NULL OR tipo_movimiento = 'Muerte')
);
GO

-- Alertas generadas automáticamente por triggers y procedimientos
CREATE TABLE dbo.Alerta (
    id_alerta          INT IDENTITY(1,1) NOT NULL,
    id_empresa         INT               NOT NULL,
    tipo_alerta        VARCHAR(30)       NOT NULL,
    nivel              VARCHAR(15)       NOT NULL,
    mensaje            VARCHAR(500)      NOT NULL,
    tabla_origen       VARCHAR(50)       NOT NULL,
    id_origen          INT               NOT NULL,
    fecha_generacion   DATETIME2(0)      NOT NULL CONSTRAINT DF_Alerta_Fecha DEFAULT SYSDATETIME(),
    atendida           BIT               NOT NULL CONSTRAINT DF_Alerta_Atendida DEFAULT 0,
    fecha_atencion     DATETIME2(0)      NULL,
    id_usuario_atiende INT               NULL,
    CONSTRAINT PK_Alerta PRIMARY KEY (id_alerta),
    CONSTRAINT FK_Alerta_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT FK_Alerta_Usuario FOREIGN KEY (id_empresa, id_usuario_atiende) REFERENCES dbo.Usuario(id_empresa, id_usuario),
    CONSTRAINT CK_Alerta_Tipo CHECK (tipo_alerta IN ('Stock', 'Sanitaria', 'Siniestro', 'Incidencia', 'Capacidad', 'Reproducción', 'Consanguinidad', 'Agrícola', 'Planificación')),
    CONSTRAINT CK_Alerta_Nivel CHECK (nivel IN ('Info', 'Advertencia', 'Crítica')),
    CONSTRAINT CK_Alerta_Atencion CHECK (
        (atendida = 0 AND fecha_atencion IS NULL AND id_usuario_atiende IS NULL) OR
        (atendida = 1 AND fecha_atencion IS NOT NULL)
    )
);
GO

-- Resumen diario por empresa, generado por sp_Generar_Reporte_Diario
CREATE TABLE dbo.Reporte_Diario (
    id_reporte             INT IDENTITY(1,1) NOT NULL,
    id_empresa             INT               NOT NULL,
    fecha_reporte          DATE              NOT NULL,
    alertas_pendientes     INT               NOT NULL,
    alertas_criticas       INT               NOT NULL,
    insumos_bajo_minimo    INT               NOT NULL,
    animales_vivos         INT               NOT NULL,
    animales_en_lotes      INT               NOT NULL,
    bajas_del_dia          INT               NOT NULL,
    partos_proximos_7d     INT               NOT NULL,
    ventas_del_dia         DECIMAL(12,2)     NOT NULL,
    incidencias_abiertas   INT               NOT NULL,
    siniestros_activos     INT               NOT NULL,
    perdidas_siniestro_mes DECIMAL(12,2)     NOT NULL,
    nivel_riesgo           VARCHAR(10)       NOT NULL,
    fecha_generacion       DATETIME2(0)      NOT NULL CONSTRAINT DF_ReporteDiario_FechaGen DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Reporte_Diario PRIMARY KEY (id_reporte),
    CONSTRAINT FK_ReporteDiario_Empresa FOREIGN KEY (id_empresa) REFERENCES dbo.Empresa(id_empresa),
    CONSTRAINT UQ_ReporteDiario_Empresa_Fecha UNIQUE (id_empresa, fecha_reporte),
    CONSTRAINT CK_ReporteDiario_Riesgo CHECK (nivel_riesgo IN ('Bajo', 'Medio', 'Alto'))
);
GO

-- Historial de cambios de ubicación y estado de cada animal (trigger histórico)
CREATE TABLE dbo.Historial_Animal (
    id_historial     INT IDENTITY(1,1) NOT NULL,
    id_animal        INT               NOT NULL,
    campo_modificado VARCHAR(30)       NOT NULL,
    valor_anterior   VARCHAR(100)      NULL,
    valor_nuevo      VARCHAR(100)      NULL,
    fecha_cambio     DATETIME2(0)      NOT NULL CONSTRAINT DF_HistorialAnimal_Fecha DEFAULT SYSDATETIME(),
    usuario_bd       NVARCHAR(128)     NOT NULL CONSTRAINT DF_HistorialAnimal_Usuario DEFAULT SUSER_SNAME(),
    CONSTRAINT PK_Historial_Animal PRIMARY KEY (id_historial),
    CONSTRAINT FK_HistorialAnimal_Animal FOREIGN KEY (id_animal) REFERENCES dbo.Animal(id_animal),
    CONSTRAINT CK_HistorialAnimal_Campo CHECK (campo_modificado IN ('id_corral', 'estado_vital'))
);
GO

-- =============================================================================
-- SEGURIDAD A NIVEL DE FILA (ROW-LEVEL SECURITY) - AISLAMIENTO MULTIEMPRESA
-- Cada usuario de la aplicación solo ve y modifica las filas de su empresa.
-- La aplicación fija la empresa de la sesión con:
--     EXEC seguridad.sp_Establecer_Empresa @id_empresa = 1;
-- Los miembros de db_owner (administración y carga de datos) ven todo.
-- =============================================================================

CREATE SCHEMA seguridad;
GO

CREATE FUNCTION seguridad.fn_Filtro_Empresa (@id_empresa INT)
RETURNS TABLE
WITH SCHEMABINDING
AS
RETURN
    SELECT 1 AS acceso_permitido
    WHERE IS_MEMBER('db_owner') = 1
       OR @id_empresa = CAST(SESSION_CONTEXT(N'id_empresa') AS INT);
GO

CREATE PROCEDURE seguridad.sp_Establecer_Empresa
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;
    EXEC sp_set_session_context @key = N'id_empresa', @value = @id_empresa, @read_only = 1;
END;
GO

CREATE SECURITY POLICY seguridad.Politica_Multiempresa
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Empresa,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Trabajador,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Trabajador AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Usuario,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Usuario AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Tipo_Labor,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Tipo_Labor AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Planificacion_Actividad,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Planificacion_Actividad AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Parcela,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Parcela AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Corral,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Corral AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Lote_Animal,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Lote_Animal AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Animal,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Animal AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Insumo,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Insumo AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Cliente,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Cliente AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Venta,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Venta AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Evento_Siniestro,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Evento_Siniestro AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Tipo_Incidencia,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Tipo_Incidencia AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Incidencia,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Incidencia AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Alerta,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Alerta AFTER INSERT,
    ADD FILTER PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Reporte_Diario,
    ADD BLOCK  PREDICATE seguridad.fn_Filtro_Empresa(id_empresa) ON dbo.Reporte_Diario AFTER INSERT
WITH (STATE = ON);
GO
