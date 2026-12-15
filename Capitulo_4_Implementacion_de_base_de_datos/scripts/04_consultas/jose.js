// =============================================================================
// PROYECTO: AgriTech (AgroProyecciones)
// ARCHIVO:  04_consultas/jose.js
// INTEGRANTE: José
// ÁREA: Ventas y gerencial
// COLECCIÓN: reportes_diarios
// CONTENIDO:
//   Consulta 10. Evolución diaria de ventas por empresa en un rango de fechas
//   Consulta 11. Productos más vendidos en los reportes
//   Consulta 12. Días con alertas críticas por encima de un umbral
//   Comparativa SQL Server vs MongoDB: ventas pagadas por tipo de producto
// PRERREQUISITO: mongodb/01_creacion_colecciones.js y mongodb/02_carga_datos.js
// USO: pegar cada consulta en la pestaña MONGOSH de MongoDB Compass.
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");

// Consulta 10. Evolución diaria de ventas por empresa en un rango de fechas
// Por desarrollar

// Consulta 11. Productos más vendidos en los reportes
// Por desarrollar

// Consulta 12. Días con alertas críticas por encima de un umbral
// Por desarrollar

// =============================================================================
// COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
// Ventas pagadas por tipo de producto
// 1. Ejecutar antes mongodb/04_carga_masiva.js, que crea AgriTechNoSQL_Masiva.
// 2. Pegar en MONGOSH solo lo que está entre los símbolos de comentario.
// 3. Ejecuta la consulta 6 veces, descarta la primera y muestra la mediana.
// =============================================================================
/*
db = db.getSiblingDB("AgriTechNoSQL_Masiva");
{
  // Escribir aquí la misma consulta que en SQL Server
  const consulta = [
  ];

  const tiempos = [];
  let filas = [];
  for (let i = 0; i < 6; i++) {
    const inicio = Date.now();
    filas = db.reportes_diarios.aggregate(consulta).toArray();
    tiempos.push(Date.now() - inicio);
  }
  filas.forEach((d) => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));
  print("Tiempos (ms): " + tiempos.join(", ") +
        " -> mediana sin la primera: " + tiempos.slice(1).sort((a, b) => a - b)[2] + " ms");
}
*/
