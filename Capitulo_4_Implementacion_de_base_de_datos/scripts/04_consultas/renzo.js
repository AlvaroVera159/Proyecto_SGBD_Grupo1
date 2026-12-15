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
// Por desarrollar

// Consulta 8. Tiempo promedio de resolución por tipo de incidencia
// Por desarrollar

// Consulta 9. Incidencias con más comentarios o que contienen una palabra clave
// Por desarrollar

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
  // Escribir aquí la misma consulta que en SQL Server
  const consulta = [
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
