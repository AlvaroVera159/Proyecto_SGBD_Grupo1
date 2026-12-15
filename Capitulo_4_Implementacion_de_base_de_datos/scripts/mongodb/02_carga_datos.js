// =============================================================================
// DESCRIPCIÓN: Carga los datos de prueba de las 4 colecciones de AgriTechNoSQL.
//   Los datos corresponden a las mismas 3 empresas, animales, parcelas,
//   ventas, siniestros e incidencias de 03_carga_datos_agritech.sql (SQL Server);
//   el campo id_sql guarda el identificador de la fila de origen cuando existe.
//   La bitácora y las incidencias agregan registros de campo e historial previo
//   que no están en SQL, para que las consultas tengan más casos.
// PRERREQUISITO: 01_creacion_colecciones.js
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// -----------------------------------------------------------------------------
// Funciones de apoyo
// -----------------------------------------------------------------------------
// Fecha u hora de Lima (UTC-5): F("2026-10-10") o F("2026-10-10 09:15")
function F(texto) {
  return texto.length === 10 ? new Date(`${texto}T00:00:00-05:00`)
                             : new Date(`${texto.replace(" ", "T")}:00-05:00`);
}
function redondear(valor, decimales = 2) {
  const factor = Math.pow(10, decimales);
  return Math.round(valor * factor) / factor;
}
// Quita los campos sin valor para no guardarlos como null
function limpiar(doc) {
  Object.keys(doc).forEach(k => { if (doc[k] === undefined) delete doc[k]; });
  return doc;
}
const DIA_MS = 24 * 60 * 60 * 1000;
const HOY = F("2026-12-14");

// -----------------------------------------------------------------------------
// Catálogos copiados de AgriTechDB (referencias extendidas)
// -----------------------------------------------------------------------------
const EMPRESA = {
  1: { id_empresa: 1, nombre: "Fundo AgroProyectados S.A.C.",              ruc: "20601234567" },
  2: { id_empresa: 2, nombre: "Granja San Isidro E.I.R.L.",                ruc: "20609876543" },
  3: { id_empresa: 3, nombre: "Asociación Agropecuaria Valle del Mantaro", ruc: "20612345678" }
};
const TRABAJADOR = {
  1: { nombre: "Carlos Mendoza Quispe",  cargo: "Administrador de Fundo" },
  2: { nombre: "Luis Ramos Ccahuana",    cargo: "Operario Agropecuario" },
  3: { nombre: "Ana Salazar Paredes",    cargo: "Médico Veterinario" },
  4: { nombre: "Rosa Paucar Lima",       cargo: "Operaria Agropecuaria" },
  5: { nombre: "Jorge Huamán Torres",    cargo: "Propietario Criador" },
  6: { nombre: "Pedro Ccori Mamani",     cargo: "Operario de Galpón" },
  7: { nombre: "Marleny Rojas Cóndor",   cargo: "Administradora" },
  8: { nombre: "Wilber Quispe Ñaupari",  cargo: "Operario Agrícola" }
};
const CORRAL = {
  1: { nombre: "Establo Vacunos 1",  tipo: "Establo" },
  2: { nombre: "Galpón Cuyes A",     tipo: "Galpón" },
  3: { nombre: "Galpón Cuyes B",     tipo: "Galpón" },
  4: { nombre: "Establo Terneras",   tipo: "Establo" },
  5: { nombre: "Galpón Cuyes 1",     tipo: "Galpón" },
  6: { nombre: "Poza Reproductores", tipo: "Poza" },
  7: { nombre: "Corral Ovinos",      tipo: "Establo" }
};

// =============================================================================
// 1. historial_animal
// =============================================================================
const animales = [
  { id: 1,  e: 1, codigo: "VAC-001", especie: "Vacuno", raza: "Holstein",    sexo: "M", nac: "2021-03-10", proposito: "Pie de cría",     corral: 1, padre: null,      madre: null },
  { id: 2,  e: 1, codigo: "VAC-002", especie: "Vacuno", raza: "Holstein",    sexo: "F", nac: "2021-05-18", proposito: "Leche",           corral: 1, padre: null,      madre: null },
  { id: 3,  e: 1, codigo: "VAC-003", especie: "Vacuno", raza: "Holstein",    sexo: "F", nac: "2023-06-22", proposito: "Leche",           corral: 1, padre: "VAC-001", madre: "VAC-002" },
  { id: 4,  e: 1, codigo: "VAC-004", especie: "Vacuno", raza: "Brown Swiss", sexo: "M", nac: "2022-09-14", proposito: "Pie de cría",     corral: 1, padre: null,      madre: null },
  { id: 5,  e: 1, codigo: "VAC-005", especie: "Vacuno", raza: "Holstein",    sexo: "F", nac: "2025-08-05", proposito: "Doble propósito", corral: 1, padre: "VAC-004", madre: "VAC-003" },
  { id: 6,  e: 1, codigo: "VAC-006", especie: "Vacuno", raza: "Brown Swiss", sexo: "F", nac: "2022-01-20", proposito: "Leche",           corral: 1, padre: null,      madre: null },
  { id: 7,  e: 1, codigo: "VAC-007", especie: "Vacuno", raza: "Holstein",    sexo: "M", nac: "2024-04-02", proposito: "Carne",           corral: 1, padre: "VAC-001", madre: "VAC-006", estado: "Vendido" },
  { id: 8,  e: 2, codigo: "CUY-001", especie: "Cuy",    raza: "Perú",        sexo: "M", nac: "2025-11-01", proposito: "Pie de cría",     corral: 6, padre: null,      madre: null },
  { id: 9,  e: 2, codigo: "CUY-002", especie: "Cuy",    raza: "Perú",        sexo: "F", nac: "2026-01-10", proposito: "Pie de cría",     corral: 6, padre: null,      madre: null },
  { id: 10, e: 2, codigo: "CUY-003", especie: "Cuy",    raza: "Perú",        sexo: "F", nac: "2026-08-01", proposito: "Pie de cría",     corral: 6, padre: null,      madre: null, lote_origen: "LOTE-CUY-SI-01" },
  { id: 11, e: 2, codigo: "CUY-004", especie: "Cuy",    raza: "Inti",        sexo: "F", nac: "2026-02-05", proposito: "Pie de cría",     corral: 6, padre: null,      madre: null },
  { id: 12, e: 3, codigo: "OV-001",  especie: "Ovino",  raza: "Corriedale",  sexo: "M", nac: "2023-05-01", proposito: "Pie de cría",     corral: 7, padre: null,      madre: null },
  { id: 13, e: 3, codigo: "OV-002",  especie: "Ovino",  raza: "Corriedale",  sexo: "F", nac: "2023-07-11", proposito: "Pie de cría",     corral: 7, padre: null,      madre: null }
];
const animalPorCodigo = {};
animales.forEach(a => { animalPorCodigo[a.codigo] = a; });

// Árbol de ancestros hasta 3 generaciones (padres, abuelos y bisabuelos)
function ancestros(animal, generacion = 1, linea = null) {
  const lista = [];
  [["padre", animal.padre], ["madre", animal.madre]].forEach(([rol, codigo]) => {
    if (!codigo) return;
    const p = animalPorCodigo[codigo];
    const macho = p.sexo === "M";
    const lado = generacion === 1 ? (rol === "padre" ? "paterno" : "materno") : linea;
    const nombres = { 1: ["Padre", "Madre"], 2: ["Abuelo", "Abuela"], 3: ["Bisabuelo", "Bisabuela"] };
    const base = nombres[generacion][macho ? 0 : 1];
    const parentesco = generacion === 1 ? base : `${base} ${macho ? lado : lado.replace(/o$/, "a")}`;
    lista.push({ codigo, parentesco, generacion, sexo: p.sexo, raza: p.raza });
    if (generacion < 3) lista.push(...ancestros(p, generacion + 1, lado));
  });
  return lista;
}

// Valores calculados a partir de los pesajes
function resumenPeso(pesajes) {
  if (pesajes.length < 2) return undefined;
  const inicio = pesajes[0], fin = pesajes[pesajes.length - 1];
  const dias = Math.round((fin.fecha - inicio.fecha) / DIA_MS);
  const ganancia = fin.peso_kg - inicio.peso_kg;
  return {
    peso_inicial_kg: inicio.peso_kg,
    peso_actual_kg: fin.peso_kg,
    ganancia_total_kg: redondear(ganancia, 3),
    dias,
    ganancia_diaria_kg: redondear(ganancia / dias, 4)
  };
}
function pesaje(fecha, peso_kg, observaciones, cantidad_pesada) {
  return limpiar({ fecha: F(fecha), peso_kg, cantidad_pesada, observaciones });
}

// Pesajes, eventos sanitarios, reproducción e historial de cada animal
const detalleAnimal = {
  "VAC-001": {
    reproduccion: [
      { rol: "Padre", pareja: "VAC-005", fecha_empadre: F("2026-12-01"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-09-10"), alerta_consanguinidad: true }
    ]
  },
  "VAC-002": {
    reproduccion: [
      { rol: "Madre", pareja: "VAC-004", fecha_empadre: F("2026-03-10"), tipo_empadre: "Inseminación artificial",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-12-18"), alerta_consanguinidad: false }
    ]
  },
  "VAC-003": {
    pesajes: [
      pesaje("2026-08-01", 485.0, "Buen estado corporal"),
      pesaje("2026-09-01", 498.5, "Incremento esperado"),
      pesaje("2026-10-01", 505.0),
      pesaje("2026-11-01", 512.0)
    ],
    eventos_sanitarios: [
      { fecha: F("2026-10-10 09:15"), tipo: "Diagnóstico", enfermedad: "Mastitis Bovina", resultado: "Positivo",
        responsable: TRABAJADOR[3].nombre, observaciones: "California Mastitis Test positiva en cuarto posterior" },
      { fecha: F("2026-10-10 10:00"), tipo: "Tratamiento", enfermedad: "Mastitis Bovina", tipo_tratamiento: "Curativo",
        medicamentos: [{ insumo: "Cefalexina Intramamaria", dosis: 6, unidad: "jeringa" }],
        responsable: TRABAJADOR[3].nombre, observaciones: "Antibiótico intramamario por 3 días" }
    ],
    reproduccion: [
      { rol: "Madre", pareja: "VAC-004", fecha_empadre: F("2024-10-28"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2025-08-07"), alerta_consanguinidad: false,
        parto: { fecha: F("2025-08-05"), crias_vivas: 1, crias_muertas: 0, peso_camada_kg: 38.5, destino: "VAC-005" } }
    ]
  },
  "VAC-004": {
    reproduccion: [
      { rol: "Padre", pareja: "VAC-003", fecha_empadre: F("2024-10-28"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2025-08-07"), alerta_consanguinidad: false },
      { rol: "Padre", pareja: "VAC-002", fecha_empadre: F("2026-03-10"), tipo_empadre: "Inseminación artificial",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-12-18"), alerta_consanguinidad: false },
      { rol: "Padre", pareja: "VAC-006", fecha_empadre: F("2026-04-15"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-23"), alerta_consanguinidad: false }
    ]
  },
  "VAC-005": {
    pesajes: [
      pesaje("2026-08-01", 210.0, "Crecimiento óptimo"),
      pesaje("2026-09-01", 238.0, "Ganancia de 28 kg en 30 días"),
      pesaje("2026-10-01", 262.0),
      pesaje("2026-11-01", 285.0),
      pesaje("2026-12-01", 306.0)
    ],
    eventos_sanitarios: [
      { fecha: F("2026-09-10 09:00"), tipo: "Tratamiento", enfermedad: null, tipo_tratamiento: "Desparasitación",
        responsable: TRABAJADOR[3].nombre, observaciones: "Desparasitación interna de rutina" },
      { fecha: F("2026-12-02 07:30"), tipo: "Diagnóstico", enfermedad: "Fiebre de leche", resultado: "Negativo",
        responsable: TRABAJADOR[3].nombre, observaciones: "Descartado tras análisis de calcio" }
    ],
    reproduccion: [
      { rol: "Madre", pareja: "VAC-001", fecha_empadre: F("2026-12-01"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-09-10"), alerta_consanguinidad: true }
    ],
    historial_ubicacion: [
      { fecha: F("2026-08-05"), campo: "corral", valor_anterior: "Establo Terneras", valor_nuevo: "Establo Vacunos 1" }
    ]
  },
  "VAC-006": {
    reproduccion: [
      { rol: "Madre", pareja: "VAC-004", fecha_empadre: F("2026-04-15"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-23"), alerta_consanguinidad: false }
    ]
  },
  "VAC-007": {
    pesajes: [
      pesaje("2026-10-01", 410.0),
      pesaje("2026-11-01", 432.0, "Listo para venta")
    ],
    historial_ubicacion: [
      { fecha: F("2026-11-28"), campo: "estado", valor_anterior: "Vivo", valor_nuevo: "Vendido" }
    ]
  },
  "CUY-001": {
    reproduccion: [
      { rol: "Padre", pareja: "CUY-002", fecha_empadre: F("2026-09-05"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-11-12"), alerta_consanguinidad: false },
      { rol: "Padre", pareja: "CUY-004", fecha_empadre: F("2026-09-08"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-11-15"), alerta_consanguinidad: false },
      { rol: "Padre", pareja: "CUY-003", fecha_empadre: F("2026-10-25"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-01"), alerta_consanguinidad: false }
    ]
  },
  "CUY-002": {
    reproduccion: [
      { rol: "Madre", pareja: "CUY-001", fecha_empadre: F("2026-09-05"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-11-12"), alerta_consanguinidad: false,
        parto: { fecha: F("2026-11-11"), crias_vivas: 3, crias_muertas: 1, peso_camada_kg: 0.45, destino: "LOTE-CUY-SI-02" } }
    ]
  },
  "CUY-003": {
    reproduccion: [
      { rol: "Madre", pareja: "CUY-001", fecha_empadre: F("2026-10-25"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-01"), alerta_consanguinidad: false }
    ],
    historial_ubicacion: [
      { fecha: F("2026-10-20"), campo: "corral", valor_anterior: "Galpón Cuyes 1", valor_nuevo: "Poza Reproductores" }
    ]
  },
  "CUY-004": {
    reproduccion: [
      { rol: "Madre", pareja: "CUY-001", fecha_empadre: F("2026-09-08"), tipo_empadre: "Monta natural",
        estado_gestacion: "Confirmada", fecha_parto_esperada: F("2026-11-15"), alerta_consanguinidad: false,
        parto: { fecha: F("2026-11-16"), crias_vivas: 4, crias_muertas: 0, peso_camada_kg: 0.58, destino: "LOTE-CUY-SI-02" } }
    ]
  },
  "OV-001": {
    reproduccion: [
      { rol: "Padre", pareja: "OV-002", fecha_empadre: F("2026-08-20"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-17"), alerta_consanguinidad: false }
    ]
  },
  "OV-002": {
    eventos_sanitarios: [
      { fecha: F("2026-12-05 11:00"), tipo: "Diagnóstico", enfermedad: "Fasciolasis", resultado: "Sospechoso",
        responsable: TRABAJADOR[7].nombre, observaciones: "Edema leve, se envía muestra de heces" }
    ],
    reproduccion: [
      { rol: "Madre", pareja: "OV-001", fecha_empadre: F("2026-08-20"), tipo_empadre: "Monta natural",
        estado_gestacion: "Pendiente", fecha_parto_esperada: F("2027-01-17"), alerta_consanguinidad: false }
    ]
  }
};

const docsAnimales = animales.map(a => {
  const d = detalleAnimal[a.codigo] || {};
  const pesajes = d.pesajes || [];
  return limpiar({
    version_esquema: 1,
    id_sql: a.id,
    id_empresa: a.e,
    empresa: { id_empresa: EMPRESA[a.e].id_empresa, nombre: EMPRESA[a.e].nombre },
    tipo_registro: "Animal",
    codigo: a.codigo,
    especie: a.especie,
    raza: a.raza,
    sexo: a.sexo,
    fecha_nacimiento: F(a.nac),
    proposito: a.proposito,
    estado: a.estado || "Vivo",
    corral_actual: CORRAL[a.corral],
    lote_origen: a.lote_origen,
    genealogia: { padre: a.padre, madre: a.madre, ancestros: ancestros(a) },
    pesajes,
    resumen_peso: resumenPeso(pesajes),
    eventos_sanitarios: d.eventos_sanitarios || [],
    reproduccion: d.reproduccion || [],
    historial_ubicacion: d.historial_ubicacion || [],
    ultima_actualizacion: HOY
  });
});

// Lotes: el historial sanitario y los pesajes son del lote completo
const lotes = [
  {
    id: 1, e: 1, codigo: "LOTE-CUY-2026-01", especie: "Cuy", raza: "Perú", sexo: "Mixto", proposito: "Engorde",
    corral: 3, etapa: "Engorde", creacion: "2026-07-01", inicial: 60,
    movimientos: [
      { fecha: F("2026-08-20"), tipo: "Muerte",   cantidad: 2,  motivo: "Diarrea neonatal" },
      { fecha: F("2026-10-16"), tipo: "Venta",    cantidad: 20, motivo: "Factura F001-000105" },
      { fecha: F("2026-11-07"), tipo: "Muerte",   cantidad: 3,  motivo: "Salmonelosis" },
      { fecha: F("2026-11-28"), tipo: "Venta",    cantidad: 25, motivo: "Factura F001-000118" },
      { fecha: F("2026-12-01"), tipo: "Traslado",               motivo: "Se junta con el lote de recría en Galpón Cuyes B" },
      { fecha: F("2026-12-12"), tipo: "Descarte", cantidad: 1,  motivo: "Bajo peso" }
    ],
    pesajes: [
      pesaje("2026-08-15", 0.62, "Promedio de una muestra de 10 cuyes", 10),
      pesaje("2026-09-15", 0.83, undefined, 10),
      pesaje("2026-10-15", 1.03, "Listos para comercialización", 10)
    ],
    eventos_sanitarios: [
      { fecha: F("2026-11-05 08:40"), tipo: "Diagnóstico", enfermedad: "Salmonelosis", resultado: "Positivo",
        cantidad_animales: 6, responsable: TRABAJADOR[3].nombre, observaciones: "Brote: 6 cuyes con diarrea y decaimiento" },
      { fecha: F("2026-11-05 11:00"), tipo: "Tratamiento", enfermedad: "Salmonelosis", tipo_tratamiento: "Curativo",
        cantidad_animales: 6, medicamentos: [{ insumo: "Enrofloxacina 10%", dosis: 30, unidad: "ml" }],
        responsable: TRABAJADOR[3].nombre, observaciones: "Antibiótico en agua a los afectados" },
      { fecha: F("2026-11-06 08:30"), tipo: "Tratamiento", enfermedad: "Salmonelosis", tipo_tratamiento: "Preventivo",
        cantidad_animales: 32, medicamentos: [{ insumo: "Enrofloxacina 10%", dosis: 90, unidad: "ml" }],
        responsable: TRABAJADOR[3].nombre, observaciones: "Antibiótico preventivo al resto del lote" }
    ],
    historial_ubicacion: [
      { fecha: F("2026-12-01"), campo: "corral", valor_anterior: "Galpón Cuyes A", valor_nuevo: "Galpón Cuyes B" }
    ]
  },
  {
    id: 2, e: 1, codigo: "LOTE-CUY-2026-02", especie: "Cuy", raza: "Andina", sexo: "Hembra", proposito: "Pie de cría",
    corral: 3, etapa: "Reposición", creacion: "2026-09-01", inicial: 40,
    movimientos: [
      { fecha: F("2026-11-12"), tipo: "Traslado", motivo: "Reordenamiento de galpones" }
    ],
    historial_ubicacion: [
      { fecha: F("2026-11-12"), campo: "corral", valor_anterior: "Galpón Cuyes A", valor_nuevo: "Galpón Cuyes B" }
    ]
  },
  {
    id: 3, e: 1, codigo: "LOTE-CUY-2026-03", especie: "Cuy", raza: "Perú", sexo: "Mixto", proposito: "Engorde",
    corral: 3, etapa: "Recría", creacion: "2026-11-10", inicial: 35,
    movimientos: [
      { fecha: F("2026-11-24"), tipo: "Muerte", cantidad: 4, motivo: "Siniestro: helada (muerte de crías por frío)" }
    ],
    pesajes: [ pesaje("2026-12-01", 0.32, undefined, 8) ]
  },
  {
    id: 4, e: 2, codigo: "LOTE-CUY-SI-01", especie: "Cuy", raza: "Perú", sexo: "Mixto", proposito: "Carne",
    corral: 5, etapa: "Engorde", creacion: "2026-08-15", inicial: 80,
    movimientos: [
      { fecha: F("2026-10-20"), tipo: "Saca a reproductor", cantidad: 1,  motivo: "Seleccionada como reproductora CUY-003" },
      { fecha: F("2026-11-21"), tipo: "Muerte",             cantidad: 2,  motivo: "Sarna complicada" },
      { fecha: F("2026-11-25"), tipo: "Venta",              cantidad: 30, motivo: "Factura F001-000032" },
      { fecha: F("2026-12-13"), tipo: "Venta",              cantidad: 10, motivo: "Boleta B001-000077" }
    ],
    pesajes: [
      pesaje("2026-09-15", 0.55, undefined, 12),
      pesaje("2026-10-15", 0.80, undefined, 12),
      pesaje("2026-11-15", 1.02, undefined, 12)
    ],
    eventos_sanitarios: [
      { fecha: F("2026-11-20 10:00"), tipo: "Diagnóstico", enfermedad: "Sarna", resultado: "Positivo",
        cantidad_animales: 10, responsable: TRABAJADOR[5].nombre, observaciones: "Sarna en 10 cuyes del lote" },
      { fecha: F("2026-11-20 12:00"), tipo: "Tratamiento", enfermedad: "Sarna", tipo_tratamiento: "Curativo",
        cantidad_animales: 10, medicamentos: [{ insumo: "Ivermectina 1%", dosis: 20, unidad: "ml" }],
        responsable: TRABAJADOR[5].nombre, observaciones: "Ivermectina subcutánea, 2 ml por cuy" }
    ]
  },
  {
    id: 5, e: 2, codigo: "LOTE-CUY-SI-02", especie: "Cuy", raza: "Inti", sexo: "Mixto", proposito: "Engorde",
    corral: 5, etapa: "Recría", creacion: "2026-11-20", inicial: 7,
    movimientos: [],
    observaciones: "Crías de los partos de CUY-002 y CUY-004"
  },
  {
    id: 6, e: 3, codigo: "LOTE-OV-2026-01", especie: "Ovino", raza: "Corriedale", sexo: "Mixto", proposito: "Carne",
    corral: 7, etapa: "Engorde", creacion: "2026-05-10", inicial: 25,
    movimientos: [
      { fecha: F("2026-11-05"), tipo: "Venta",  cantidad: 5, motivo: "Factura F001-000011" },
      { fecha: F("2026-12-08"), tipo: "Muerte", cantidad: 2, motivo: "Siniestro: helada (muerte de 2 corderos)" }
    ],
    pesajes: [
      pesaje("2026-10-01", 28.50, undefined, 5),
      pesaje("2026-11-01", 31.20, undefined, 5)
    ],
    eventos_sanitarios: [
      { fecha: F("2026-10-05 08:00"), tipo: "Tratamiento", enfermedad: null, tipo_tratamiento: "Vitaminización",
        cantidad_animales: 25, medicamentos: [{ insumo: "Complejo vitamínico ADE", dosis: 125, unidad: "ml" }],
        responsable: TRABAJADOR[7].nombre, observaciones: "Complejo vitamínico ADE a todo el lote" }
    ]
  }
];

const docsLotes = lotes.map(l => {
  const salidas = l.movimientos.reduce((s, m) => s + (m.cantidad || 0), 0);
  const actual = l.inicial - salidas;
  const pesajes = l.pesajes || [];
  return limpiar({
    version_esquema: 1,
    id_sql: l.id,
    id_empresa: l.e,
    empresa: { id_empresa: EMPRESA[l.e].id_empresa, nombre: EMPRESA[l.e].nombre },
    tipo_registro: "Lote",
    codigo: l.codigo,
    especie: l.especie,
    raza: l.raza,
    sexo: l.sexo,
    proposito: l.proposito,
    estado: actual > 0 ? "Activo" : "Cerrado",
    corral_actual: CORRAL[l.corral],
    lote: {
      etapa: l.etapa,
      fecha_creacion: F(l.creacion),
      cantidad_inicial: l.inicial,
      cantidad_actual: actual,
      movimientos: l.movimientos.map(limpiar)
    },
    pesajes,
    resumen_peso: resumenPeso(pesajes),
    eventos_sanitarios: l.eventos_sanitarios || [],
    historial_ubicacion: l.historial_ubicacion || [],
    observaciones: l.observaciones,
    ultima_actualizacion: HOY
  });
});

db.historial_animal.insertMany([...docsAnimales, ...docsLotes]);
print(`historial_animal: ${db.historial_animal.countDocuments()} documentos`);

// =============================================================================
// 2. bitacora_campo
// =============================================================================
const PARCELA = {
  1: { id_sql: 1, nombre: "Hectárea 1",        hectareas: 1.00, ubicacion: "Sector Norte del Fundo" },
  2: { id_sql: 2, nombre: "Hectárea 2",        hectareas: 1.00, ubicacion: "Sector Sur del Fundo" },
  3: { id_sql: 3, nombre: "Hectárea 3",        hectareas: 1.50, ubicacion: "Sector Este del Fundo" },
  4: { id_sql: 4, nombre: "Hectárea 1",        hectareas: 1.50, ubicacion: "Zona Alta" },
  5: { id_sql: 5, nombre: "Parcela Mantaro A", hectareas: 2.00, ubicacion: "Anexo Pilcomayo" },
  6: { id_sql: 6, nombre: "Parcela Mantaro B", hectareas: 1.20, ubicacion: "Anexo Sicaya" }
};
const EMPRESA_PARCELA = { 1: 1, 2: 1, 3: 1, 4: 2, 5: 3, 6: 3 };
const CICLO = {
  1: { id_sql: 1, cultivo: "Maíz Chala",      fecha_inicio: F("2026-06-01") },
  2: { id_sql: 2, cultivo: "Alfalfa",         fecha_inicio: F("2026-08-15") },
  3: { id_sql: 3, cultivo: "Maíz Chala",      fecha_inicio: F("2026-10-01") },
  4: { id_sql: 4, cultivo: "Alfalfa",         fecha_inicio: F("2026-10-20") },
  5: { id_sql: 5, cultivo: "Alfalfa",         fecha_inicio: F("2026-09-01") },
  6: { id_sql: 6, cultivo: "Papa Yungay",     fecha_inicio: F("2026-08-01") },
  7: { id_sql: 7, cultivo: "Avena Forrajera", fecha_inicio: F("2026-07-01") }
};
const ciclo = (id, estado) => Object.assign({}, CICLO[id], { estado });
const clima = (temp_min_c, temp_max_c, humedad_relativa_pct, precipitacion_mm, viento_kmh, fuente = "Estación propia") =>
  ({ temp_min_c, temp_max_c, humedad_relativa_pct, precipitacion_mm, viento_kmh, fuente });
function foto(e, fecha, hora, archivo, descripcion, etiquetas) {
  return { ruta: `bitacora/E${e}/${fecha}/${archivo}.jpg`, descripcion, tomada_en: F(`${fecha} ${hora}`), etiquetas };
}
function registro(parcela, fecha, tipo_registro, trabajador, datos) {
  const e = EMPRESA_PARCELA[parcela];
  return limpiar(Object.assign({
    version_esquema: 1,
    id_empresa: e,
    empresa: { id_empresa: EMPRESA[e].id_empresa, nombre: EMPRESA[e].nombre },
    parcela: PARCELA[parcela],
    fecha: F(fecha),
    tipo_registro,
    registrado_por: TRABAJADOR[trabajador],
    fotos: []
  }, datos));
}

db.bitacora_campo.insertMany([
  registro(5, "2026-08-01", "Labor", 8, {
    ciclo: ciclo(6, "En curso"), clima: clima(-1.5, 18.0, 45, 0, 8),
    labores: [{ labor: "Siembra", horas: 8, detalle: "Siembra de 1600 kg de semilla Papa Yungay (800 kg/ha)" },
              { labor: "Fertilización", horas: 2, detalle: "8 sacos de Fosfato Diamónico de fondo" }],
    observaciones: "Siembra de papa en surcos a 0.90 m; suelo con buena humedad",
    fotos: [foto(3, "2026-08-01", "10:30", "siembra_papa_01", "Surcos listos para la siembra", ["siembra", "papa"])],
    etiquetas: ["siembra"]
  }),
  registro(5, "2026-08-03", "Labor", 8, {
    ciclo: ciclo(6, "En curso"), clima: clima(-2.0, 17.5, 40, 0, 10),
    labores: [{ labor: "Riego Parcela", horas: 5 }],
    observaciones: "Riego de papa recién sembrada; helada matinal sin daño porque el cultivo no ha emergido",
    etiquetas: ["riego"]
  }),
  registro(1, "2026-09-18", "Cosecha", 2, {
    ciclo: ciclo(1, "Finalizado"), clima: clima(14.5, 21.0, 82, 0, 12),
    cosecha: { cantidad: 42000, unidad: "kg", calidad: "Primera" },
    labores: [{ labor: "Cosecha", horas: 9, detalle: "Corte y picado de maíz chala" }],
    observaciones: "Cosecha de maíz chala: 42 t de forraje de primera",
    fotos: [foto(1, "2026-09-18", "09:00", "cosecha_maiz_01", "Corte de maíz chala", ["cosecha", "maíz"]),
            foto(1, "2026-09-18", "15:00", "cosecha_maiz_02", "Forraje picado para ensilado", ["cosecha", "ensilado"])],
    etiquetas: ["cosecha"]
  }),
  registro(1, "2026-10-01", "Labor", 2, {
    ciclo: ciclo(3, "En curso"), clima: clima(15.0, 22.5, 80, 0, 10),
    labores: [{ labor: "Siembra", horas: 6, detalle: "Siembra mecanizada, 30 kg/ha de semilla híbrida" }],
    lecturas: [{ variable: "humedad_suelo", valor: 24, unidad: "%" },
               { variable: "ph_suelo", valor: 7.2, unidad: "pH" },
               { variable: "temperatura_suelo", valor: 18.5, unidad: "°C" }],
    observaciones: "Inicio del segundo ciclo de maíz chala",
    etiquetas: ["siembra"]
  }),
  registro(2, "2026-10-14", "Cosecha", 4, {
    ciclo: ciclo(2, "Finalizado"), clima: clima(15.5, 23.0, 78, 0, 9),
    cosecha: { cantidad: 18500, unidad: "kg", calidad: "Primera" },
    observaciones: "Corte de alfalfa en floración del 10 %",
    fotos: [foto(1, "2026-10-14", "08:30", "corte_alfalfa_01", "Alfalfa lista para el corte", ["cosecha", "alfalfa"])],
    etiquetas: ["cosecha"]
  }),
  registro(1, "2026-10-15", "Labor", 2, {
    ciclo: ciclo(3, "En curso"), clima: clima(15.0, 23.5, 79, 0, 11),
    labores: [{ labor: "Riego Parcela", horas: 3.5, detalle: "Riego completo en Hectárea 1" }],
    lecturas: [{ variable: "humedad_suelo", valor: 31, unidad: "%" },
               { variable: "altura_planta", valor: 12, unidad: "cm" }],
    observaciones: "Emergencia uniforme del maíz",
    etiquetas: ["riego"]
  }),
  registro(4, "2026-10-15", "Siniestro", 6, {
    ciclo: ciclo(5, "En curso"), clima: clima(11.0, 27.0, 35, 0, 15, "SENAMHI"),
    siniestro: { id_evento_sql: 1, id_afectacion_sql: 1, tipo: "Sequía", categoria: "Climático", severidad: "Leve",
                 porcentaje_dano: 15, perdida_estimada: 300 },
    lecturas: [{ variable: "humedad_suelo", valor: 9, unidad: "%" }],
    observaciones: "Falta de agua del canal; menor rebrote de la alfalfa por falta de riego",
    fotos: [foto(2, "2026-10-15", "11:00", "sequia_suelo_01", "Suelo agrietado entre surcos", ["sequía", "suelo"]),
            foto(2, "2026-10-15", "11:05", "sequia_alfalfa_02", "Alfalfa con rebrote débil", ["sequía", "alfalfa"])],
    etiquetas: ["siniestro", "sequía"]
  }),
  registro(6, "2026-10-30", "Cosecha", 8, {
    ciclo: ciclo(7, "Finalizado"), clima: clima(3.5, 19.0, 50, 2.5, 12),
    cosecha: { cantidad: 9500, unidad: "kg", calidad: "Segunda" },
    labores: [{ labor: "Cosecha", horas: 8, detalle: "Cosecha de avena forrajera" }],
    observaciones: "Cosecha de avena; calidad segunda por el acame en la parte baja",
    fotos: [foto(3, "2026-10-30", "12:00", "cosecha_avena_01", "Avena cortada en parvas", ["cosecha", "avena"])],
    etiquetas: ["cosecha"]
  }),
  registro(2, "2026-11-05", "Labor", 2, {
    ciclo: ciclo(4, "En curso"), clima: clima(14.0, 22.0, 81, 0, 10),
    labores: [{ labor: "Riego Parcela", horas: 4, detalle: "Riego de alfalfa en Hectárea 2" }],
    observaciones: "Alfalfa en rebrote vigoroso",
    etiquetas: ["riego"]
  }),
  registro(3, "2026-11-10", "Monitoreo", 1, {
    ciclo: null, clima: clima(13.5, 22.5, 80, 0, 9),
    lecturas: [{ variable: "ph_suelo", valor: 7.4, unidad: "pH" },
               { variable: "materia_organica", valor: 1.8, unidad: "%" },
               { variable: "conductividad_electrica", valor: 1.1, unidad: "dS/m" }],
    observaciones: "Parcela en descanso; muestreo de suelo para el plan de siembra 2027",
    etiquetas: ["suelo", "análisis"]
  }),
  registro(2, "2026-11-22", "Monitoreo", 2, {
    ciclo: ciclo(4, "En curso"), clima: clima(-2.0, 16.0, 88, 0, 4),
    observaciones: "Helada nocturna; escarcha sobre las hojas de alfalfa al amanecer",
    fotos: [foto(1, "2026-11-22", "06:10", "helada_h2_01", "Escarcha sobre la alfalfa", ["helada", "alfalfa"]),
            foto(1, "2026-11-22", "06:15", "helada_h2_02", "Termómetro de campo en -2 °C", ["helada", "temperatura"])],
    etiquetas: ["helada"]
  }),
  registro(2, "2026-11-23", "Siniestro", 2, {
    ciclo: ciclo(4, "En curso"), clima: clima(-2.3, 15.5, 90, 0, 3),
    siniestro: { id_evento_sql: 2, id_afectacion_sql: 2, tipo: "Helada", categoria: "Climático", severidad: "Moderada",
                 porcentaje_dano: 40, cantidad_perdida: 2000, unidad: "kg", perdida_estimada: 800 },
    observaciones: "Evaluación de daño: hojas quemadas en el 40 % de la alfalfa",
    fotos: [foto(1, "2026-11-23", "07:00", "helada_h2_03", "Hojas quemadas por la helada", ["helada", "daño"]),
            foto(1, "2026-11-23", "07:05", "helada_h2_04", "Comparación de planta sana y dañada", ["helada", "daño"]),
            foto(1, "2026-11-23", "07:10", "helada_h2_05", "Vista general de la parcela", ["helada"])],
    etiquetas: ["siniestro", "helada"]
  }),
  registro(1, "2026-11-23", "Monitoreo", 2, {
    ciclo: ciclo(3, "En curso"), clima: clima(-1.8, 15.0, 89, 0, 3),
    lecturas: [{ variable: "altura_planta", valor: 65, unidad: "cm" }],
    observaciones: "Helada leve en el maíz; sin daño visible en las hojas",
    fotos: [foto(1, "2026-11-23", "07:30", "helada_h1_01", "Maíz con escarcha sin quemaduras", ["helada", "maíz"])],
    etiquetas: ["helada"]
  }),
  registro(3, "2026-11-24", "Monitoreo", 1, {
    ciclo: null, clima: clima(-1.5, 16.5, 86, 0, 5),
    observaciones: "Tercera noche de helada; parcela sin cultivo, no hay daños",
    etiquetas: ["helada"]
  }),
  registro(1, "2026-11-29", "Siniestro", 2, {
    ciclo: ciclo(3, "En curso"), clima: clima(14.0, 24.0, 76, 0, 8),
    siniestro: { id_evento_sql: 3, id_afectacion_sql: 4, tipo: "Plaga de insectos", categoria: "Biológico",
                 severidad: "Moderada", porcentaje_dano: 25, perdida_estimada: 1500 },
    lecturas: [{ variable: "plantas_con_larvas", valor: 25, unidad: "%" },
               { variable: "altura_planta", valor: 80, unidad: "cm" }],
    observaciones: "Gusano cogollero en el maíz chala; daño en cogollos de 1/4 del área",
    fotos: [foto(1, "2026-11-29", "09:00", "plaga_cogollero_01", "Larva de gusano cogollero en el cogollo", ["plaga", "maíz"]),
            foto(1, "2026-11-29", "09:10", "plaga_cogollero_02", "Hojas perforadas", ["plaga", "daño"]),
            foto(1, "2026-11-29", "09:20", "plaga_cogollero_03", "Foco de infestación en el borde norte", ["plaga"])],
    etiquetas: ["siniestro", "plaga"]
  }),
  registro(2, "2026-12-02", "Labor", 2, {
    ciclo: ciclo(4, "En curso"), clima: clima(13.0, 23.0, 80, 0, 9),
    labores: [{ labor: "Riego Parcela", horas: 3.5, detalle: "Riego posterior a la helada" }],
    observaciones: "La alfalfa rebrota después de la helada",
    etiquetas: ["riego"]
  }),
  registro(4, "2026-12-03", "Siniestro", 6, {
    ciclo: ciclo(5, "En curso"), clima: clima(7.5, 18.0, 85, 12.0, 25, "Observación"),
    siniestro: { id_evento_sql: null, id_afectacion_sql: null, tipo: "Granizada", categoria: "Climático",
                 severidad: "Leve", porcentaje_dano: 10, perdida_estimada: 150 },
    observaciones: "Granizada de 15 minutos por la tarde; hojas perforadas en parte de la alfalfa. No se registró como siniestro formal",
    fotos: [foto(2, "2026-12-03", "16:30", "granizo_alfalfa_01", "Granizo acumulado entre las plantas", ["granizo", "alfalfa"])],
    etiquetas: ["granizo"]
  }),
  registro(2, "2026-12-05", "Cosecha", 4, {
    ciclo: ciclo(4, "En curso"), clima: clima(14.5, 24.0, 77, 0, 10),
    cosecha: { cantidad: 6000, unidad: "kg", calidad: "Primera" },
    observaciones: "Corte de alfalfa; buena recuperación después de la helada",
    etiquetas: ["cosecha"]
  }),
  registro(5, "2026-12-08", "Siniestro", 8, {
    ciclo: ciclo(6, "Siniestrado"), clima: clima(-5.0, 15.0, 30, 0, 6, "SENAMHI"),
    siniestro: { id_evento_sql: 4, id_afectacion_sql: 5, tipo: "Helada", categoria: "Climático", severidad: "Grave",
                 porcentaje_dano: 100, cantidad_perdida: 12000, unidad: "kg", perdida_estimada: 18000 },
    observaciones: "Helada de -5 °C; follaje de la papa completamente quemado, pérdida total del cultivo",
    fotos: [foto(3, "2026-12-08", "06:30", "helada_papa_01", "Follaje de papa quemado", ["helada", "papa", "daño"]),
            foto(3, "2026-12-08", "06:40", "helada_papa_02", "Escarcha sobre los surcos", ["helada", "papa"]),
            foto(3, "2026-12-08", "07:00", "helada_papa_03", "Vista general de la parcela siniestrada", ["helada", "daño"]),
            foto(3, "2026-12-08", "07:15", "helada_papa_04", "Termómetro en -5 °C", ["helada", "temperatura"])],
    etiquetas: ["siniestro", "helada"]
  }),
  registro(6, "2026-12-08", "Siniestro", 7, {
    ciclo: null, clima: clima(-4.6, 15.5, 32, 0, 6, "SENAMHI"),
    siniestro: { id_evento_sql: 4, id_afectacion_sql: null, tipo: "Helada", categoria: "Climático", severidad: "Grave",
                 porcentaje_dano: 30, perdida_estimada: 450 },
    observaciones: "La misma helada quemó el rebrote de avena que se usaba como pasto de los ovinos",
    fotos: [foto(3, "2026-12-08", "08:00", "helada_avena_01", "Rebrote de avena quemado", ["helada", "avena"]),
            foto(3, "2026-12-08", "08:10", "helada_avena_02", "Ovinos sin pasto verde", ["helada", "ovinos"])],
    etiquetas: ["siniestro", "helada"]
  }),
  registro(5, "2026-12-09", "Labor", 8, {
    ciclo: ciclo(6, "Siniestrado"), clima: clima(-3.1, 16.0, 35, 0, 7, "SENAMHI"),
    labores: [{ labor: "Riego Parcela", horas: 4, detalle: "Riego de auxilio después de la helada" }],
    observaciones: "Riego de auxilio para intentar salvar tubérculos pequeños",
    fotos: [foto(3, "2026-12-09", "09:00", "riego_auxilio_01", "Riego por gravedad tras la helada", ["riego", "helada"])],
    etiquetas: ["riego", "helada"]
  }),
  registro(5, "2026-12-10", "Monitoreo", 8, {
    ciclo: ciclo(6, "Siniestrado"), clima: clima(2.0, 18.5, 38, 0, 9, "SENAMHI"),
    observaciones: "La junta de usuarios suspendió el turno de riego; ver incidencia INC-E3-0002",
    etiquetas: ["agua"]
  }),
  registro(1, "2026-12-12", "Monitoreo", 2, {
    ciclo: ciclo(3, "En curso"), clima: clima(15.5, 25.0, 74, 0, 8),
    lecturas: [{ variable: "plantas_con_larvas", valor: 8, unidad: "%" },
               { variable: "altura_planta", valor: 110, unidad: "cm" }],
    observaciones: "Seguimiento de la plaga: la infestación bajó al 8 % después del control",
    fotos: [foto(1, "2026-12-12", "10:00", "seguimiento_plaga_01", "Cogollos recuperados", ["plaga", "seguimiento"])],
    etiquetas: ["plaga", "seguimiento"]
  }),
  registro(4, "2026-12-13", "Monitoreo", 6, {
    ciclo: ciclo(5, "En curso"), clima: clima(6.0, 20.0, 70, 3.0, 12),
    lecturas: [{ variable: "humedad_suelo", valor: 27, unidad: "%" }],
    observaciones: "Alfalfa recuperándose de la granizada; lista para corte la próxima semana",
    etiquetas: ["seguimiento"]
  })
]);
print(`bitacora_campo: ${db.bitacora_campo.countDocuments()} documentos`);

// =============================================================================
// 3. incidencias
// =============================================================================
const TIPO_INCIDENCIA = {
  1: { nombre: "Falla del sistema de riego", prioridad_sugerida: "Alta" },
  2: { nombre: "Robo o pérdida de animales", prioridad_sugerida: "Crítica" },
  3: { nombre: "Daño de infraestructura",    prioridad_sugerida: "Media" },
  4: { nombre: "Falla de bebederos",         prioridad_sugerida: "Media" },
  5: { nombre: "Ingreso de depredadores",    prioridad_sugerida: "Crítica" },
  6: { nombre: "Corte de agua de riego",     prioridad_sugerida: "Alta" }
};
const com = (trabajador, fecha, texto, adjuntos) =>
  limpiar({ autor: TRABAJADOR[trabajador].nombre, fecha: F(fecha), texto, adjuntos });

function incidencia(i) {
  const reporte = F(i.reporte);
  const cierre = i.cierre ? F(i.cierre) : undefined;
  const historial = [{ estado: "Abierta", fecha: reporte, por: TRABAJADOR[i.reporta].nombre }];
  if (i.atencion) historial.push({ estado: "En atención", fecha: F(i.atencion), por: TRABAJADOR[i.responsable].nombre });
  if (cierre)     historial.push({ estado: "Cerrada", fecha: cierre, por: TRABAJADOR[i.responsable].nombre });
  return limpiar({
    version_esquema: 1,
    id_sql: i.id_sql,
    id_empresa: i.e,
    empresa: { id_empresa: EMPRESA[i.e].id_empresa, nombre: EMPRESA[i.e].nombre },
    codigo: i.codigo,
    tipo: TIPO_INCIDENCIA[i.tipo],
    prioridad: i.prioridad,
    estado: cierre ? "Cerrada" : (i.atencion ? "En atención" : "Abierta"),
    descripcion: i.descripcion,
    ubicacion: i.ubicacion,
    reportado_por: TRABAJADOR[i.reporta],
    responsable: TRABAJADOR[i.responsable],
    fecha_reporte: reporte,
    fecha_cierre: cierre,
    solucion: i.solucion,
    horas_resolucion: cierre ? redondear((cierre - reporte) / 3600000, 1) : undefined,
    comentarios: i.comentarios,
    historial_estados: historial,
    etiquetas: i.etiquetas
  });
}

db.incidencias.insertMany([
  incidencia({ id_sql: null, e: 1, codigo: "INC-E1-0001", tipo: 1, prioridad: "Alta",
    reporte: "2026-09-10 07:00", atencion: "2026-09-10 09:30", cierre: "2026-09-11 13:00", reporta: 2, responsable: 1,
    ubicacion: { tipo: "Parcela", nombre: "Hectárea 2" },
    descripcion: "La válvula principal del riego de Hectárea 2 no cierra y se pierde agua",
    solucion: "Cambio de la válvula de 2 pulgadas y del empaque",
    comentarios: [
      com(2, "2026-09-10 07:05", "El agua sigue corriendo aunque la llave está cerrada", [{ ruta: "incidencias/E1/INC-E1-0001/valvula.jpg", tipo: "imagen" }]),
      com(1, "2026-09-10 09:30", "Voy a la ferretería de Lurín por una válvula nueva"),
      com(1, "2026-09-11 13:00", "Válvula instalada, se probó el riego sin fugas")
    ],
    etiquetas: ["riego", "agua"] }),
  incidencia({ id_sql: null, e: 1, codigo: "INC-E1-0002", tipo: 2, prioridad: "Crítica",
    reporte: "2026-10-02 06:00", atencion: "2026-10-02 06:40", cierre: "2026-10-04 10:00", reporta: 4, responsable: 1,
    ubicacion: { tipo: "Corral", nombre: "Galpón Cuyes A" },
    descripcion: "En el conteo de la mañana faltan 3 cuyes del lote LOTE-CUY-2026-01",
    solucion: "Se encontró un hueco en la malla del fondo; se reparó y se puso un candado en la puerta",
    comentarios: [
      com(4, "2026-10-02 06:05", "Conté dos veces y faltan 3 cuyes de engorde"),
      com(1, "2026-10-02 06:40", "Revisen la malla y la puerta del galpón, avisé al vigilante"),
      com(2, "2026-10-02 08:15", "Hay un hueco en la malla del fondo, parece hecho por un perro", [{ ruta: "incidencias/E1/INC-E1-0002/malla_rota.jpg", tipo: "imagen" }]),
      com(1, "2026-10-03 17:00", "Se compró malla galvanizada y un candado nuevo"),
      com(2, "2026-10-04 10:00", "Malla reparada y candado instalado; el conteo de hoy está completo")
    ],
    etiquetas: ["robo", "cuyes", "malla"] }),
  incidencia({ id_sql: null, e: 1, codigo: "INC-E1-0003", tipo: 3, prioridad: "Media",
    reporte: "2026-10-20 08:00", atencion: "2026-10-21 08:00", cierre: "2026-10-23 08:00", reporta: 4, responsable: 1,
    ubicacion: { tipo: "Corral", nombre: "Establo Vacunos 1" },
    descripcion: "El comedero de concreto del establo tiene una rajadura y se pierde concentrado",
    solucion: "Resane del comedero con cemento y aditivo impermeabilizante",
    comentarios: [
      com(4, "2026-10-20 08:05", "Se cae el concentrado por la rajadura del comedero"),
      com(1, "2026-10-21 08:00", "Mañana viene el albañil; mientras tanto usar el comedero portátil"),
      com(1, "2026-10-23 08:00", "Comedero resanado, se puede usar desde hoy")
    ],
    etiquetas: ["infraestructura", "comedero"] }),
  incidencia({ id_sql: 1, e: 1, codigo: "INC-E1-0004", tipo: 1, prioridad: "Alta",
    reporte: "2026-11-03 08:00", atencion: "2026-11-03 10:00", cierre: "2026-11-04 17:00", reporta: 2, responsable: 1,
    ubicacion: { tipo: "Parcela", nombre: "Hectárea 1" },
    descripcion: "Fuga en la línea de goteo de Hectárea 1",
    solucion: "Reemplazo de 20 m de manguera",
    comentarios: [
      com(2, "2026-11-03 08:10", "Se forma un charco al final de la línea 4 del goteo", [{ ruta: "incidencias/E1/INC-E1-0004/fuga_goteo.jpg", tipo: "imagen" }]),
      com(1, "2026-11-03 10:00", "Cerrar esa línea hasta que llegue la manguera"),
      com(2, "2026-11-04 17:00", "Se cambiaron 20 m de manguera; riego normal")
    ],
    etiquetas: ["riego", "fuga"] }),
  incidencia({ id_sql: 3, e: 1, codigo: "INC-E1-0005", tipo: 3, prioridad: "Media",
    reporte: "2026-12-09 09:00", atencion: "2026-12-09 11:00", reporta: 2, responsable: 1,
    ubicacion: { tipo: "Corral", nombre: "Galpón Cuyes A" },
    descripcion: "Malla rota en el Galpón Cuyes A",
    comentarios: [
      com(2, "2026-12-09 09:05", "La malla lateral está rota cerca de la puerta", [{ ruta: "incidencias/E1/INC-E1-0005/malla_lateral.jpg", tipo: "imagen" }]),
      com(1, "2026-12-09 11:00", "Se pidió malla al proveedor; llega el lunes"),
      com(4, "2026-12-11 07:30", "Pusimos una plancha provisional para que no entren roedores")
    ],
    etiquetas: ["infraestructura", "malla"] }),
  incidencia({ id_sql: null, e: 2, codigo: "INC-E2-0001", tipo: 5, prioridad: "Crítica",
    reporte: "2026-09-28 06:00", atencion: "2026-09-28 06:30", cierre: "2026-09-28 18:00", reporta: 6, responsable: 5,
    ubicacion: { tipo: "Corral", nombre: "Galpón Cuyes 1" },
    descripcion: "Un perro entró de madrugada al Galpón Cuyes 1 y atacó dos pozas",
    solucion: "Se reforzó la puerta del galpón y se instaló un cerco de malla en el perímetro",
    comentarios: [
      com(6, "2026-09-28 06:05", "Hay pozas revueltas y huellas de perro"),
      com(5, "2026-09-28 06:30", "Contar los animales y cerrar el galpón"),
      com(6, "2026-09-28 18:00", "Puerta reforzada y cerco instalado")
    ],
    etiquetas: ["depredadores", "perro"] }),
  incidencia({ id_sql: null, e: 2, codigo: "INC-E2-0002", tipo: 4, prioridad: "Media",
    reporte: "2026-10-05 07:00", atencion: "2026-10-05 08:00", cierre: "2026-10-05 13:00", reporta: 6, responsable: 5,
    ubicacion: { tipo: "Corral", nombre: "Galpón Cuyes 1" },
    descripcion: "Tres bebederos automáticos del Galpón Cuyes 1 gotean y mojan la cama",
    solucion: "Cambio de los chupones de los tres bebederos",
    comentarios: [
      com(6, "2026-10-05 07:05", "La cama de las pozas 3 y 4 está mojada"),
      com(5, "2026-10-05 13:00", "Chupones cambiados, ya no gotean")
    ],
    etiquetas: ["bebederos", "agua"] }),
  incidencia({ id_sql: 2, e: 2, codigo: "INC-E2-0003", tipo: 4, prioridad: "Media",
    reporte: "2026-11-15 07:30", atencion: "2026-11-15 08:00", cierre: "2026-11-15 12:00", reporta: 6, responsable: 5,
    ubicacion: { tipo: "Corral", nombre: "Poza Reproductores" },
    descripcion: "Bebedero obstruido en la poza",
    solucion: "Limpieza y cambio de chupón",
    comentarios: [
      com(6, "2026-11-15 07:35", "Los reproductores no tienen agua desde la noche"),
      com(5, "2026-11-15 08:00", "Poner un bebedero de plato mientras se arregla"),
      com(6, "2026-11-15 12:00", "Bebedero limpio y con chupón nuevo")
    ],
    etiquetas: ["bebederos", "agua"] }),
  incidencia({ id_sql: 5, e: 2, codigo: "INC-E2-0004", tipo: 5, prioridad: "Crítica",
    reporte: "2026-12-12 05:45", reporta: 6, responsable: 5,
    ubicacion: { tipo: "Corral", nombre: "Galpón Cuyes 1" },
    descripcion: "Ingreso de ratas al Galpón Cuyes 1",
    comentarios: [
      com(6, "2026-12-12 05:50", "Hay excremento de ratas y alimento regado en las pozas", [{ ruta: "incidencias/E2/INC-E2-0004/excremento.jpg", tipo: "imagen" }]),
      com(5, "2026-12-12 07:00", "Comprar trampas y revisar por dónde entran"),
      com(6, "2026-12-12 15:00", "Se encontró un agujero junto al desagüe"),
      com(6, "2026-12-13 07:00", "Fumigación contra roedores en curso; se pusieron 6 trampas", [{ ruta: "incidencias/E2/INC-E2-0004/trampas.mp4", tipo: "video" }])
    ],
    etiquetas: ["depredadores", "ratas", "roedores"] }),
  incidencia({ id_sql: null, e: 3, codigo: "INC-E3-0001", tipo: 6, prioridad: "Alta",
    reporte: "2026-11-18 06:00", atencion: "2026-11-18 09:00", cierre: "2026-11-20 06:00", reporta: 8, responsable: 7,
    ubicacion: { tipo: "Parcela", nombre: "Parcela Mantaro A" },
    descripcion: "El canal de regadío está bloqueado por un derrumbe y no llega agua a la parcela",
    solucion: "La junta de usuarios limpió el canal con faena comunal",
    comentarios: [
      com(8, "2026-11-18 06:10", "El canal está tapado con piedras a la altura del puente"),
      com(7, "2026-11-18 09:00", "Se coordinó con la junta de usuarios para la faena"),
      com(8, "2026-11-20 06:00", "Canal limpio; el agua llegó a la parcela")
    ],
    etiquetas: ["agua", "canal"] }),
  incidencia({ id_sql: 4, e: 3, codigo: "INC-E3-0002", tipo: 6, prioridad: "Alta",
    reporte: "2026-12-10 06:00", reporta: 8, responsable: 7,
    ubicacion: { tipo: "Parcela", nombre: "Parcela Mantaro A" },
    descripcion: "La junta de usuarios suspendió el turno de riego",
    comentarios: [
      com(8, "2026-12-10 06:05", "No nos dieron el turno de riego de hoy"),
      com(7, "2026-12-10 10:00", "La junta dice que hay poca agua en el canal por la sequía en la parte alta")
    ],
    etiquetas: ["agua", "riego"] })
]);
print(`incidencias: ${db.incidencias.countDocuments()} documentos`);

// =============================================================================
// 4. reportes_diarios
//    Un snapshot por empresa y día del 01/10/2026 al 14/12/2026. Los
//    indicadores siguen la línea de tiempo de los datos de SQL Server (altas y
//    bajas de animales, alertas, incidencias, siniestros y ventas), y el del
//    14/12 coincide con el que genera sp_Generar_Reporte_Diario.
// =============================================================================
// Valor de un indicador en una fecha: el último cambio ocurrido hasta ese día
function valorEn(fecha, cambios) {
  let valor = 0;
  cambios.forEach(([desde, v]) => { if (F(desde) <= fecha) valor = v; });
  return valor;
}

const ALERTAS = {
  1: [
    { desde: "2026-10-02", hasta: "2026-10-04", tipo: "Incidencia", nivel: "Crítica",
      mensaje: "Incidencia crítica: Robo o pérdida de animales. En el conteo de la mañana faltan 3 cuyes del lote LOTE-CUY-2026-01" },
    { desde: "2026-10-03", hasta: "2026-11-30", tipo: "Stock", nivel: "Advertencia",
      mensaje: "Stock de \"Urea Agrícola 46%\" en 8.00 saco (mínimo: 10.00). Reponer." },
    { desde: "2026-11-05", tipo: "Sanitaria", nivel: "Crítica",
      mensaje: "Brote de Salmonelosis (Grave) en el lote LOTE-CUY-2026-01: 6 animales afectados." },
    { desde: "2026-11-15", tipo: "Stock", nivel: "Advertencia",
      mensaje: "Stock de \"Concentrado Cuy Engorde\" en 50.00 kg (mínimo: 50.00). Reponer." },
    { desde: "2026-11-22", tipo: "Siniestro", nivel: "Advertencia",
      mensaje: "Siniestro registrado: Helada (Moderada) desde el 22/11/2026." },
    { desde: "2026-11-28", tipo: "Siniestro", nivel: "Advertencia",
      mensaje: "Siniestro registrado: Plaga de insectos (Moderada) desde el 28/11/2026." },
    { desde: "2026-12-01", tipo: "Consanguinidad", nivel: "Crítica",
      mensaje: "Riesgo de consanguinidad en el empadre VAC-001 x VAC-005: comparten parentesco con VAC-001." },
    { desde: "2026-12-11", tipo: "Reproducción", nivel: "Info",
      mensaje: "Parto esperado de VAC-002 el 18/12/2026." },
    { desde: "2026-12-13", tipo: "Planificación", nivel: "Advertencia",
      mensaje: "Actividad \"Riego Parcela\" programada para el 12/12/2026 no fue completada (Luis Ramos Ccahuana)." }
  ],
  2: [
    { desde: "2026-10-01", tipo: "Siniestro", nivel: "Info",
      mensaje: "Siniestro registrado: Sequía (Leve) desde el 01/10/2026." },
    { desde: "2026-11-02", tipo: "Agrícola", nivel: "Advertencia",
      mensaje: "El ciclo de Alfalfa en \"Hectárea 1\" superó su fecha de fin esperada (01/11/2026)." },
    { desde: "2026-11-20", tipo: "Sanitaria", nivel: "Advertencia",
      mensaje: "Brote de Sarna (Leve) en el lote LOTE-CUY-SI-01: 10 animales afectados." },
    { desde: "2026-11-20", tipo: "Capacidad", nivel: "Advertencia",
      mensaje: "El corral \"Galpón Cuyes 1\" supera su capacidad: 87 animales para un máximo de 85." },
    { desde: "2026-12-12", tipo: "Incidencia", nivel: "Crítica",
      mensaje: "Incidencia crítica: Ingreso de depredadores. Ingreso de ratas al Galpón Cuyes 1" },
    { desde: "2026-12-14", tipo: "Planificación", nivel: "Advertencia",
      mensaje: "Actividad \"Limpieza de Pozas\" programada para el 13/12/2026 no fue completada (Pedro Ccori Mamani)." }
  ],
  3: [
    { desde: "2026-08-01", tipo: "Stock", nivel: "Advertencia",
      mensaje: "Stock de \"Fosfato Diamónico\" en 2.00 saco (mínimo: 5.00). Reponer." },
    { desde: "2026-12-08", tipo: "Siniestro", nivel: "Crítica",
      mensaje: "Siniestro registrado: Helada (Grave) desde el 08/12/2026." }
  ]
};

const INDICADORES = {
  1: {
    animales_vivos:         [["2026-10-01", 7], ["2026-11-28", 6]],
    animales_en_lotes:      [["2026-10-01", 98], ["2026-10-16", 78], ["2026-11-07", 75], ["2026-11-10", 110],
                             ["2026-11-24", 106], ["2026-11-28", 81], ["2026-12-12", 80]],
    insumos_bajo_minimo:    [["2026-10-01", 0], ["2026-10-03", 1], ["2026-11-15", 2]],
    partos_proximos_7d:     [["2026-10-01", 0], ["2026-12-11", 1]],
    incidencias_abiertas:   [["2026-10-01", 0], ["2026-10-02", 1], ["2026-10-04", 0], ["2026-10-20", 1],
                             ["2026-10-23", 0], ["2026-11-03", 1], ["2026-11-04", 0], ["2026-12-09", 1]],
    siniestros_activos:     [["2026-10-01", 0], ["2026-11-22", 1], ["2026-11-25", 0], ["2026-11-28", 1]],
    perdidas_siniestro_mes: [["2026-10-01", 0], ["2026-11-22", 800], ["2026-11-24", 920], ["2026-11-28", 2420],
                             ["2026-12-01", 0]],
    bajas: { "2026-11-07": 3, "2026-11-24": 4, "2026-12-12": 1 }
  },
  2: {
    animales_vivos:         [["2026-10-01", 4]],
    animales_en_lotes:      [["2026-10-01", 80], ["2026-10-20", 79], ["2026-11-20", 86], ["2026-11-21", 84],
                             ["2026-11-25", 54], ["2026-12-13", 44]],
    insumos_bajo_minimo:    [["2026-10-01", 0]],
    partos_proximos_7d:     [["2026-10-01", 0], ["2026-11-05", 1], ["2026-11-08", 2], ["2026-11-11", 1], ["2026-11-16", 0]],
    incidencias_abiertas:   [["2026-10-01", 0], ["2026-12-12", 1]],
    siniestros_activos:     [["2026-10-01", 1], ["2026-11-01", 0]],
    perdidas_siniestro_mes: [["2026-10-01", 300], ["2026-11-01", 0]],
    bajas: { "2026-11-21": 2 }
  },
  3: {
    animales_vivos:         [["2026-10-01", 2]],
    animales_en_lotes:      [["2026-10-01", 25], ["2026-11-05", 20], ["2026-12-08", 18]],
    insumos_bajo_minimo:    [["2026-10-01", 1]],
    partos_proximos_7d:     [["2026-10-01", 0]],
    incidencias_abiertas:   [["2026-10-01", 0], ["2026-11-18", 1], ["2026-11-20", 0], ["2026-12-10", 1]],
    siniestros_activos:     [["2026-10-01", 0], ["2026-12-08", 1]],
    perdidas_siniestro_mes: [["2026-10-01", 0], ["2026-12-08", 18760]],
    bajas: { "2026-12-08": 2 }
  }
};

// Ventas de 03_carga_datos_agritech.sql (Venta y Detalle_Venta)
const producto = (tipo, nombre, origen, cantidad, unidad, precio_unitario) =>
  ({ tipo, producto: nombre, origen, cantidad, unidad, precio_unitario, subtotal: redondear(cantidad * precio_unitario) });
const VENTAS = [
  { e: 1, fecha: "2026-10-16", numero: "F001-000105", tipo: "Factura", cliente: "Distribuidora Carnes del Sur S.A.C.", estado: "Pagado",
    productos: [producto("Lote", "Cuy de engorde", "LOTE-CUY-2026-01", 20, "und", 40.00)] },
  { e: 1, fecha: "2026-10-17", numero: "B001-000240", tipo: "Boleta", cliente: "María Elena Quispe Vargas", estado: "Pagado",
    productos: [producto("Cosecha", "Alfalfa", "Cosecha del 14/10/2026 (Hectárea 2)", 3000, "kg", 0.40)] },
  { e: 3, fecha: "2026-11-05", numero: "F001-000011", tipo: "Factura", cliente: "Comercializadora Andina del Centro S.A.C.", estado: "Pagado",
    productos: [producto("Cosecha", "Avena Forrajera", "Cosecha del 30/10/2026 (Parcela Mantaro B)", 6000, "kg", 0.35),
                producto("Lote", "Ovino Corriedale", "LOTE-OV-2026-01", 5, "und", 380.00)] },
  { e: 2, fecha: "2026-11-25", numero: "F001-000032", tipo: "Factura", cliente: "Restaurante El Cuy Dorado E.I.R.L.", estado: "Pagado",
    productos: [producto("Lote", "Cuy de engorde", "LOTE-CUY-SI-01", 30, "und", 38.00)] },
  { e: 1, fecha: "2026-11-28", numero: "F001-000118", tipo: "Factura", cliente: "Distribuidora Carnes del Sur S.A.C.", estado: "Pagado",
    productos: [producto("Lote", "Cuy de engorde", "LOTE-CUY-2026-01", 25, "und", 42.00),
                producto("Animal", "Vacuno Holstein", "VAC-007", 1, "und", 3800.00)] },
  { e: 1, fecha: "2026-12-06", numero: "F001-000121", tipo: "Factura", cliente: "Establo Lechero Pachacámac S.A.C.", estado: "Pendiente",
    productos: [producto("Cosecha", "Alfalfa", "Cosecha del 14/10/2026 (Hectárea 2)", 5000, "kg", 0.42),
                producto("Cosecha", "Alfalfa", "Cosecha del 05/12/2026 (Hectárea 2)", 2000, "kg", 0.45)] },
  { e: 2, fecha: "2026-12-13", numero: "B001-000077", tipo: "Boleta", cliente: "Rosa Huanca Flores", estado: "Pagado",
    productos: [producto("Lote", "Cuy de engorde", "LOTE-CUY-SI-01", 10, "und", 40.00)] }
];

const ORDEN_NIVEL = { "Crítica": 0, "Advertencia": 1, "Info": 2 };
const MAX_ALERTAS = 5;
const reportes = [];
for (let dia = F("2026-10-01"); dia <= HOY; dia = new Date(dia.getTime() + DIA_MS)) {
  const texto = new Date(dia.getTime() - 5 * 3600000).toISOString().slice(0, 10);   // fecha de Lima
  [1, 2, 3].forEach(e => {
    const ind = INDICADORES[e];
    const pendientes = ALERTAS[e].filter(a => F(a.desde) <= dia && (!a.hasta || dia <= F(a.hasta)));
    const comprobantes = VENTAS.filter(v => v.e === e && v.fecha === texto).map(v => ({
      numero: v.numero, tipo: v.tipo, cliente: v.cliente, estado: v.estado,
      monto: redondear(v.productos.reduce((s, p) => s + p.subtotal, 0)),
      productos: v.productos
    }));
    const indicadores = {
      alertas_pendientes:     pendientes.length,
      alertas_criticas:       pendientes.filter(a => a.nivel === "Crítica").length,
      insumos_bajo_minimo:    valorEn(dia, ind.insumos_bajo_minimo),
      animales_vivos:         valorEn(dia, ind.animales_vivos),
      animales_en_lotes:      valorEn(dia, ind.animales_en_lotes),
      bajas_del_dia:          ind.bajas[texto] || 0,
      partos_proximos_7d:     valorEn(dia, ind.partos_proximos_7d),
      incidencias_abiertas:   valorEn(dia, ind.incidencias_abiertas),
      siniestros_activos:     valorEn(dia, ind.siniestros_activos),
      perdidas_siniestro_mes: valorEn(dia, ind.perdidas_siniestro_mes)
    };
    // Misma regla que sp_Generar_Reporte_Diario
    let nivel_riesgo = "Bajo";
    if (indicadores.alertas_criticas > 0 || indicadores.siniestros_activos > 0) nivel_riesgo = "Alto";
    else if (indicadores.alertas_pendientes > 0 || indicadores.insumos_bajo_minimo > 0 || indicadores.incidencias_abiertas > 0) nivel_riesgo = "Medio";

    reportes.push({
      version_esquema: 1,
      id_empresa: e,
      empresa: EMPRESA[e],
      fecha: dia,
      nivel_riesgo,
      indicadores,
      ventas: {
        total_dia: redondear(comprobantes.filter(c => c.estado !== "Anulado").reduce((s, c) => s + c.monto, 0)),
        cantidad_comprobantes: comprobantes.length,
        comprobantes
      },
      // Patrón de subconjunto: solo las alertas más importantes; el total está en indicadores
      alertas: pendientes
        .slice()
        .sort((a, b) => ORDEN_NIVEL[a.nivel] - ORDEN_NIVEL[b.nivel] || F(b.desde) - F(a.desde))
        .slice(0, MAX_ALERTAS)
        .map(a => ({ tipo: a.tipo, nivel: a.nivel, mensaje: a.mensaje, fecha: F(a.desde) })),
      generado_en: new Date(dia.getTime() + 6 * 3600000)
    });
  });
}
db.reportes_diarios.insertMany(reportes);
print(`reportes_diarios: ${db.reportes_diarios.countDocuments()} documentos`);

print("Carga de AgriTechNoSQL completada");
