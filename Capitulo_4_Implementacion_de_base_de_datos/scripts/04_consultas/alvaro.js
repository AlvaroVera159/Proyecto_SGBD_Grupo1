// =============================================================================
// PROYECTO: AgriTech (AgroProyecciones)
// ARCHIVO:  04_consultas/alvaro.js
// INTEGRANTE: Alvaro
// ÁREA: Ganadería y genética
// COLECCIÓN: historial_animal
// CONTENIDO:
//   Consulta 1. Animales y lotes tratados por una enfermedad en los últimos 3 meses
//   Consulta 2. Ganancia de peso promedio por raza
//   Consulta 3. Ancestros de VAC-005 hasta tres generaciones, con su estado actual
//   Comparativa SQL Server vs MongoDB: ganancia de peso promedio por raza
// PRERREQUISITO: mongodb/01_creacion_colecciones.js y mongodb/02_carga_datos.js
// USO: pegar cada consulta en la pestaña MONGOSH de MongoDB Compass.
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// Consulta 1. Animales y lotes tratados por una enfermedad en los últimos 3 meses
db.historial_animal.aggregate([
  { $match: { eventos_sanitarios: { $elemMatch: {
      tipo: "Tratamiento", enfermedad: { $ne: null },
      fecha: { $gte: ISODate("2026-09-14T05:00:00Z"), $lt: ISODate("2026-12-15T05:00:00Z") } } } } },
  { $unwind: "$eventos_sanitarios" },
  { $match: {
      "eventos_sanitarios.tipo": "Tratamiento",
      "eventos_sanitarios.enfermedad": { $ne: null },
      "eventos_sanitarios.fecha": { $gte: ISODate("2026-09-14T05:00:00Z"), $lt: ISODate("2026-12-15T05:00:00Z") } } },
  { $sort: { "eventos_sanitarios.fecha": 1 } },
  { $project: {
      _id: 0, codigo: 1, especie: 1,
      enfermedad: "$eventos_sanitarios.enfermedad",
      tratamiento: "$eventos_sanitarios.tipo_tratamiento",
      fecha: { $dateToString: { format: "%d/%m/%Y", date: "$eventos_sanitarios.fecha", timezone: "America/Lima" } },
      animales_tratados: { $ifNull: ["$eventos_sanitarios.cantidad_animales", 1] },
      medicamentos: "$eventos_sanitarios.medicamentos.insumo" } }
]).forEach(d => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));

// Consulta 2. Ganancia de peso promedio por raza
db.historial_animal.aggregate([
  { $match: { resumen_peso: { $exists: true } } },
  { $group: {
      _id: { especie: "$especie", raza: "$raza" },
      registros: { $sum: 1 },
      promedio_kg: { $avg: "$resumen_peso.ganancia_diaria_kg" },
      mejor_kg: { $max: "$resumen_peso.ganancia_diaria_kg" } } },
  { $sort: { promedio_kg: -1 } },
  { $project: {
      _id: 0, especie: "$_id.especie", raza: "$_id.raza", registros: 1,
      promedio_g_dia: { $round: [{ $multiply: ["$promedio_kg", 1000] }, 1] },
      mejor_g_dia: { $round: [{ $multiply: ["$mejor_kg", 1000] }, 1] } } }
]).forEach(d => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));

// Consulta 3. Ancestros de VAC-005 hasta tres generaciones, con su estado actual
db.historial_animal.aggregate([
  { $match: { id_empresa: 1, codigo: "VAC-005" } },
  { $unwind: "$genealogia.ancestros" },
  { $match: { "genealogia.ancestros.generacion": { $lte: 3 } } },
  { $lookup: {
      from: "historial_animal",
      let: { empresa: "$id_empresa", ancestro: "$genealogia.ancestros.codigo" },
      pipeline: [
        { $match: { $expr: { $and: [
            { $eq: ["$id_empresa", "$$empresa"] },
            { $eq: ["$codigo", "$$ancestro"] } ] } } },
        { $project: { _id: 0, estado: 1, proposito: 1 } } ],
      as: "ficha" } },
  { $sort: { "genealogia.ancestros.generacion": 1, "genealogia.ancestros.codigo": 1 } },
  { $project: {
      _id: 0,
      generacion: "$genealogia.ancestros.generacion",
      parentesco: "$genealogia.ancestros.parentesco",
      codigo: "$genealogia.ancestros.codigo",
      raza: "$genealogia.ancestros.raza",
      estado: { $first: "$ficha.estado" },
      proposito: { $first: "$ficha.proposito" } } }
]).forEach(d => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));

// =============================================================================
// COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
// Ganancia de peso promedio por raza
// 1. Ejecutar antes mongodb/04_carga_masiva.js, que crea AgriTechNoSQL_Masiva.
// 2. Pegar en MONGOSH solo lo que está entre los símbolos de comentario.
// 3. Ejecuta la consulta 6 veces, descarta la primera y muestra la mediana.
// =============================================================================
/*
db = db.getSiblingDB("AgriTechNoSQL_Masiva");
{
  const agrupar = (ganancia) => [
    { $group: {
        _id: { especie: "$especie", raza: "$raza" },
        registros: { $sum: 1 },
        promedio_kg: { $avg: ganancia },
        mejor_kg: { $max: ganancia } } },
    { $sort: { promedio_kg: -1 } },
    { $project: {
        _id: 0, especie: "$_id.especie", raza: "$_id.raza", registros: 1,
        promedio_g_dia: { $round: [{ $multiply: ["$promedio_kg", 1000] }, 1] },
        mejor_g_dia: { $round: [{ $multiply: ["$mejor_kg", 1000] }, 1] } } }
  ];

  // A) Primer y último pesaje de cada documento (el arreglo está ordenado por fecha)
  const desdePesajes = [
    { $match: { "pesajes.1": { $exists: true } } },
    { $project: { especie: 1, raza: 1, primero: { $first: "$pesajes" }, ultimo: { $last: "$pesajes" } } },
    { $project: { especie: 1, raza: 1, ganancia: { $divide: [
        { $subtract: ["$ultimo.peso_kg", "$primero.peso_kg"] },
        { $dateDiff: { startDate: "$primero.fecha", endDate: "$ultimo.fecha", unit: "day" } } ] } } },
    ...agrupar("$ganancia")
  ];

  // B) Ganancia ya calculada en el documento
  const desdeResumen = [
    { $match: { resumen_peso: { $exists: true } } },
    ...agrupar("$resumen_peso.ganancia_diaria_kg")
  ];

  function medir(titulo, consulta) {
    const tiempos = [];
    let filas = [];
    for (let i = 0; i < 6; i++) {
      const inicio = Date.now();
      filas = db.historial_animal.aggregate(consulta).toArray();
      tiempos.push(Date.now() - inicio);
    }
    print(titulo);
    filas.forEach((d) => print("  " + Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));
    print("  Tiempos (ms): " + tiempos.join(", ") +
          " -> mediana sin la primera: " + tiempos.slice(1).sort((a, b) => a - b)[2] + " ms");
  }

  medir("A) Calculando desde los pesajes (igual que SQL Server)", desdePesajes);
  medir("B) Con resumen_peso ya calculado", desdeResumen);
}
*/
