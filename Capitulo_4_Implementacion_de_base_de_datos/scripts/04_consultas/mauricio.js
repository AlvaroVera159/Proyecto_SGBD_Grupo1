// =============================================================================
// PROYECTO: AgriTech (AgroProyecciones)
// ARCHIVO:  04_consultas/mauricio.js
// INTEGRANTE: Mauricio
// ÁREA: Agrícola, inventario, labores y siniestros
// COLECCIÓN: bitacora_campo
// CONTENIDO:
//   Consulta 4. Siniestros por tipo y mes con la pérdida total
//   Consulta 5. Registros de bitácora con helada (< 0 °C) y fotos adjuntas
//   Consulta 6. Las 5 parcelas más afectadas por siniestros
//   Comparativa SQL Server vs MongoDB: pérdida total por tipo de siniestro en parcelas
// PRERREQUISITO: mongodb/01_creacion_colecciones.js y mongodb/02_carga_datos.js
// USO: pegar cada consulta en la pestaña MONGOSH de MongoDB Compass.
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// Consulta 4. Siniestros por tipo y mes con la pérdida total
db.bitacora_campo.aggregate([
  { $match: { siniestro: { $exists: true } } },
  { $group: {
      _id: {
        tipo: "$siniestro.tipo",
        mes: { $dateToString: { format: "%Y-%m", date: "$fecha", timezone: "America/Lima" } }
      },
      siniestros: { $sum: 1 },
      perdida_total: { $sum: "$siniestro.perdida_estimada" }
  } },
  { $sort: { "_id.mes": 1, perdida_total: -1 } },
  { $project: { _id: 0, tipo: "$_id.tipo", mes: "$_id.mes", siniestros: 1, perdida_total: 1 } }
]).forEach(d => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));

// Consulta 5. Registros de bitácora con helada (< 0 °C) y fotos adjuntas
db.bitacora_campo.find(
  { "clima.temp_min_c": { $lt: 0 }, "fotos.0": { $exists: true } },
  { _id: 0, fecha: 1, "parcela.nombre": 1, tipo_registro: 1,
    "clima.temp_min_c": 1, fotos: 1, observaciones: 1 }
).sort({ fecha: 1 }).forEach(d => print(
  d.fecha.toISOString().slice(0, 10) + " | " + d.parcela.nombre + " | " + d.tipo_registro +
  " | temp_min_c: " + d.clima.temp_min_c + " | fotos: " + d.fotos.length
));

// Consulta 6. Las 5 parcelas más afectadas por siniestros
db.bitacora_campo.aggregate([
  { $match: { siniestro: { $exists: true } } },
  { $group: {
      _id: { id_empresa: "$id_empresa", parcela: "$parcela.nombre" },
      siniestros: { $sum: 1 },
      perdida_total: { $sum: "$siniestro.perdida_estimada" },
      dano_promedio: { $avg: "$siniestro.porcentaje_dano" },
      hectareas: { $first: "$parcela.hectareas" }
  } },
  { $addFields: {
      perdida_por_hectarea: { $round: [ { $divide: [ "$perdida_total", "$hectareas" ] }, 2 ] }
  } },
  { $sort: { perdida_total: -1 } },
  { $limit: 5 },
  { $project: { _id: 0, id_empresa: "$_id.id_empresa", parcela: "$_id.parcela",
                hectareas: { $round: ["$hectareas", 2] }, siniestros: 1,
                dano_promedio: { $round: ["$dano_promedio", 2] },
                perdida_total: 1, perdida_por_hectarea: 1 } }
]).forEach(d => print(
  d.id_empresa + " | " + d.parcela + " | hectáreas: " + d.hectareas + " | siniestros: " + d.siniestros +
  " | daño prom.: " + d.dano_promedio + " | pérdida: " + d.perdida_total +
  " | pérdida/ha: " + d.perdida_por_hectarea
));

// =============================================================================
// COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
// Pérdida total por tipo de siniestro en parcelas
// 1. Ejecutar antes mongodb/04_carga_masiva.js, que crea AgriTechNoSQL_Masiva.
// 2. Pegar en MONGOSH solo lo que está entre los símbolos de comentario.
// 3. Ejecuta la consulta 6 veces, descarta la primera y muestra la mediana.
// =============================================================================
/*
db = db.getSiblingDB("AgriTechNoSQL_Masiva");
{
  const consultaSiniestros = [
    { $match: { siniestro: { $exists: true } } },
    { $group: {
        _id: "$siniestro.tipo",
        siniestros: { $sum: 1 },
        perdida_total: { $sum: "$siniestro.perdida_estimada" },
        dano_promedio: { $avg: "$siniestro.porcentaje_dano" } } },
    { $sort: { perdida_total: -1 } },
    { $project: { _id: 0, tipo: "$_id", siniestros: 1, perdida_total: 1,
        dano_promedio: { $round: ["$dano_promedio", 1] } } }
  ];

  const tiempos = [];
  let filas = [];
  for (let i = 0; i < 6; i++) {
    const inicio = Date.now();
    filas = db.bitacora_campo.aggregate(consultaSiniestros).toArray();
    tiempos.push(Date.now() - inicio);
  }
  filas.forEach((d) => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));
  print("Tiempos (ms): " + tiempos.join(", ") +
        " -> mediana sin la primera: " + tiempos.slice(1).sort((a, b) => a - b)[2] + " ms");
}
*/
