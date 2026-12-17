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

// -----------------------------------------------------------------------------
// Consulta 10. Evolución diaria de ventas por empresa en un rango de fechas
// Rango cargado: 2026-10-01 a 2026-12-14 (UTC-5 America/Lima).
// -----------------------------------------------------------------------------
db.reportes_diarios.aggregate([
  {
    $match: {
      id_empresa: 1,
      fecha: {
        $gte: ISODate("2026-10-01T05:00:00Z"),
        $lte: ISODate("2026-12-15T04:59:59.999Z")
      }
    }
  },
  {
    $project: {
      _id: 0,
      id_empresa: 1,
      empresa: "$empresa.nombre",
      fecha_lima: {
        $dateToString: {
          format: "%Y-%m-%d",
          date: "$fecha",
          timezone: "America/Lima"
        }
      },
      total_ventas: "$ventas.total_dia",
      cantidad_comprobantes: "$ventas.cantidad_comprobantes",
      nivel_riesgo: 1
    }
  },
  {
    $sort: { fecha_lima: 1 }
  }
]).toArray();

// -----------------------------------------------------------------------------
// Consulta 11. Productos más vendidos en los reportes (comprobantes pagados)
// -----------------------------------------------------------------------------
db.reportes_diarios.aggregate([
  {
    $match: {
      "ventas.comprobantes.estado": "Pagado"
    }
  },
  {
    $unwind: "$ventas.comprobantes"
  },
  {
    $match: {
      "ventas.comprobantes.estado": "Pagado"
    }
  },
  {
    $unwind: "$ventas.comprobantes.productos"
  },
  {
    $group: {
      _id: {
        producto: "$ventas.comprobantes.productos.producto",
        tipo: "$ventas.comprobantes.productos.tipo"
      },
      cantidad_total: { $sum: "$ventas.comprobantes.productos.cantidad" },
      subtotal_total: { $sum: "$ventas.comprobantes.productos.subtotal" },
      apariciones:    { $sum: 1 }
    }
  },
  {
    $project: {
      _id: 0,
      producto: "$_id.producto",
      tipo: "$_id.tipo",
      cantidad_total: 1,
      subtotal_total: { $round: ["$subtotal_total", 2] },
      apariciones: 1
    }
  },
  {
    $sort: { subtotal_total: -1, cantidad_total: -1 }
  }
]).toArray();

// -----------------------------------------------------------------------------
// Consulta 12. Días con alertas críticas por encima de un umbral
// -----------------------------------------------------------------------------
db.reportes_diarios.aggregate([
  {
    $match: {
      "indicadores.alertas_criticas": { $gte: 1 }
    }
  },
  {
    $project: {
      _id: 0,
      id_empresa: 1,
      empresa: "$empresa.nombre",
      fecha_lima: {
        $dateToString: {
          format: "%Y-%m-%d",
          date: "$fecha",
          timezone: "America/Lima"
        }
      },
      nivel_riesgo: 1,
      alertas_criticas: "$indicadores.alertas_criticas",
      alertas_pendientes: "$indicadores.alertas_pendientes"
    }
  },
  {
    $sort: { alertas_criticas: -1, fecha_lima: -1 }
  }
]).toArray();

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
  const consulta = [
    { $match: { "ventas.comprobantes.estado": "Pagado" } },
    { $unwind: "$ventas.comprobantes" },
    { $match: { "ventas.comprobantes.estado": "Pagado" } },
    { $unwind: "$ventas.comprobantes.productos" },
    {
      $group: {
        _id: "$ventas.comprobantes.productos.tipo",
        lineas_vendidas: { $sum: 1 },
        cantidad_total:  { $sum: "$ventas.comprobantes.productos.cantidad" },
        ingreso_total:   { $sum: "$ventas.comprobantes.productos.subtotal" }
      }
    },
    {
      $project: {
        _id: 0,
        tipo_producto: "$_id",
        lineas_vendidas: 1,
        cantidad_total: 1,
        ingreso_total: { $round: ["$ingreso_total", 2] }
      }
    },
    { $sort: { ingreso_total: -1 } }
  ];

  const tiempos = [];
  let filas = [];
  for (let i = 0; i < 6; i++) {
    const inicio = new Date();
    filas = db.reportes_diarios.aggregate(consulta).toArray();
    tiempos.push(new Date() - inicio);
  }
  filas.forEach((d) => print(Object.entries(d).map(([k, v]) => k + ": " + v).join(" | ")));
  print("Tiempos (ms): " + tiempos.join(", ") +
        " -> mediana sin la primera: " + tiempos.slice(1).sort((a, b) => a - b)[2] + " ms");
}
*/
