// =============================================================================
// PROYECTO: AgriTech (AgroProyecciones)
// MOTOR:    MongoDB (mongosh)
// ARCHIVO:  mongodb/04_carga_masiva.js
// DESCRIPCIÓN: Carga masiva para la comparativa SQL Server vs MongoDB.
//   Es el equivalente de sqlserver/05_carga_masiva.sql en SQL Server.
//   Multiplica por 1000 los documentos de AgriTechNoSQL y los guarda en otra
//   base, AgriTechNoSQL_Masiva, sin modificar la original:
//     historial_animal 19 000 · bitacora_campo 22 000
//     incidencias 5 000 · reportes_diarios 225 000  (271 000 en total)
//   No se copian las 6 incidencias ni los 2 siniestros que solo existen en
//   MongoDB, para que ambos motores respondan con los mismos datos.
//
//   Cada copia representa otras 3 empresas (de 3 a 3000). Por eso:
//     * no se repiten códigos ni fechas dentro de una misma empresa;
//     * las empresas 1, 2 y 3 conservan sus datos originales;
//     * los conteos y sumas generales son 1000 veces los originales, y los
//       promedios no cambian, lo que permite verificar los resultados.
//
// PRERREQUISITO: 01_creacion_colecciones.js y 02_carga_datos.js
// USO: pegar en la pestaña MONGOSH de MongoDB Compass. Se puede repetir.
//      Para liberar el espacio: db.getSiblingDB("AgriTechNoSQL_Masiva").dropDatabase()
// =============================================================================

const FACTOR = 1000;                    // cambiar a 100 para una carga más pequeña
const EMPRESAS = 3;                     // empresas de los datos originales
const COLECCIONES = ["historial_animal", "bitacora_campo", "incidencias", "reportes_diarios"];

// Solo los documentos que también existen en SQL Server
const FILTROS = {
  bitacora_campo: { $or: [{ siniestro: { $exists: false } }, { "siniestro.id_afectacion_sql": { $type: "int" } }] },
  incidencias: { id_sql: { $type: "int" } }
};

const origen = db.getSiblingDB("AgriTechNoSQL");
const destino = db.getSiblingDB("AgriTechNoSQL_Masiva");
destino.dropDatabase();

COLECCIONES.forEach((nombre) => {
  origen.getCollection(nombre).aggregate([
    { $match: FILTROS[nombre] ?? {} },
    { $set: { copia: { $range: [0, FACTOR] } } },
    { $unwind: "$copia" },
    { $set: {
        _id: { original: "$_id", copia: "$copia" },
        id_empresa: { $add: ["$id_empresa", { $multiply: ["$copia", EMPRESAS] }] },
        "empresa.id_empresa": { $add: ["$empresa.id_empresa", { $multiply: ["$copia", EMPRESAS] }] },
        "empresa.nombre": { $cond: [{ $eq: ["$copia", 0] }, "$empresa.nombre",
          { $concat: ["$empresa.nombre", " (copia ", { $toString: "$copia" }, ")"] }] } } },
    { $unset: "copia" },
    { $out: { db: "AgriTechNoSQL_Masiva", coll: nombre } }
  ], { allowDiskUse: true }).toArray();

  // Mismos índices que la colección original, salvo el de texto, que es el más pesado
  origen.getCollection(nombre).getIndexes()
    .filter((i) => i.name !== "_id_" && !Object.values(i.key).includes("text"))
    .forEach(({ key, v, ns, ...opciones }) => destino.getCollection(nombre).createIndex(key, opciones));

  print(nombre + ": " + origen.getCollection(nombre).countDocuments() + " -> " +
        destino.getCollection(nombre).countDocuments() + " documentos");
});
print("Carga masiva completada en AgriTechNoSQL_Masiva");
