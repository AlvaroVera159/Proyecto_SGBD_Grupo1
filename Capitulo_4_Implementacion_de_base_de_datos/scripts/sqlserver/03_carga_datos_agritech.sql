-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- MOTOR:    Microsoft SQL Server (T-SQL)
-- ARCHIVO:  03_carga_datos_agritech.sql
-- DESCRIPCIÓN: Datos de prueba de 3 empresas (junio-diciembre 2026).
--   Los datos se insertan en orden cronológico de negocio para que los
--   triggers de 02_triggers_procedimientos.sql los procesen:
--     * Venta.monto_total, Lote_Animal.cantidad_actual, Empadre.fecha_parto_esperada,
--       estados de Parcela/Animal/Ciclo y las alertas NO se escriben aquí:
--       los calculan los triggers.
-- PRERREQUISITO: 01_creacion_esquema_agritech.sql y 02_triggers_procedimientos.sql
-- =============================================================================

USE AgriTechDB;
GO
SET NOCOUNT ON;
GO

-- =============================================================================
-- 1. SEGURIDAD Y PERSONAL
-- =============================================================================
INSERT INTO dbo.Empresa (ruc, nombre, direccion) VALUES
('20601234567', 'Fundo AgroProyectados S.A.C.',             'Valle de Lurín Km 34, Lima'),
('20609876543', 'Granja San Isidro E.I.R.L.',               'Carretera Central Km 42, Huarochirí'),
('20612345678', 'Asociación Agropecuaria Valle del Mantaro', 'Av. Huancavelica 1250, Huancayo');

INSERT INTO dbo.Rol (nombre_rol, descripcion) VALUES
('Administrador', 'Control total del fundo, usuarios, reportes y licencias'),
('Operario',      'Registro diario de labores, alimentación, pesajes e insumos'),
('Veterinario',   'Gestión de diagnósticos, tratamientos sanitarios y genealogía');

INSERT INTO dbo.Trabajador (id_empresa, dni, nombres, apellidos, telefono, direccion, fecha_nacimiento, fecha_ingreso, cargo) VALUES
(1, '45678901', 'Carlos',  'Mendoza Quispe',  '987654321', 'Lurín Mz B Lt 4',      '1985-04-12', '2022-01-10', 'Administrador de Fundo'),   -- 1
(1, '71234568', 'Luis',    'Ramos Ccahuana',  '976543210', 'Pachacámac Sector 2',  '1992-08-20', '2023-03-01', 'Operario Agropecuario'),    -- 2
(1, '43219876', 'Ana',     'Salazar Paredes', '965432109', 'Villa El Salvador',    '1988-11-05', '2023-05-15', 'Médico Veterinario'),       -- 3
(1, '72345671', 'Rosa',    'Paucar Lima',     '951234567', 'Lurín Km 36',          '1996-02-14', '2024-02-01', 'Operaria Agropecuaria'),    -- 4
(2, '48901234', 'Jorge',   'Huamán Torres',   '954321098', 'Santa Eulalia Lt 9',   '1983-02-19', '2024-01-05', 'Propietario Criador'),      -- 5
(2, '70123456', 'Pedro',   'Ccori Mamani',    '943210987', 'Ricardo Palma Mz C',   '1998-07-30', '2024-03-10', 'Operario de Galpón'),       -- 6
(3, '20456789', 'Marleny', 'Rojas Cóndor',    '964123789', 'El Tambo, Huancayo',   '1987-09-09', '2024-06-01', 'Administradora'),           -- 7
(3, '20567891', 'Wilber',  'Quispe Ñaupari',  '964987321', 'Chupaca Jr. Lima 120', '1993-12-01', '2024-06-15', 'Operario Agrícola');        -- 8

-- Cada usuario corresponde como máximo a un trabajador (1:0..1)
INSERT INTO dbo.Usuario (id_empresa, id_trabajador, email, contrasena_hash, nombre_usuario) VALUES
(1, 1, 'cmendoza@agroproyectados.pe', 'HASH_SHA256_ADMIN_01', 'cmendoza'),   -- 1
(1, 2, 'lramos@agroproyectados.pe',   'HASH_SHA256_OPER_02',  'lramos'),     -- 2
(1, 3, 'asalazar@agroproyectados.pe', 'HASH_SHA256_VET_03',   'asalazar'),   -- 3
(2, 5, 'jhuaman@granjasanisidro.pe',  'HASH_SHA256_ADMIN_04', 'jhuaman'),    -- 4
(3, 7, 'mrojas@valledelmantaro.pe',   'HASH_SHA256_ADMIN_05', 'mrojas');     -- 5

INSERT INTO dbo.Usuario_Rol (id_usuario, id_rol) VALUES
(1, 1), (2, 2), (3, 3), (4, 1), (4, 3), (5, 1);

-- =============================================================================
-- 2. LABORES
-- =============================================================================
INSERT INTO dbo.Tipo_Labor (id_empresa, nombre_labor, descripcion) VALUES
(1, 'Riego Parcela',       'Riego tecnificado o por gravedad de cultivos forrajeros'),   -- 1
(1, 'Alimentación Corral', 'Distribución de forraje verde y concentrado'),               -- 2
(1, 'Limpieza de Pozas',   'Desinfección y cambio de cama en pozas de cuyes'),           -- 3
(1, 'Ordeño',              'Ordeño mecánico de vacas en producción'),                    -- 4
(2, 'Alimentación Corral', 'Suministro diario de alfalfa y balanceado'),                 -- 5
(2, 'Limpieza de Pozas',   'Limpieza y desinfección con cal'),                           -- 6
(3, 'Riego Parcela',       'Riego por gravedad con agua del canal'),                     -- 7
(3, 'Cosecha',             'Cosecha manual de cultivos');                                -- 8

INSERT INTO dbo.Registro_Labor (id_trabajador, id_tipo_labor, fecha_labor, horas_invertidas, observaciones) VALUES
(2, 1, '2026-10-15', 3.50, 'Riego completo en Hectárea 1'),
(2, 2, '2026-10-15', 2.00, 'Ración matutina a vacunos y cuyes'),
(2, 3, '2026-10-16', 2.50, 'Desinfección con cal en Galpón Cuyes A'),
(4, 4, '2026-10-16', 3.00, 'Ordeño de VAC-002, VAC-003 y VAC-006'),
(4, 2, '2026-11-02', 2.00, 'Ración de concentrado a vacunos'),
(2, 1, '2026-11-05', 4.00, 'Riego de alfalfa en Hectárea 2'),
(4, 3, '2026-11-08', 3.00, 'Desinfección tras brote de salmonelosis'),
(2, 1, '2026-12-02', 3.50, 'Riego posterior a la helada'),
(6, 5, '2026-11-02', 2.50, 'Ración diaria en Galpón Cuyes 1'),
(6, 6, '2026-11-21', 3.00, 'Limpieza por sarna en el galpón'),
(5, 5, '2026-12-01', 2.00, 'Ración de recría'),
(8, 7, '2026-08-03', 5.00, 'Riego de papa recién sembrada'),
(8, 8, '2026-10-30', 8.00, 'Cosecha de avena forrajera'),
(8, 7, '2026-12-09', 4.00, 'Riego de auxilio después de la helada');

INSERT INTO dbo.Planificacion_Actividad (id_empresa, id_tipo_labor, id_trabajador, fecha_programada, hora_programada, estado_ejecucion, observaciones) VALUES
(1, 2, 2, '2026-12-10', '06:30:00', 'Completada',  'Ración matutina vacunos'),
(1, 1, 2, '2026-12-12', '09:00:00', 'Pendiente',   'Riego por surcos Hectárea 2'),
(1, 3, 4, '2026-12-16', '08:00:00', 'Pendiente',   'Limpieza semanal Galpón Cuyes B'),
(1, 4, 4, '2026-12-15', '05:00:00', 'Pendiente',   'Ordeño de madrugada'),
(2, 6, 6, '2026-12-13', '07:00:00', 'En Progreso', 'Fumigación contra roedores'),
(3, 8, 8, '2026-12-18', '07:00:00', 'Pendiente',   'Rescate de papa no afectada');

-- =============================================================================
-- 3. MÓDULO AGRÍCOLA
-- =============================================================================
-- El estado de cada parcela lo actualiza trg_CicloSiembra_Validar
INSERT INTO dbo.Parcela (id_empresa, nombre_parcela, tamano_hectareas, ubicacion, tipo_suelo, estado) VALUES
(1, 'Hectárea 1',         1.00, 'Sector Norte del Fundo', 'Franco arenoso',   'Disponible'),  -- 1
(1, 'Hectárea 2',         1.00, 'Sector Sur del Fundo',   'Franco arcilloso', 'Disponible'),  -- 2
(1, 'Hectárea 3',         1.50, 'Sector Este del Fundo',  'Franco',           'Disponible'),  -- 3
(2, 'Hectárea 1',         1.50, 'Zona Alta',              'Franco',           'Disponible'),  -- 4
(3, 'Parcela Mantaro A',  2.00, 'Anexo Pilcomayo',        'Franco limoso',    'Disponible'),  -- 5
(3, 'Parcela Mantaro B',  1.20, 'Anexo Sicaya',           'Franco arcilloso', 'Disponible');  -- 6

INSERT INTO dbo.Especie_Cultivo (nombre_cultivo, descripcion, tipo_cultivo, ciclo_dias_promedio) VALUES
('Maíz Chala',       'Forraje de alto rendimiento energético para ganado vacuno',  'Forraje',   110),  -- 1
('Alfalfa',          'Leguminosa forrajera rica en proteína para cuyes y vacunos', 'Forraje',    60),  -- 2
('Avena Forrajera',  'Gramínea de altura para ovinos y vacunos',                   'Forraje',   120),  -- 3
('Papa Yungay',      'Tubérculo de consumo humano de la sierra central',           'Tubérculo', 150);  -- 4

INSERT INTO dbo.Ciclo_Siembra (id_parcela, id_especie_cultivo, fecha_inicio, fecha_fin_esperada, fecha_fin_real, area_sembrada, estado) VALUES
(1, 1, '2026-06-01', '2026-09-20', '2026-09-18', 1.00, 'Finalizado'),  -- 1
(2, 2, '2026-08-15', '2026-10-15', '2026-10-14', 1.00, 'Finalizado'),  -- 2
(1, 1, '2026-10-01', '2027-01-20', NULL,         1.00, 'En curso'),    -- 3
(2, 2, '2026-10-20', '2026-12-20', NULL,         1.00, 'En curso'),    -- 4
(4, 2, '2026-09-01', '2026-11-01', NULL,         1.50, 'En curso'),    -- 5 (atrasado: genera alerta Agrícola)
(5, 4, '2026-08-01', '2026-12-29', NULL,         2.00, 'En curso'),    -- 6 (lo destruirá una helada)
(6, 3, '2026-07-01', '2026-10-29', '2026-10-30', 1.20, 'Finalizado');  -- 7

INSERT INTO dbo.Cosecha (id_ciclo_siembra, fecha_cosecha, cantidad_obtenida, unidad_medida, calidad) VALUES
(1, '2026-09-18', 42000.00, 'kg', 'Primera'),   -- 1
(2, '2026-10-14', 18500.00, 'kg', 'Primera'),   -- 2
(7, '2026-10-30',  9500.00, 'kg', 'Segunda'),   -- 3
(4, '2026-12-05',  6000.00, 'kg', 'Primera');   -- 4 (corte de alfalfa)

-- =============================================================================
-- 4. MÓDULO GANADERO
-- =============================================================================
INSERT INTO dbo.Especie_Animal (nombre_especie, descripcion, dias_gestacion) VALUES
('Vacuno', 'Ganado bovino para producción de leche y carne',           283),  -- 1
('Cuy',    'Cavia porcellus de crianza tecnificada para carne y cría',  68),  -- 2
('Ovino',  'Ganado ovino de altura para carne y lana',                 150);  -- 3

INSERT INTO dbo.Raza (id_especie_animal, nombre_raza, descripcion) VALUES
(1, 'Holstein',    'Alta producción lechera'),                    -- 1
(1, 'Brown Swiss', 'Doble propósito adaptada a costa y sierra'),  -- 2
(2, 'Perú',        'Cuy precoz de alto rendimiento cárnico'),     -- 3
(2, 'Andina',      'Cuy prolífico para pie de cría'),             -- 4
(2, 'Inti',        'Cuy de buena prolificidad y conversión'),     -- 5
(3, 'Corriedale',  'Ovino de doble propósito carne y lana');      -- 6

INSERT INTO dbo.Corral (id_empresa, nombre_corral, tipo_corral, capacidad_maxima, ubicacion, estado) VALUES
(1, 'Establo Vacunos 1',   'Establo', 25,  'Zona Este',  'En uso'),  -- 1
(1, 'Galpón Cuyes A',      'Galpón',  150, 'Zona Oeste', 'En uso'),  -- 2
(1, 'Galpón Cuyes B',      'Galpón',  120, 'Zona Oeste', 'En uso'),  -- 3
(1, 'Establo Terneras',    'Establo', 10,  'Zona Este',  'En uso'),  -- 4
(2, 'Galpón Cuyes 1',      'Galpón',  85,  'Pabellón 1', 'En uso'),  -- 5
(2, 'Poza Reproductores',  'Poza',    30,  'Pabellón 2', 'En uso'),  -- 6
(3, 'Corral Ovinos',       'Establo', 40,  'Anexo Sicaya', 'En uso');-- 7

-- Lotes: cantidad_actual = cantidad_inicial al crearse; luego solo cambia
-- mediante Movimiento_Lote. El lote 5 supera la capacidad del corral 5 y
-- genera una alerta de Capacidad.
INSERT INTO dbo.Lote_Animal (id_empresa, id_raza, id_corral, codigo_lote, sexo, etapa, fecha_creacion, cantidad_inicial, cantidad_actual, proposito) VALUES
(1, 3, 2, 'LOTE-CUY-2026-01', 'Mixto',  'Engorde',    '2026-07-01', 60, 60, 'Engorde'),      -- 1
(1, 4, 2, 'LOTE-CUY-2026-02', 'Hembra', 'Reposición', '2026-09-01', 40, 40, 'Pie de cría'),  -- 2
(1, 3, 3, 'LOTE-CUY-2026-03', 'Mixto',  'Recría',     '2026-11-10', 35, 35, 'Engorde'),      -- 3
(2, 3, 5, 'LOTE-CUY-SI-01',   'Mixto',  'Engorde',    '2026-08-15', 80, 80, 'Carne'),        -- 4
(2, 5, 5, 'LOTE-CUY-SI-02',   'Mixto',  'Recría',     '2026-11-20',  7,  7, 'Engorde'),      -- 5
(3, 6, 7, 'LOTE-OV-2026-01',  'Mixto',  'Engorde',    '2026-05-10', 25, 25, 'Carne');        -- 6

-- Animales individuales (3 generaciones para genealogía y consanguinidad)
INSERT INTO dbo.Animal (id_empresa, id_raza, id_corral, id_padre, id_madre, id_lote_origen, codigo_arete, sexo, fecha_nacimiento, proposito) VALUES
(1, 1, 1, NULL, NULL, NULL, 'VAC-001', 'M', '2021-03-10', 'Pie de cría'),      -- 1 abuelo
(1, 1, 1, NULL, NULL, NULL, 'VAC-002', 'F', '2021-05-18', 'Leche'),            -- 2 abuela
(1, 1, 1, 1,    2,    NULL, 'VAC-003', 'F', '2023-06-22', 'Leche'),            -- 3 hija de 1 y 2
(1, 2, 1, NULL, NULL, NULL, 'VAC-004', 'M', '2022-09-14', 'Pie de cría'),      -- 4 toro externo
(1, 1, 4, 4,    3,    NULL, 'VAC-005', 'F', '2025-08-05', 'Doble propósito'),  -- 5 nieta de VAC-001
(1, 2, 1, NULL, NULL, NULL, 'VAC-006', 'F', '2022-01-20', 'Leche'),            -- 6
(1, 1, 1, 1,    6,    NULL, 'VAC-007', 'M', '2024-04-02', 'Carne'),            -- 7 (se venderá)
(2, 3, 6, NULL, NULL, NULL, 'CUY-001', 'M', '2025-11-01', 'Pie de cría'),      -- 8
(2, 3, 6, NULL, NULL, NULL, 'CUY-002', 'F', '2026-01-10', 'Pie de cría'),      -- 9
(2, 3, 6, NULL, NULL, 4,    'CUY-003', 'F', '2026-08-01', 'Pie de cría'),      -- 10 sacada del lote 4
(2, 5, 6, NULL, NULL, NULL, 'CUY-004', 'F', '2026-02-05', 'Pie de cría'),      -- 11
(3, 6, 7, NULL, NULL, NULL, 'OV-001',  'M', '2023-05-01', 'Pie de cría'),      -- 12
(3, 6, 7, NULL, NULL, NULL, 'OV-002',  'F', '2023-07-11', 'Pie de cría');      -- 13

-- VAC-005 pasa al establo de adultos: trg_Animal_Historial registra el cambio
UPDATE dbo.Animal SET id_corral = 1 WHERE codigo_arete = 'VAC-005';

-- Pesajes: individuales (peso real) y por lote (promedio de una muestra)
INSERT INTO dbo.Control_Peso (id_animal, id_lote_animal, fecha_pesaje, peso_registrado, unidad_medida, cantidad_pesada, observaciones) VALUES
(3,    NULL, '2026-08-01', 485.00, 'kg', NULL, 'Buen estado corporal'),
(3,    NULL, '2026-09-01', 498.50, 'kg', NULL, 'Incremento esperado'),
(3,    NULL, '2026-10-01', 505.00, 'kg', NULL, NULL),
(3,    NULL, '2026-11-01', 512.00, 'kg', NULL, NULL),
(5,    NULL, '2026-08-01', 210.00, 'kg', NULL, 'Crecimiento óptimo'),
(5,    NULL, '2026-09-01', 238.00, 'kg', NULL, 'Ganancia de 28 kg en 30 días'),
(5,    NULL, '2026-10-01', 262.00, 'kg', NULL, NULL),
(5,    NULL, '2026-11-01', 285.00, 'kg', NULL, NULL),
(5,    NULL, '2026-12-01', 306.00, 'kg', NULL, NULL),
(7,    NULL, '2026-10-01', 410.00, 'kg', NULL, NULL),
(7,    NULL, '2026-11-01', 432.00, 'kg', NULL, 'Listo para venta'),
(NULL, 1,    '2026-08-15',   0.62, 'kg', 10,   'Promedio de una muestra de 10 cuyes'),
(NULL, 1,    '2026-09-15',   0.83, 'kg', 10,   NULL),
(NULL, 1,    '2026-10-15',   1.03, 'kg', 10,   'Listos para comercialización'),
(NULL, 3,    '2026-12-01',   0.32, 'kg', 8,    NULL),
(NULL, 4,    '2026-09-15',   0.55, 'kg', 12,   NULL),
(NULL, 4,    '2026-10-15',   0.80, 'kg', 12,   NULL),
(NULL, 4,    '2026-11-15',   1.02, 'kg', 12,   NULL),
(NULL, 6,    '2026-10-01',  28.50, 'kg', 5,    NULL),
(NULL, 6,    '2026-11-01',  31.20, 'kg', 5,    NULL);

-- Empadres: fecha_parto_esperada la calcula trg_Empadre_Procesar.
-- El empadre 3 (VAC-001 x VAC-005, abuelo y nieta) genera alerta de Consanguinidad.
INSERT INTO dbo.Empadre (id_padre, id_madre, id_trabajador, fecha_empadre, tipo_empadre, estado_gestacion) VALUES
(4,  3,  3, '2024-10-28', 'Monta natural',           'Confirmada'),  -- 1 (origen de VAC-005)
(4,  2,  3, '2026-03-10', 'Inseminación artificial', 'Confirmada'),  -- 2 (parto esperado 18/12/2026)
(1,  5,  3, '2026-12-01', 'Monta natural',           'Pendiente'),   -- 3 consanguíneo
(4,  6,  3, '2026-04-15', 'Monta natural',           'Pendiente'),   -- 4
(8,  9,  5, '2026-09-05', 'Monta natural',           'Pendiente'),   -- 5
(8,  11, 5, '2026-09-08', 'Monta natural',           'Pendiente'),   -- 6
(8,  10, 5, '2026-10-25', 'Monta natural',           'Pendiente'),   -- 7
(12, 13, 7, '2026-08-20', 'Monta natural',           'Pendiente');   -- 8

-- Partos: las crías de cuy pasan al lote de destino; el empadre queda "Confirmada"
INSERT INTO dbo.Parto (id_empadre, id_lote_destino, fecha_parto_real, crias_vivas, crias_muertas, peso_camada_total, complicaciones) VALUES
(1, NULL, '2025-08-05', 1, 0, 38.50, NULL),
(5, 5,    '2026-11-11', 3, 1,  0.45, 'Una cría nació muerta'),
(6, 5,    '2026-11-16', 4, 0,  0.58, NULL);

-- =============================================================================
-- 5. MÓDULO DE SANIDAD Y ALIMENTACIÓN
-- =============================================================================
INSERT INTO dbo.Enfermedad (id_especie_animal, nombre_enfermedad, descripcion, tipo_enfermedad, sintomas, gravedad) VALUES
(1, 'Mastitis Bovina', 'Inflamación de la glándula mamaria',  'Bacteriana',  'Fiebre, hinchazón de ubre',          'Moderada'),  -- 1
(2, 'Salmonelosis',    'Infección entérica grave en cuyes',   'Bacteriana',  'Decaimiento, diarrea, erizamiento',  'Grave'),     -- 2
(2, 'Sarna',           'Ácaros en piel y pelaje',             'Parasitaria', 'Picazón, caída de pelo, costras',    'Leve'),      -- 3
(2, 'Neumonía',        'Infección respiratoria',              'Bacteriana',  'Estornudos, secreción nasal',        'Moderada'),  -- 4
(3, 'Fasciolasis',     'Parásito hepático (Fasciola hepatica)','Parasitaria','Pérdida de peso, edema submandibular','Moderada'), -- 5
(1, 'Fiebre de leche', 'Hipocalcemia posparto',               'Metabólica',  'Debilidad, temblores, decúbito',     'Moderada');  -- 6

-- Diagnósticos individuales y de brote en lote (los positivos graves o en lote generan alertas)
INSERT INTO dbo.Diagnostico (id_animal, id_lote_animal, id_enfermedad, id_trabajador, fecha_diagnostico, resultado, cantidad_afectada, observaciones) VALUES
(3,    NULL, 1, 3, '2026-10-10 09:15:00', 'Positivo',   NULL, 'California Mastitis Test positiva en cuarto posterior'),  -- 1
(NULL, 1,    2, 3, '2026-11-05 08:40:00', 'Positivo',   6,    'Brote: 6 cuyes con diarrea y decaimiento'),             -- 2
(NULL, 4,    3, 5, '2026-11-20 10:00:00', 'Positivo',   10,   'Sarna en 10 cuyes del lote'),                           -- 3
(5,    NULL, 6, 3, '2026-12-02 07:30:00', 'Negativo',   NULL, 'Descartado tras análisis de calcio'),                   -- 4
(13,   NULL, 5, 7, '2026-12-05 11:00:00', 'Sospechoso', NULL, 'Edema leve, se envía muestra de heces');               -- 5

INSERT INTO dbo.Tratamiento_Sanitario (id_diagnostico, id_animal, id_lote_animal, id_enfermedad, id_trabajador, tipo_tratamiento, cantidad_tratada, descripcion, fecha_aplicacion) VALUES
(1,    3,    NULL, 1,    3, 'Curativo',        NULL, 'Antibiótico intramamario por 3 días',      '2026-10-10 10:00:00'),  -- 1
(2,    NULL, 1,    2,    3, 'Curativo',        6,    'Antibiótico en agua a los afectados',      '2026-11-05 11:00:00'),  -- 2
(NULL, NULL, 1,    2,    3, 'Preventivo',      32,   'Antibiótico preventivo al resto del lote', '2026-11-06 08:30:00'),  -- 3
(NULL, 5,    NULL, NULL, 3, 'Desparasitación', NULL, 'Desparasitación interna de rutina',        '2026-09-10 09:00:00'),  -- 4
(3,    NULL, 4,    3,    5, 'Curativo',        10,   'Ivermectina subcutánea',                   '2026-11-20 12:00:00'),  -- 5
(NULL, NULL, 6,    NULL, 7, 'Vitaminización',  25,   'Complejo vitamínico ADE',                  '2026-10-05 08:00:00');  -- 6

INSERT INTO dbo.Racion_Dieta (id_especie_animal, nombre_racion, descripcion, etapa_destino, cantidad_diaria_recomendada, unidad_medida) VALUES
(1, 'Vacuno Producción Leche', 'Chala picada + concentrado proteico 18%',  'Lactancia',     35.00, 'kg'),  -- 1
(2, 'Cuy Engorde Final',       'Alfalfa fresca + concentrado pelletizado', 'Engorde',        0.18, 'kg'),  -- 2
(2, 'Cuy Recría',              'Concentrado de inicio + forraje verde',    'Recría',       120.00, 'g'),   -- 3
(3, 'Ovino Mantenimiento',     'Avena forrajera + sales minerales',        'Mantenimiento',  2.50, 'kg');  -- 4

-- =============================================================================
-- 6. MÓDULO DE INVENTARIO
-- =============================================================================
INSERT INTO dbo.Categoria_Insumo (nombre_categoria, descripcion) VALUES
('Fertilizante', 'Abonos químicos y orgánicos para parcelas'),           -- 1
('Semilla',      'Semillas certificadas de cultivos'),                   -- 2
('Medicina',     'Antibióticos, vacunas y antiparasitarios'),            -- 3
('Alimento',     'Concentrados y balanceados para animales');            -- 4

INSERT INTO dbo.Insumo (id_empresa, id_categoria_insumo, nombre_insumo, unidad_medida, stock_minimo) VALUES
(1, 1, 'Urea Agrícola 46%',          'saco',    10.00),  -- 1
(1, 2, 'Semilla Maíz Chala Híbrido', 'kg',      25.00),  -- 2
(1, 3, 'Cefalexina Intramamaria',    'jeringa', 15.00),  -- 3
(1, 3, 'Enrofloxacina 10%',          'ml',     100.00),  -- 4
(1, 4, 'Concentrado Cuy Engorde',    'kg',      50.00),  -- 5
(2, 4, 'Concentrado Cuy',            'kg',      40.00),  -- 6
(2, 3, 'Ivermectina 1%',             'ml',      50.00),  -- 7
(3, 1, 'Fosfato Diamónico',          'saco',     5.00),  -- 8
(3, 2, 'Semilla Papa Yungay',        'kg',     500.00),  -- 9
(1, 4, 'Concentrado Vacuno 18%',     'kg',     200.00);  -- 10

-- trg_Kardex_ControlStock impide stock negativo y alerta cuando se llega al mínimo
INSERT INTO dbo.Kardex_Inventario (id_insumo, id_trabajador, tipo_movimiento, cantidad, fecha_movimiento, costo_unitario, observaciones) VALUES
(8,  7, 'ENTRADA',   10.00, '2026-07-25 09:00:00', 160.00, 'Compra Factura F002-00456'),      -- 1
(9,  7, 'ENTRADA', 2400.00, '2026-07-28 10:00:00',   2.50, 'Semilla certificada INIA'),       -- 2
(8,  8, 'SALIDA',     8.00, '2026-08-01 06:30:00', 160.00, 'Abonado de siembra de papa'),     -- 3 (stock bajo)
(9,  8, 'SALIDA',  1600.00, '2026-08-01 07:00:00',   2.50, 'Siembra Parcela Mantaro A'),      -- 4
(6,  5, 'ENTRADA',  300.00, '2026-09-01 09:00:00',   2.00, 'Compra a molino local'),          -- 5
(1,  1, 'ENTRADA',   20.00, '2026-09-25 10:00:00', 145.00, 'Compra Factura F001-00231'),      -- 6
(2,  1, 'ENTRADA',   80.00, '2026-09-25 10:05:00',  18.50, 'Compra semilla certificada'),     -- 7
(2,  2, 'SALIDA',    30.00, '2026-10-01 06:45:00',  18.50, 'Siembra Hectárea 1'),             -- 8
(3,  1, 'ENTRADA',   30.00, '2026-10-01 11:00:00',  22.00, 'Reposición botiquín veterinario'),-- 9
(5,  1, 'ENTRADA',  400.00, '2026-10-01 12:00:00',   2.10, 'Compra Factura F001-00240'),      -- 10
(7,  5, 'ENTRADA',  100.00, '2026-10-01 12:30:00',   0.80, 'Compra en veterinaria'),          -- 11
(1,  2, 'SALIDA',    12.00, '2026-10-03 07:30:00', 145.00, 'Abonado inicial Hectárea 1'),     -- 12 (stock bajo)
(3,  3, 'SALIDA',     6.00, '2026-10-10 09:50:00',  22.00, 'Tratamiento mastitis VAC-003'),   -- 13
(5,  2, 'SALIDA',   150.00, '2026-10-15 06:00:00',   2.10, 'Alimento lote LOTE-CUY-2026-01'), -- 14
(4,  1, 'ENTRADA',  500.00, '2026-10-20 10:00:00',   0.35, 'Compra Factura F001-00255'),      -- 15
(6,  6, 'SALIDA',   160.00, '2026-11-01 06:00:00',   2.00, 'Alimento Galpón Cuyes 1'),        -- 16
(10, 1, 'ENTRADA', 1200.00, '2026-11-01 09:00:00',   1.60, 'Compra Factura F001-00261'),      -- 17
(4,  3, 'SALIDA',   120.00, '2026-11-05 08:00:00',   0.35, 'Brote de salmonelosis lote 1'),   -- 18
(1,  1, 'MERMA',      1.00, '2026-11-10 08:00:00', 145.00, 'Saco roto por humedad'),          -- 19
(5,  2, 'SALIDA',   200.00, '2026-11-15 06:00:00',   2.10, 'Alimento lotes de cuyes'),        -- 20 (stock en el mínimo)
(7,  5, 'SALIDA',    20.00, '2026-11-20 11:30:00',   0.80, 'Tratamiento de sarna lote 4'),    -- 21
(10, 2, 'SALIDA',   800.00, '2026-11-30 06:00:00',   1.60, 'Ración de vacunos diciembre');  -- 22

INSERT INTO dbo.Aplicacion_Insumo (id_kardex, id_ciclo_siembra, id_tratamiento, id_trabajador, dosis_aplicada, fecha_aplicacion, observaciones) VALUES
(3,  6,    NULL, 8,    8.00, '2026-08-01', 'Fertilización de fondo'),
(4,  6,    NULL, 8, 1600.00, '2026-08-01', 'Siembra 800 kg/ha'),
(8,  3,    NULL, 2,   30.00, '2026-10-01', 'Siembra mecanizada 30 kg/ha'),
(12, 3,    NULL, 2,   12.00, '2026-10-03', 'Aplicación en bandas en Hectárea 1'),
(13, NULL, 1,    3,    6.00, '2026-10-10', '6 jeringas durante 3 días'),
(18, NULL, 2,    3,   30.00, '2026-11-05', '5 ml por cuy afectado'),
(18, NULL, 3,    3,   90.00, '2026-11-06', 'En agua de bebida del lote'),
(21, NULL, 5,    5,   20.00, '2026-11-20', '2 ml por cuy');

-- Consumo de alimento: si sale del almacén se enlaza a su SALIDA del Kardex
-- (la suma consumida no puede superar lo que salió; los gramos se convierten a kg)
INSERT INTO dbo.Consumo_Alimentacion (id_racion, id_animal, id_lote_animal, id_corral, id_kardex, fecha_consumo, cantidad_asignada, unidad_medida)
SELECT 2, NULL, 1, NULL, 14, DATEADD(DAY, n, '2026-10-15'), 10.50, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 2, NULL, 1, NULL, 20, DATEADD(DAY, n, '2026-11-15'), 6.50, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 3, NULL, 3, NULL, 20, DATEADD(DAY, n, '2026-12-01'), 3800.00, 'g' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 1, 3, NULL, NULL, 22, DATEADD(DAY, n, '2026-12-01'), 36.00, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 1, 5, NULL, NULL, 22, DATEADD(DAY, n, '2026-12-01'), 34.00, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 2, NULL, 4, NULL, 16, DATEADD(DAY, n, '2026-11-01'), 14.00, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 3, NULL, 5, NULL, 16, DATEADD(DAY, n, '2026-11-20'), 840.00, 'g' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
-- Forraje propio (no sale del almacén): sin Kardex
SELECT 4, NULL, NULL, 7, NULL, DATEADD(DAY, n, '2026-12-01'), 50.00, 'kg' FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)
UNION ALL
SELECT 1, 3, NULL, NULL, NULL, '2026-10-15', 36.50, 'kg';

-- =============================================================================
-- 7. SINIESTROS (catálogo e historial)
-- =============================================================================
INSERT INTO dbo.Tipo_Siniestro (nombre_siniestro, categoria, descripcion) VALUES
('Helada',               'Climático',         'Descenso de temperatura bajo 0 °C que quema cultivos y afecta animales'),  -- 1
('Sequía',               'Climático',         'Déficit prolongado de agua para riego'),                                    -- 2
('Granizada',            'Climático',         'Precipitación de granizo que daña hojas y frutos'),                         -- 3
('Friaje',               'Climático',         'Ingreso de masas de aire frío en selva y sierra'),                          -- 4
('Inundación o huaico',  'Geológico/Hídrico', 'Desborde de ríos o flujo de lodo'),                                         -- 5
('Sismo',                'Geológico/Hídrico', 'Movimiento telúrico que daña infraestructura'),                             -- 6
('Plaga de insectos',    'Biológico',         'Ataque masivo de insectos (gusano cogollero, pulgón, etc.)'),               -- 7
('Epizootia',            'Biológico',         'Enfermedad que se propaga a muchos animales a la vez'),                     -- 8
('Incendio',             'Otro',              'Fuego en cultivos, pastos o instalaciones');                                -- 9

-- trg_EventoSiniestro_Alerta genera una alerta por cada siniestro
INSERT INTO dbo.Evento_Siniestro (id_empresa, id_tipo_siniestro, id_trabajador_reporta, fecha_inicio, fecha_fin, severidad, descripcion, estado) VALUES
(2, 2, 6, '2026-10-01', '2026-10-31', 'Leve',     'Falta de agua del canal durante octubre',          'Finalizado'),  -- 1
(1, 1, 2, '2026-11-22', '2026-11-24', 'Moderada', 'Helada nocturna de -2 °C durante tres noches',     'Finalizado'),  -- 2
(1, 7, 2, '2026-11-28', NULL,         'Moderada', 'Gusano cogollero en el maíz chala de Hectárea 1',  'Activo'),      -- 3
(3, 1, 8, '2026-12-08', NULL,         'Grave',    'Helada de -5 °C en el valle del Mantaro',          'Activo');      -- 4

-- trg_AfectacionSiniestro_Procesar: ciclo al 100 % -> Siniestrado;
-- pérdida en lote -> Movimiento_Lote de tipo Muerte
INSERT INTO dbo.Afectacion_Siniestro (id_evento_siniestro, id_parcela, id_ciclo_siembra, id_corral, id_lote_animal, id_animal, porcentaje_dano, cantidad_perdida, unidad_medida, perdida_estimada, observaciones) VALUES
(1, 4,    NULL, NULL, NULL, NULL,  15.00, NULL,     NULL,    300.00, 'Menor rebrote por falta de riego'),
(2, NULL, 4,    NULL, NULL, NULL,  40.00, 2000.00,  'kg',    800.00, 'Hojas quemadas en alfalfa'),
(2, NULL, NULL, NULL, 3,    NULL,  11.43, 4,        'cuyes', 120.00, 'Muerte de crías por frío'),
(3, NULL, 3,    NULL, NULL, NULL,  25.00, NULL,     NULL,   1500.00, 'Daño en cogollos de 1/4 del área'),
(4, NULL, 6,    NULL, NULL, NULL, 100.00, 12000.00, 'kg',  18000.00, 'Pérdida total del cultivo de papa'),
(4, NULL, NULL, NULL, 6,    NULL,   8.00, 2,        'ovinos', 760.00, 'Muerte de 2 corderos');

-- =============================================================================
-- 8. MOVIMIENTOS DE LOTE (los de venta y siniestro los generan los triggers)
-- =============================================================================
INSERT INTO dbo.Movimiento_Lote (id_lote_animal, id_trabajador, tipo_movimiento, cantidad, id_corral_destino, fecha_movimiento, motivo) VALUES
(1, 2, 'Muerte',             2,    NULL, '2026-08-20', 'Diarrea neonatal'),
(4, 5, 'Saca a reproductor', 1,    NULL, '2026-10-20', 'Seleccionada como reproductora CUY-003'),
(1, 3, 'Muerte',             3,    NULL, '2026-11-07', 'Salmonelosis'),
(2, 2, 'Traslado',           NULL, 3,    '2026-11-12', 'Reordenamiento de galpones'),
(4, 6, 'Muerte',             2,    NULL, '2026-11-21', 'Sarna complicada');

-- =============================================================================
-- 9. VENTAS (monto_total lo calcula trg_DetalleVenta_RecalcularMonto)
-- =============================================================================
INSERT INTO dbo.Cliente (id_empresa, tipo_documento, numero_documento, nombre_razon_social, telefono, direccion) VALUES
(1, 'RUC', '20554433221', 'Distribuidora Carnes del Sur S.A.C.',       '999111222', 'Mercado Mayorista Santa Anita'),  -- 1
(1, 'DNI', '41234567',    'María Elena Quispe Vargas',                 '988222333', 'Lurín Centro'),                   -- 2
(1, 'RUC', '20511223344', 'Establo Lechero Pachacámac S.A.C.',         '977333444', 'Pachacámac Km 31'),               -- 3
(2, 'DNI', '42345678',    'Rosa Huanca Flores',                        '966444555', 'Chosica'),                        -- 4
(2, 'RUC', '20600112233', 'Restaurante El Cuy Dorado E.I.R.L.',        '955555666', 'Chaclacayo'),                     -- 5
(3, 'RUC', '20487654321', 'Comercializadora Andina del Centro S.A.C.', '964555777', 'Mercado Mayorista de Huancayo');  -- 6

INSERT INTO dbo.Venta (id_empresa, id_cliente, id_usuario, fecha_venta, tipo_comprobante, numero_comprobante, estado) VALUES
(1, 1, 1, '2026-10-16 14:20:00', 'Factura', 'F001-000105', 'Pagado'),     -- 1
(1, 2, 1, '2026-10-17 11:10:00', 'Boleta',  'B001-000240', 'Pagado'),     -- 2
(3, 6, 5, '2026-11-05 10:00:00', 'Factura', 'F001-000011', 'Pagado'),     -- 3
(2, 5, 4, '2026-11-25 16:00:00', 'Factura', 'F001-000032', 'Pagado'),     -- 4
(1, 1, 1, '2026-11-28 10:00:00', 'Factura', 'F001-000118', 'Pagado'),     -- 5
(1, 3, 1, '2026-12-06 09:30:00', 'Factura', 'F001-000121', 'Pendiente'),  -- 6
(2, 4, 4, '2026-12-13 12:00:00', 'Boleta',  'B001-000077', 'Pagado');     -- 7

-- Animal vendido -> estado "Vendido"; lote vendido -> Movimiento_Lote "Venta"
INSERT INTO dbo.Detalle_Venta (id_venta, id_animal, id_lote_animal, id_cosecha, cantidad, precio_unitario) VALUES
(1, NULL, 1,    NULL,   20.00,   40.00),  -- 20 cuyes del lote 1
(2, NULL, NULL, 2,    3000.00,    0.40),  -- 3000 kg de alfalfa
(3, NULL, NULL, 3,    6000.00,    0.35),  -- 6000 kg de avena
(3, NULL, 6,    NULL,    5.00,  380.00),  -- 5 ovinos
(4, NULL, 4,    NULL,   30.00,   38.00),  -- 30 cuyes del lote 4
(5, NULL, 1,    NULL,   25.00,   42.00),  -- 25 cuyes del lote 1
(5, 7,    NULL, NULL,    1.00, 3800.00),  -- toro VAC-007
(6, NULL, NULL, 2,    5000.00,    0.42),  -- alfalfa (venta pendiente de pago)
(6, NULL, NULL, 4,    2000.00,    0.45),
(7, NULL, 4,    NULL,   10.00,   40.00);  -- 10 cuyes del lote 4

-- Movimientos posteriores a las ventas
INSERT INTO dbo.Movimiento_Lote (id_lote_animal, id_trabajador, tipo_movimiento, cantidad, id_corral_destino, fecha_movimiento, motivo) VALUES
(1, 2, 'Traslado', NULL, 3,    '2026-12-01', 'Se junta con el lote de recría'),
(1, 3, 'Descarte', 1,    NULL, '2026-12-12', 'Bajo peso');

-- =============================================================================
-- 10. INCIDENCIAS (una incidencia crítica genera alerta)
-- =============================================================================
INSERT INTO dbo.Tipo_Incidencia (id_empresa, nombre_incidencia, prioridad_sugerida, descripcion) VALUES
(1, 'Falla del sistema de riego',  'Alta',    'Fugas, bombas o válvulas averiadas'),  -- 1
(1, 'Robo o pérdida de animales',  'Crítica', 'Faltante de animales en el conteo'),   -- 2
(1, 'Daño de infraestructura',     'Media',   'Mallas, techos o comederos dañados'),  -- 3
(2, 'Falla de bebederos',          'Media',   'Bebederos obstruidos o con fugas'),    -- 4
(2, 'Ingreso de depredadores',     'Crítica', 'Ratas, perros o zorros en galpones'),  -- 5
(3, 'Corte de agua de riego',      'Alta',    'Turno de riego suspendido');           -- 6

INSERT INTO dbo.Incidencia (id_empresa, id_tipo_incidencia, id_trabajador_reporta, id_trabajador_responsable, id_parcela, id_corral, fecha_reporte, fecha_cierre, prioridad, descripcion, solucion, estado) VALUES
(1, 1, 2, 1, 1,    NULL, '2026-11-03 08:00:00', '2026-11-04 17:00:00', 'Alta',    'Fuga en la línea de goteo de Hectárea 1', 'Reemplazo de 20 m de manguera',  'Cerrada'),
(2, 4, 6, 5, NULL, 6,    '2026-11-15 07:30:00', '2026-11-15 12:00:00', 'Media',   'Bebedero obstruido en la poza',           'Limpieza y cambio de chupón',    'Cerrada'),
(1, 3, 2, 1, NULL, 2,    '2026-12-09 09:00:00', NULL,                  'Media',   'Malla rota en el Galpón Cuyes A',         NULL,                             'En atención'),
(3, 6, 8, 7, 5,    NULL, '2026-12-10 06:00:00', NULL,                  'Alta',    'La junta de usuarios suspendió el turno', NULL,                             'Abierta'),
(2, 5, 6, 5, NULL, 5,    '2026-12-12 05:45:00', NULL,                  'Crítica', 'Ingreso de ratas al Galpón Cuyes 1',      NULL,                             'Abierta');

-- =============================================================================
-- 11. ATENCIÓN DE ALERTAS Y PROCESO DIARIO
-- =============================================================================
-- El administrador marca como atendida la alerta de stock de urea (ya hizo el pedido)
UPDATE dbo.Alerta
SET atendida = 1, fecha_atencion = SYSDATETIME(), id_usuario_atiende = 1
WHERE tabla_origen = 'Insumo'
  AND id_origen = (SELECT id_insumo FROM dbo.Insumo WHERE nombre_insumo = 'Urea Agrícola 46%');

-- Proceso que se programa diariamente (ver 06_programar_reporte_diario.bat)
EXEC dbo.sp_Generar_Alertas_Programadas;
EXEC dbo.sp_Generar_Reporte_Diario;
GO
