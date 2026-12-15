// =============================================================================
// DESCRIPCIÓN: Comprueba que los validadores $jsonSchema y los índices únicos
//   rechazan documentos inválidos. Cada prueba parte de un documento válido ya
//   cargado, le cambia un campo e intenta insertarlo. Los datos no cambian: si
//   un documento llegara a insertarse, se elimina en el acto.
// PRERREQUISITO: 01_creacion_colecciones.js y 02_carga_datos.js
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// Copia de un documento existente, sin _id, para modificarla
function base(coleccion, filtro) {
  const doc = db.getCollection(coleccion).findOne(filtro);
  delete doc._id;
  return doc;
}

let correctas = 0, total = 0;
function probar(numero, descripcion, coleccion, doc, esperado = "RECHAZADO") {
  let resultado, motivo = "";
  try {
    const r = db.getCollection(coleccion).insertOne(doc);
    db.getCollection(coleccion).deleteOne({ _id: r.insertedId });
    resultado = "ACEPTADO";
  } catch (e) {
    resultado = "RECHAZADO";
    motivo = e.code === 11000 ? " (llave duplicada)" : e.code === 121 ? " (no cumple el validador)" : ` (${e.message})`;
  }
  total++;
  if (resultado === esperado) correctas++;
  print(`${String(numero).padStart(2, "0")}. [${coleccion}] ${descripcion}: ${resultado}${motivo}` +
        (resultado === esperado ? "" : `  <-- se esperaba ${esperado}`));
}

// --- historial_animal --------------------------------------------------------
let d = base("historial_animal", { codigo: "VAC-003" });
d.codigo = "VAC-099";
probar(1, "Animal válido (copia de VAC-003 con otro arete)", "historial_animal", d, "ACEPTADO");

d = base("historial_animal", { codigo: "VAC-003" });
probar(2, "Arete repetido en la misma empresa", "historial_animal", d);

d = base("historial_animal", { codigo: "VAC-003" });
d.codigo = "VACA-1";
probar(3, "Arete con formato inválido (VACA-1)", "historial_animal", d);

d = base("historial_animal", { codigo: "VAC-003" });
d.codigo = "VAC-098";
delete d.genealogia;
probar(4, "Animal sin genealogía (patrón polimórfico)", "historial_animal", d);

d = base("historial_animal", { codigo: "LOTE-CUY-2026-01" });
d.codigo = "LOTE-CUY-2026-99";
d.sexo = "M";
probar(5, "Lote con sexo de animal individual (M)", "historial_animal", d);

d = base("historial_animal", { codigo: "VAC-003" });
d.codigo = "VAC-097";
d.pesajes.push({ fecha: new Date(), peso_kg: -5 });
probar(6, "Pesaje con peso negativo", "historial_animal", d);

d = base("historial_animal", { codigo: "VAC-003" });
d.codigo = "VAC-096";
d.eventos_sanitarios.push({ fecha: new Date(), tipo: "Cirugía", responsable: "Ana Salazar Paredes" });
probar(7, "Evento sanitario de tipo no permitido", "historial_animal", d);

// --- bitacora_campo ----------------------------------------------------------
d = base("bitacora_campo", { tipo_registro: "Siniestro", "siniestro.id_afectacion_sql": 5 });
d.clima.temp_min_c = 80;
probar(8, "Temperatura mínima fuera de rango (80 °C)", "bitacora_campo", d);

d = base("bitacora_campo", { tipo_registro: "Siniestro", "siniestro.id_afectacion_sql": 5 });
delete d.siniestro;
probar(9, "Registro de tipo Siniestro sin evaluación del siniestro", "bitacora_campo", d);

d = base("bitacora_campo", { tipo_registro: "Siniestro", "siniestro.id_afectacion_sql": 5 });
d.siniestro.porcentaje_dano = 150;
probar(10, "Porcentaje de daño mayor a 100", "bitacora_campo", d);

d = base("bitacora_campo", { tipo_registro: "Siniestro", "siniestro.id_afectacion_sql": 5 });
d.fotos[0].ruta = "C:/fotos/helada.bmp";
probar(11, "Foto con ruta o formato no permitido", "bitacora_campo", d);

// --- incidencias -------------------------------------------------------------
d = base("incidencias", { codigo: "INC-E1-0005" });
d.codigo = "INC-E1-0099";
d.estado = "Cerrada";
probar(12, "Incidencia cerrada sin fecha de cierre ni solución", "incidencias", d);

d = base("incidencias", { codigo: "INC-E1-0004" });
d.codigo = "INC-E1-0098";
d.fecha_cierre = new Date(d.fecha_reporte.getTime() - 3600000);
probar(13, "Fecha de cierre anterior al reporte ($expr)", "incidencias", d);

d = base("incidencias", { codigo: "INC-E1-0005" });
d.codigo = "INC-E1-0097";
d.prioridad = "Urgente";
probar(14, "Prioridad fuera del catálogo (Urgente)", "incidencias", d);

d = base("incidencias", { codigo: "INC-E1-0005" });
d.codigo = "INC-E1-0096";
d.comentarios.push({ autor: "Luis Ramos Ccahuana", texto: "Comentario sin fecha" });
probar(15, "Comentario sin fecha", "incidencias", d);

// --- reportes_diarios --------------------------------------------------------
d = base("reportes_diarios", { id_empresa: 1, fecha: new Date("2026-12-14T00:00:00-05:00") });
probar(16, "Segundo reporte de la misma empresa y día", "reportes_diarios", d);

d = base("reportes_diarios", { id_empresa: 1, fecha: new Date("2026-12-14T00:00:00-05:00") });
d.fecha = new Date("2026-12-15T00:00:00-05:00");
d.nivel_riesgo = "Crítico";
probar(17, "Nivel de riesgo fuera del catálogo (Crítico)", "reportes_diarios", d);

d = base("reportes_diarios", { id_empresa: 1, fecha: new Date("2026-11-28T00:00:00-05:00") });
d.fecha = new Date("2026-12-15T00:00:00-05:00");
d.ventas.comprobantes[0].numero = "FAC-118";
probar(18, "Número de comprobante con formato inválido", "reportes_diarios", d);

d = base("reportes_diarios", { id_empresa: 1, fecha: new Date("2026-12-14T00:00:00-05:00") });
d.fecha = new Date("2026-12-15T00:00:00-05:00");
d.indicadores.alertas_criticas = -1;
probar(19, "Indicador negativo", "reportes_diarios", d);

print(`\nResultado: ${correctas} de ${total} pruebas con el resultado esperado`);
