// =============================================================================
// DESCRIPCIÓN: Crea la base AgriTechNoSQL con sus 4 colecciones, el validador
//   $jsonSchema de cada una y sus índices.
//     * historial_animal  -> Ganadería y sanidad (historial clínico y genealógico)
//     * bitacora_campo    -> Agrícola (bitácora de campo, clima, fotos y siniestros)
//     * incidencias       -> Operación (incidencias con comentarios en hilo)
//     * reportes_diarios  -> Gerencial (snapshot diario de indicadores y ventas)
// =============================================================================

db = db.getSiblingDB("AgriTechNoSQL");
db.dropDatabase();

// -----------------------------------------------------------------------------
// Fragmentos reutilizados en los validadores
// -----------------------------------------------------------------------------
const empresaRef = {
  bsonType: "object",
  description: "Referencia extendida a la empresa (id y nombre copiados de SQL Server)",
  required: ["id_empresa", "nombre"],
  properties: {
    id_empresa: { bsonType: "int", minimum: 1 },
    nombre:     { bsonType: "string", minLength: 3, maxLength: 100 },
    ruc:        { bsonType: "string", pattern: "^[0-9]{11}$" }
  }
};

const personaRef = {
  bsonType: "object",
  required: ["nombre"],
  properties: {
    nombre: { bsonType: "string", minLength: 3, maxLength: 100 },
    cargo:  { bsonType: "string", maxLength: 50 }
  }
};

const numeroNoNegativo = { bsonType: "number", minimum: 0 };

// Crea los índices de una colección a partir de { key, name, ...opciones }
function crearIndices(coleccion, indices) {
  indices.forEach(({ key, ...opciones }) => db.getCollection(coleccion).createIndex(key, opciones));
}

// =============================================================================
// 1. historial_animal (Ganadería y sanidad)
//    Un documento por animal individual o por lote (patrón polimórfico).
// =============================================================================
db.createCollection("historial_animal", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Historial clínico y genealógico de un animal o lote",
      required: ["version_esquema", "id_empresa", "empresa", "tipo_registro", "codigo",
                 "especie", "raza", "sexo", "proposito", "estado", "corral_actual",
                 "pesajes", "eventos_sanitarios", "ultima_actualizacion"],
      properties: {
        version_esquema: { bsonType: "int", minimum: 1, description: "Versión del esquema del documento" },
        id_sql:          { bsonType: ["int", "null"], description: "id_animal o id_lote_animal en AgriTechDB" },
        id_empresa:      { bsonType: "int", minimum: 1 },
        empresa:         empresaRef,
        tipo_registro:   { enum: ["Animal", "Lote"] },
        codigo: {
          bsonType: "string",
          pattern: "^((VAC|CUY|OV)-[0-9]{3}|LOTE-[A-Z]+(-[A-Z0-9]+)+)$",
          description: "Arete del animal (VAC-001) o código del lote (LOTE-CUY-2026-01)"
        },
        especie:   { enum: ["Vacuno", "Cuy", "Ovino"] },
        raza:      { bsonType: "string", minLength: 2, maxLength: 50 },
        sexo:      { enum: ["M", "F", "Macho", "Hembra", "Mixto"] },
        proposito: { enum: ["Carne", "Leche", "Pie de cría", "Doble propósito", "Engorde"] },
        estado:    { enum: ["Vivo", "Muerto", "Vendido", "Descartado", "Activo", "Cerrado"] },
        fecha_nacimiento: { bsonType: "date" },
        corral_actual: {
          bsonType: "object",
          required: ["nombre", "tipo"],
          properties: {
            nombre: { bsonType: "string" },
            tipo:   { enum: ["Establo", "Poza", "Galpón", "Jaula"] }
          }
        },
        genealogia: {
          bsonType: "object",
          required: ["padre", "madre", "ancestros"],
          properties: {
            padre: { bsonType: ["string", "null"] },
            madre: { bsonType: ["string", "null"] },
            ancestros: {
              bsonType: "array",
              description: "Árbol de ancestros precalculado (patrón de árbol con arreglo de ancestros)",
              items: {
                bsonType: "object",
                required: ["codigo", "parentesco", "generacion"],
                properties: {
                  codigo:     { bsonType: "string" },
                  parentesco: { bsonType: "string" },
                  generacion: { bsonType: "int", minimum: 1, maximum: 5 },
                  sexo:       { enum: ["M", "F"] },
                  raza:       { bsonType: "string" }
                }
              }
            }
          }
        },
        lote: {
          bsonType: "object",
          required: ["etapa", "fecha_creacion", "cantidad_inicial", "cantidad_actual", "movimientos"],
          properties: {
            etapa:            { enum: ["Recría", "Engorde", "Reposición"] },
            fecha_creacion:   { bsonType: "date" },
            cantidad_inicial: { bsonType: "int", minimum: 1 },
            cantidad_actual:  { bsonType: "int", minimum: 0 },
            movimientos: {
              bsonType: "array",
              items: {
                bsonType: "object",
                required: ["fecha", "tipo"],
                properties: {
                  fecha:    { bsonType: "date" },
                  tipo:     { enum: ["Muerte", "Venta", "Traslado", "Saca a reproductor", "Descarte"] },
                  cantidad: { bsonType: "int", minimum: 1 },
                  motivo:   { bsonType: "string" }
                }
              }
            }
          }
        },
        pesajes: {
          bsonType: "array",
          description: "Pesajes embebidos (en lotes, peso promedio de una muestra)",
          items: {
            bsonType: "object",
            required: ["fecha", "peso_kg"],
            properties: {
              fecha:           { bsonType: "date" },
              peso_kg:         { bsonType: "number", minimum: 0, exclusiveMinimum: true, maximum: 2000 },
              cantidad_pesada: { bsonType: "int", minimum: 1 },
              observaciones:   { bsonType: "string" }
            }
          }
        },
        resumen_peso: {
          bsonType: "object",
          description: "Valores calculados a partir de los pesajes (patrón de campos calculados)",
          required: ["peso_inicial_kg", "peso_actual_kg", "ganancia_total_kg", "dias", "ganancia_diaria_kg"],
          properties: {
            peso_inicial_kg:    { bsonType: "number", minimum: 0, exclusiveMinimum: true },
            peso_actual_kg:     { bsonType: "number", minimum: 0, exclusiveMinimum: true },
            ganancia_total_kg:  { bsonType: "number" },
            dias:               { bsonType: "int", minimum: 0 },
            ganancia_diaria_kg: { bsonType: "number" }
          }
        },
        eventos_sanitarios: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["fecha", "tipo", "responsable"],
            properties: {
              fecha:            { bsonType: "date" },
              tipo:             { enum: ["Diagnóstico", "Tratamiento"] },
              enfermedad:       { bsonType: ["string", "null"] },
              resultado:        { enum: ["Positivo", "Negativo", "Sospechoso"] },
              tipo_tratamiento: { enum: ["Curativo", "Preventivo", "Vacunación", "Desparasitación", "Vitaminización"] },
              cantidad_animales: { bsonType: "int", minimum: 1 },
              medicamentos: {
                bsonType: "array",
                items: {
                  bsonType: "object",
                  required: ["insumo", "dosis", "unidad"],
                  properties: {
                    insumo: { bsonType: "string" },
                    dosis:  { bsonType: "number", minimum: 0, exclusiveMinimum: true },
                    unidad: { bsonType: "string" }
                  }
                }
              },
              responsable:   { bsonType: "string" },
              observaciones: { bsonType: "string" }
            }
          }
        },
        reproduccion: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["rol", "pareja", "fecha_empadre", "tipo_empadre", "estado_gestacion"],
            properties: {
              rol:                  { enum: ["Padre", "Madre"] },
              pareja:               { bsonType: "string" },
              fecha_empadre:        { bsonType: "date" },
              tipo_empadre:         { enum: ["Monta natural", "Inseminación artificial", "Transferencia embrionaria"] },
              estado_gestacion:     { enum: ["Confirmada", "Fallida", "Pendiente"] },
              fecha_parto_esperada: { bsonType: "date" },
              alerta_consanguinidad: { bsonType: "bool" },
              parto: {
                bsonType: "object",
                required: ["fecha", "crias_vivas", "crias_muertas"],
                properties: {
                  fecha:          { bsonType: "date" },
                  crias_vivas:    { bsonType: "int", minimum: 0 },
                  crias_muertas:  { bsonType: "int", minimum: 0 },
                  peso_camada_kg: { bsonType: "number", minimum: 0 },
                  destino:        { bsonType: "string" }
                }
              }
            }
          }
        },
        historial_ubicacion: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["fecha", "campo", "valor_anterior", "valor_nuevo"],
            properties: {
              fecha:          { bsonType: "date" },
              campo:          { enum: ["corral", "estado"] },
              valor_anterior: { bsonType: "string" },
              valor_nuevo:    { bsonType: "string" }
            }
          }
        },
        ultima_actualizacion: { bsonType: "date" }
      },
      // Patrón polimórfico: cada tipo de documento exige sus propios campos
      oneOf: [
        {
          properties: {
            tipo_registro: { enum: ["Animal"] },
            sexo:          { enum: ["M", "F"] },
            estado:        { enum: ["Vivo", "Muerto", "Vendido", "Descartado"] }
          },
          required: ["fecha_nacimiento", "genealogia"]
        },
        {
          properties: {
            tipo_registro: { enum: ["Lote"] },
            sexo:          { enum: ["Macho", "Hembra", "Mixto"] },
            estado:        { enum: ["Activo", "Cerrado"] }
          },
          required: ["lote"]
        }
      ]
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

crearIndices("historial_animal", [
  { key: { id_empresa: 1, codigo: 1 }, name: "UX_historial_empresa_codigo", unique: true },
  { key: { "eventos_sanitarios.enfermedad": 1, "eventos_sanitarios.fecha": -1 }, name: "IX_historial_enfermedad_fecha" },
  { key: { especie: 1, raza: 1 }, name: "IX_historial_especie_raza" },
  { key: { "genealogia.ancestros.codigo": 1 }, name: "IX_historial_ancestros" }
]);
print("Colección historial_animal creada");

// =============================================================================
// 2. bitacora_campo (Agrícola)
//    Un documento por cada visita o registro de campo en una parcela.
// =============================================================================
db.createCollection("bitacora_campo", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Registro de la bitácora de campo de una parcela",
      required: ["version_esquema", "id_empresa", "empresa", "parcela", "fecha", "tipo_registro",
                 "registrado_por", "clima", "observaciones", "fotos"],
      properties: {
        version_esquema: { bsonType: "int", minimum: 1 },
        id_empresa:      { bsonType: "int", minimum: 1 },
        empresa:         empresaRef,
        parcela: {
          bsonType: "object",
          required: ["id_sql", "nombre", "hectareas"],
          properties: {
            id_sql:    { bsonType: "int", minimum: 1 },
            nombre:    { bsonType: "string" },
            hectareas: { bsonType: "number", minimum: 0, exclusiveMinimum: true, maximum: 1000 },
            ubicacion: { bsonType: "string" }
          }
        },
        ciclo: {
          bsonType: ["object", "null"],
          required: ["cultivo", "fecha_inicio", "estado"],
          properties: {
            id_sql:       { bsonType: "int" },
            cultivo:      { bsonType: "string" },
            fecha_inicio: { bsonType: "date" },
            estado:       { enum: ["En curso", "Finalizado", "Cancelado", "Siniestrado"] }
          }
        },
        fecha:          { bsonType: "date" },
        tipo_registro:  { enum: ["Monitoreo", "Labor", "Cosecha", "Siniestro"] },
        registrado_por: personaRef,
        clima: {
          bsonType: "object",
          required: ["temp_min_c", "temp_max_c", "fuente"],
          properties: {
            temp_min_c:          { bsonType: "number", minimum: -30, maximum: 50 },
            temp_max_c:          { bsonType: "number", minimum: -30, maximum: 50 },
            humedad_relativa_pct: { bsonType: "number", minimum: 0, maximum: 100 },
            precipitacion_mm:    numeroNoNegativo,
            viento_kmh:          numeroNoNegativo,
            fuente:              { enum: ["Estación propia", "SENAMHI", "Observación"] }
          }
        },
        lecturas: {
          bsonType: "array",
          description: "Mediciones variables del suelo o del cultivo (patrón de atributos)",
          items: {
            bsonType: "object",
            required: ["variable", "valor", "unidad"],
            properties: {
              variable: { bsonType: "string" },
              valor:    { bsonType: "number" },
              unidad:   { bsonType: "string" }
            }
          }
        },
        labores: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["labor", "horas"],
            properties: {
              labor:  { bsonType: "string" },
              horas:  { bsonType: "number", minimum: 0, exclusiveMinimum: true, maximum: 24 },
              detalle: { bsonType: "string" }
            }
          }
        },
        cosecha: {
          bsonType: "object",
          required: ["cantidad", "unidad", "calidad"],
          properties: {
            cantidad: { bsonType: "number", minimum: 0, exclusiveMinimum: true },
            unidad:   { enum: ["kg", "t", "saco"] },
            calidad:  { enum: ["Primera", "Segunda", "Tercera", "Descarte"] }
          }
        },
        siniestro: {
          bsonType: "object",
          required: ["tipo", "categoria", "severidad", "porcentaje_dano", "perdida_estimada"],
          properties: {
            id_evento_sql:     { bsonType: ["int", "null"] },
            id_afectacion_sql: { bsonType: ["int", "null"] },
            tipo:              { bsonType: "string" },
            categoria:         { enum: ["Climático", "Geológico/Hídrico", "Biológico", "Otro"] },
            severidad:         { enum: ["Leve", "Moderada", "Grave", "Catastrófica"] },
            porcentaje_dano:   { bsonType: "number", minimum: 0, maximum: 100 },
            cantidad_perdida:  { bsonType: "number", minimum: 0 },
            unidad:            { bsonType: "string" },
            perdida_estimada:  { bsonType: "number", minimum: 0, description: "Soles (S/)" }
          }
        },
        observaciones: { bsonType: "string", minLength: 5 },
        fotos: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["ruta", "descripcion", "tomada_en"],
            properties: {
              ruta:        { bsonType: "string", pattern: "^bitacora/E[0-9]+/[0-9]{4}-[0-9]{2}-[0-9]{2}/.+\\.(jpg|jpeg|png)$" },
              descripcion: { bsonType: "string" },
              tomada_en:   { bsonType: "date" },
              etiquetas:   { bsonType: "array", items: { bsonType: "string" } }
            }
          }
        },
        etiquetas: { bsonType: "array", items: { bsonType: "string" } }
      },
      // Un registro de tipo Siniestro debe traer su evaluación; uno de Cosecha, su cantidad
      anyOf: [
        { properties: { tipo_registro: { enum: ["Monitoreo", "Labor"] } } },
        { properties: { tipo_registro: { enum: ["Cosecha"] } },   required: ["cosecha"] },
        { properties: { tipo_registro: { enum: ["Siniestro"] } }, required: ["siniestro"] }
      ]
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

crearIndices("bitacora_campo", [
  { key: { id_empresa: 1, "parcela.id_sql": 1, fecha: -1 }, name: "IX_bitacora_parcela_fecha" },
  { key: { "siniestro.tipo": 1, fecha: 1 }, name: "IX_bitacora_siniestro_fecha",
    partialFilterExpression: { siniestro: { $exists: true } } },
  { key: { "clima.temp_min_c": 1 }, name: "IX_bitacora_temp_min" },
  { key: { "lecturas.variable": 1, "lecturas.valor": 1 }, name: "IX_bitacora_lecturas" }
]);
print("Colección bitacora_campo creada");

// =============================================================================
// 3. incidencias (Operación)
//    Un documento por incidencia, con su hilo de comentarios y cambios de estado.
// =============================================================================
db.createCollection("incidencias", {
  validator: {
    $and: [
      {
        $jsonSchema: {
          bsonType: "object",
          title: "Incidencia operativa con comentarios en hilo",
          required: ["version_esquema", "id_empresa", "empresa", "codigo", "tipo", "prioridad", "estado",
                     "descripcion", "ubicacion", "reportado_por", "responsable", "fecha_reporte",
                     "comentarios", "historial_estados"],
          properties: {
            version_esquema: { bsonType: "int", minimum: 1 },
            id_sql:          { bsonType: ["int", "null"], description: "id_incidencia en AgriTechDB" },
            id_empresa:      { bsonType: "int", minimum: 1 },
            empresa:         empresaRef,
            codigo:          { bsonType: "string", pattern: "^INC-E[0-9]+-[0-9]{4}$" },
            tipo: {
              bsonType: "object",
              required: ["nombre", "prioridad_sugerida"],
              properties: {
                nombre:             { bsonType: "string" },
                prioridad_sugerida: { enum: ["Baja", "Media", "Alta", "Crítica"] }
              }
            },
            prioridad:   { enum: ["Baja", "Media", "Alta", "Crítica"] },
            estado:      { enum: ["Abierta", "En atención", "Cerrada"] },
            descripcion: { bsonType: "string", minLength: 10, maxLength: 500 },
            ubicacion: {
              bsonType: "object",
              required: ["tipo", "nombre"],
              properties: {
                tipo:   { enum: ["Parcela", "Corral", "Almacén", "Otro"] },
                nombre: { bsonType: "string" }
              }
            },
            reportado_por:    personaRef,
            responsable:      personaRef,
            fecha_reporte:    { bsonType: "date" },
            fecha_cierre:     { bsonType: "date" },
            solucion:         { bsonType: "string", minLength: 5 },
            horas_resolucion: { bsonType: "number", minimum: 0, description: "Calculado al cerrar" },
            comentarios: {
              bsonType: "array",
              items: {
                bsonType: "object",
                required: ["autor", "fecha", "texto"],
                properties: {
                  autor:  { bsonType: "string" },
                  fecha:  { bsonType: "date" },
                  texto:  { bsonType: "string", minLength: 1, maxLength: 1000 },
                  adjuntos: {
                    bsonType: "array",
                    items: {
                      bsonType: "object",
                      required: ["ruta", "tipo"],
                      properties: {
                        ruta: { bsonType: "string" },
                        tipo: { enum: ["imagen", "video", "documento"] }
                      }
                    }
                  }
                }
              }
            },
            historial_estados: {
              bsonType: "array",
              minItems: 1,
              items: {
                bsonType: "object",
                required: ["estado", "fecha", "por"],
                properties: {
                  estado: { enum: ["Abierta", "En atención", "Cerrada"] },
                  fecha:  { bsonType: "date" },
                  por:    { bsonType: "string" }
                }
              }
            },
            etiquetas: { bsonType: "array", items: { bsonType: "string" } }
          },
          // Igual que en SQL: una incidencia cerrada exige fecha de cierre y solución
          anyOf: [
            { properties: { estado: { enum: ["Abierta", "En atención"] } } },
            { properties: { estado: { enum: ["Cerrada"] } },
              required: ["fecha_cierre", "solucion", "horas_resolucion"] }
          ]
        }
      },
      // La fecha de cierre no puede ser anterior al reporte
      { $expr: { $or: [
          { $eq: [{ $type: "$fecha_cierre" }, "missing"] },
          { $gte: ["$fecha_cierre", "$fecha_reporte"] }
      ] } }
    ]
  },
  validationLevel: "strict",
  validationAction: "error"
});

crearIndices("incidencias", [
  { key: { id_empresa: 1, codigo: 1 }, name: "UX_incidencias_empresa_codigo", unique: true },
  { key: { estado: 1, prioridad: 1 }, name: "IX_incidencias_estado_prioridad" },
  { key: { "tipo.nombre": 1 }, name: "IX_incidencias_tipo" },
  { key: { descripcion: "text", "comentarios.texto": "text", solucion: "text" },
    name: "TX_incidencias_texto", default_language: "spanish",
    weights: { descripcion: 3, solucion: 2, "comentarios.texto": 1 } }
]);
print("Colección incidencias creada");

// =============================================================================
// 4. reportes_diarios (Gerencial)
//    Snapshot por empresa y día: indicadores, ventas del día y alertas pendientes.
// =============================================================================
db.createCollection("reportes_diarios", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Snapshot diario de una empresa",
      required: ["version_esquema", "id_empresa", "empresa", "fecha", "nivel_riesgo",
                 "indicadores", "ventas", "alertas", "generado_en"],
      properties: {
        version_esquema: { bsonType: "int", minimum: 1 },
        id_empresa:      { bsonType: "int", minimum: 1 },
        empresa:         empresaRef,
        fecha:           { bsonType: "date" },
        nivel_riesgo:    { enum: ["Bajo", "Medio", "Alto"] },
        indicadores: {
          bsonType: "object",
          required: ["alertas_pendientes", "alertas_criticas", "insumos_bajo_minimo", "animales_vivos",
                     "animales_en_lotes", "bajas_del_dia", "partos_proximos_7d", "incidencias_abiertas",
                     "siniestros_activos", "perdidas_siniestro_mes"],
          properties: {
            alertas_pendientes:     { bsonType: "int", minimum: 0 },
            alertas_criticas:       { bsonType: "int", minimum: 0 },
            insumos_bajo_minimo:    { bsonType: "int", minimum: 0 },
            animales_vivos:         { bsonType: "int", minimum: 0 },
            animales_en_lotes:      { bsonType: "int", minimum: 0 },
            bajas_del_dia:          { bsonType: "int", minimum: 0 },
            partos_proximos_7d:     { bsonType: "int", minimum: 0 },
            incidencias_abiertas:   { bsonType: "int", minimum: 0 },
            siniestros_activos:     { bsonType: "int", minimum: 0 },
            perdidas_siniestro_mes: numeroNoNegativo
          }
        },
        ventas: {
          bsonType: "object",
          required: ["total_dia", "cantidad_comprobantes", "comprobantes"],
          properties: {
            total_dia:             numeroNoNegativo,
            cantidad_comprobantes: { bsonType: "int", minimum: 0 },
            comprobantes: {
              bsonType: "array",
              items: {
                bsonType: "object",
                required: ["numero", "tipo", "cliente", "estado", "monto", "productos"],
                properties: {
                  numero:  { bsonType: "string", pattern: "^[FBR][0-9]{3}-[0-9]{6}$" },
                  tipo:    { enum: ["Boleta", "Factura", "Recibo Interno"] },
                  cliente: { bsonType: "string" },
                  estado:  { enum: ["Pagado", "Pendiente", "Anulado"] },
                  monto:   numeroNoNegativo,
                  productos: {
                    bsonType: "array",
                    minItems: 1,
                    items: {
                      bsonType: "object",
                      required: ["tipo", "producto", "cantidad", "unidad", "precio_unitario", "subtotal"],
                      properties: {
                        tipo:            { enum: ["Animal", "Lote", "Cosecha"] },
                        producto:        { bsonType: "string" },
                        cantidad:        { bsonType: "number", minimum: 0, exclusiveMinimum: true },
                        unidad:          { bsonType: "string" },
                        precio_unitario: { bsonType: "number", minimum: 0, exclusiveMinimum: true },
                        subtotal:        numeroNoNegativo
                      }
                    }
                  }
                }
              }
            }
          }
        },
        alertas: {
          bsonType: "array",
          description: "Alertas pendientes del día (subconjunto: las más importantes)",
          maxItems: 10,
          items: {
            bsonType: "object",
            required: ["tipo", "nivel", "mensaje", "fecha"],
            properties: {
              tipo:    { enum: ["Stock", "Sanitaria", "Siniestro", "Incidencia", "Capacidad",
                                "Reproducción", "Consanguinidad", "Agrícola", "Planificación"] },
              nivel:   { enum: ["Info", "Advertencia", "Crítica"] },
              mensaje: { bsonType: "string" },
              fecha:   { bsonType: "date" }
            }
          }
        },
        generado_en: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

crearIndices("reportes_diarios", [
  { key: { id_empresa: 1, fecha: 1 }, name: "UX_reportes_empresa_fecha", unique: true },
  { key: { fecha: 1 }, name: "IX_reportes_fecha" },
  { key: { "indicadores.alertas_criticas": 1 }, name: "IX_reportes_alertas_criticas" },
  { key: { "ventas.comprobantes.productos.producto": 1 }, name: "IX_reportes_productos" }
]);
print("Colección reportes_diarios creada");

// -----------------------------------------------------------------------------
// Resumen
// -----------------------------------------------------------------------------
db.getCollectionInfos().forEach(c => {
  const indices = db.getCollection(c.name).getIndexes().map(i => i.name).join(", ");
  print(`${c.name}: validador=${c.options.validator ? "sí" : "no"} | índices: ${indices}`);
});
