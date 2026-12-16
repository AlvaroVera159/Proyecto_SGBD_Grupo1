// =============================================================================
// PROYECTO: AgriTech (AgroProyecciones)
// ARCHIVO:  04_consultas/renzo.js
// INTEGRANTE: Renzo
// ÁREA: Sanidad, alimentación e incidencias
// COLECCIÓN: incidencias
// CONTENIDO:
//   Consulta 7. Incidencias abiertas agrupadas por prioridad
//   Consulta 8. Tiempo promedio de resolución por tipo de incidencia
//   Consulta 9. Incidencias con más comentarios o que contienen una palabra clave
//   Comparativa SQL Server vs MongoDB: incidencias no cerradas por prioridad
// PRERREQUISITO: mongodb/01_creacion_colecciones.js y mongodb/02_carga_datos.js
// USO: pegar cada consulta en la pestaña MONGOSH de MongoDB Compass.
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// Consulta 7. Incidencias abiertas agrupadas por prioridad
db.incidencias.aggregate([
  { $match: { estado: { $ne: "Cerrada" } } },
  { $group: {
      _id: "$prioridad",
      total: { $sum: 1 },
      abiertas: { $sum: { $cond: [{ $eq: ["$estado", "Abierta"] }, 1, 0] } },
      en_atencion: { $sum: { $cond: [{ $eq: ["$estado", "En atención"] }, 1, 0] } },
      codigos: { $push: "$codigo" }
  } },
  { $sort: { total: -1, _id: 1 } },
  { $project: { _id: 0, prioridad: "$_id", total: 1, abiertas: 1, en_atencion: 1, codigos: 1 } }
]).forEach(d => print(
  d.prioridad + " | total: " + d.total + " (abiertas: " + d.abiertas +
  ", en atención: " + d.en_atencion + ") | códigos: " + d.codigos.join(", ")
));

// Consulta 8. Tiempo promedio de resolución por tipo de incidencia
db.incidencias.aggregate([
  { $match: { estado: "Cerrada" } },
  { $group: {
      _id: "$tipo.nombre",
      cerradas: { $sum: 1 },
      promedio_horas: { $avg: "$horas_resolucion" },
      min_horas: { $min: "$horas_resolucion" },
      max_horas: { $max: "$horas_resolucion" }
  } },
  { $sort: { promedio_horas: -1 } },
  { $project: {
      _id: 0,
      tipo: "$_id",
      cerradas: 1,
      promedio_horas: { $round: ["$promedio_horas", 2] },
      min_horas: { $round: ["$min_horas", 2] },
      max_horas: { $round: ["$max_horas", 2] }
  } }
]).forEach(d => print(
  d.tipo + " | cerradas: " + d.cerradas + " | prom: " + d.promedio_horas +
  " h (mín: " + d.min_horas + " h, máx: " + d.max_horas + " h)"
));

// Consulta 9. Incidencias con más comentarios o que contienen una palabra clave
// Busca incidencias con 4 o más comentarios en el hilo o que mencionen "malla" o "agua".
db.incidencias.aggregate([
  { $addFields: { num_comentarios: { $size: "$comentarios" } } },
  { $match: {
      $or: [
        { num_comentarios: { $gte: 4 } },
        { descripcion: { $regex: /malla|agua/i } },
        { "comentarios.texto": { $regex: /malla|agua/i } }
      ]
  } },
  { $sort: { num_comentarios: -1, fecha_reporte: -1 } },
  { $project: {
      _id: 0,
      codigo: 1,
      prioridad: 1,
      estado: 1,
      tipo: "$tipo.nombre",
      num_comentarios: 1,
      descripcion: 1
  } }
]).forEach(d => print(
  d.codigo + " | " + d.prioridad + " | " + d.estado + " | " + d.tipo +
  " | comentarios: " + d.num_comentarios + " | " + d.descripcion
));

// =============================================================================
// COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
// Incidencias no cerradas por prioridad
// 1. Ejecutar antes mongodb/04_carga_masiva.js, que crea AgriTechNoSQL_Masiva.
// 2. Pegar en MONGOSH solo lo que está entre los símbolos de comentario.
// 3. Ejecuta la consulta 6 veces, descarta la primera y muestra la mediana.
// =============================================================================
/*
db = db.getSiblingDB("AgriTechNoSQL_Masiva");
{
  const consulta = [
    { $match: { estado: { $ne: "Cerrada" } } },
    { $group: { _id: "$prioridad", total: { $sum: 1 } } },
    { $sort: { total: -1 } },
    { $project: { _id: 0, prioridad: "$_id", total: 1 } }
  ];

  const tiempos = [];
  let filas = [];
  for (let i = 0; i < 6; i++) {
    const inicio = Date.now();
    filas = db.incidencias.aggregate(consulta).toArray();
    tiempos.push(Date.now() - inicio);
  }
  filas.forEach((d) => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));
  print("Tiempos (ms): " + tiempos.join(", ") +
        " -> mediana sin la primera: " + tiempos.slice(1).sort((a, b) => a - b)[2] + " ms");
}
*/
