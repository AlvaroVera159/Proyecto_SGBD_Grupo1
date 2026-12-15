# División del trabajo final (TF1) – Grupo 1

## Resumen

| Integrante | Rol | Tareas propias |
|---|---|---|
| **Alvaro** | Diseño e implementación NoSQL | 3.4.1 Colecciones · 3.4.2 Validación de esquema · 3.4.3 Patrones de modelo de datos · 4.3.2 Scripts de creación y carga en MongoDB |
| **Mauricio** | Evaluación y diagrama NoSQL | 4.1.2 Evaluación y elección del SGBD no relacional · 4.2.2 Diagrama de documentos (Hackolade) · Bibliografía |
| **Renzo** | Evidencias, diagramas y cierre | Capturas de ejecución en SSMS (4.3.1) · Diagrama lógico (3.3.1) · Diagrama físico (4.2.1) · Conclusiones y recomendaciones |
| **José** | Análisis e inventario | 1.3 Segmentos objetivo · 2.1.2 Registro de entrevistas · 2.1.3 Análisis de entrevistas · Excel del inventario de objetos con tabla dinámica |

Además de sus tareas propias, **todos** hacen el [bloque común](#bloque-común-todos-los-integrantes). La asignación de consultas, colecciones y triggers está al final, en [Asignación por área](#asignación-por-área).

---

## Orden de trabajo y dependencias

| Momento | Quién puede avanzar |
|---|---|
| **Desde ya** | José (1.3, 2.1.2, 2.1.3, Excel del inventario) · Mauricio (4.1.2, bibliografía) · Alvaro (3.4.1, 3.4.2, 3.4.3) · Renzo (capturas, diagramas) · Todos: consultas SQL y medición de rendimiento |
| **Cuando Alvaro termine 4.3.2 (MongoDB cargado)** | Mauricio (4.2.2 Hackolade) · Todos: consultas NoSQL |
| **Al final** | Renzo (conclusiones) · Todos: diapositivas y consolidación del Word (APA 7) |

---

## Alvaro – Diseño e implementación NoSQL

| Sección | Qué entregar |
|---|---|
| **3.4.1 Colecciones** | Colecciones identificadas y justificación de por qué cada una es un documento (estructura flexible y dinámica). La guía pide mínimo 2; se recomiendan **4, una por área** (ver [Colecciones NoSQL](#colecciones-nosql)), para que cada integrante tenga sobre qué consultar |
| **3.4.2 Validación de esquema** | `$jsonSchema` de cada colección: tipos, campos obligatorios, valores permitidos (`enum`), mínimos y máximos, patrones |
| **3.4.3 Patrones de modelo de datos** | Patrones usados en cada colección (embedded, subset, referencia, etc.) y por qué se eligieron |
| **4.3.2 Scripts MongoDB** | Script de creación de colecciones con validadores y script de carga de datos de prueba |

---

## Mauricio – Evaluación y diagrama NoSQL

| Sección | Qué entregar |
|---|---|
| **4.1.2 Evaluación y elección del SGBD no relacional** | Comparación de MongoDB con otras opciones (por ejemplo, Cassandra, Couchbase, Firebase) con criterios (escalabilidad, rendimiento, compatibilidad, costo) y evidencia de la instalación de MongoDB |
| **4.2.2 Diagrama de documentos** | Diagrama en **Hackolade** con los campos de cada documento y sus relaciones. Hackolade puede leer la estructura directamente desde MongoDB (ingeniería inversa) una vez que Alvaro cargue los datos |
| **Bibliografía** | Revisar formato APA 7 (sangría francesa) y que haya **al menos 2 fuentes académicas de 2021 en adelante**. Agregar las fuentes de 4.1.2 |

---

## Renzo – Evidencias, diagramas y cierre

| Sección | Qué entregar |
|---|---|
| **4.3.1 Capturas de ejecución** | Capturas legibles en SSMS de la ejecución de `01_creacion_esquema_agritech.sql`, `02_triggers_procedimientos.sql` y `03_carga_datos_agritech.sql` (incluido el reporte diario que devuelve al final), y de la instancia en 4.1.1. **Debe verse el nombre del equipo/servidor** y la base `AgriTechDB` (la rúbrica lo pide). Conectarse a `localhost` |
| **3.3.1 Diagrama lógico** | Generar la imagen desde `Capitulo_3_Diseno_de_Base_de_Datos/diagramas/AgriTechDB_Logico.puml` (extensión PlantUML de VS Code) y guardarla como `image-2.png` en la raíz, que es la imagen que usa el informe |
| **4.2.1 Diagrama físico** | Diagrama en **ERD Editor** (VS Code). Se puede importar el DDL del script 01 en lugar de dibujar las tablas a mano. Debe ser consistente con el diagrama lógico (mismas tablas y nombres). Como referencia está `Capitulo_4_Implementacion_de_base_de_datos/diagramas/AgriTechDB_Fisico.puml`. Reemplazar `imagenes/AgriTechDB_ERD_Fisico.svg` con el diagrama nuevo |
| **Conclusiones y recomendaciones** | Conclusiones del proyecto completo y recomendaciones de mejora. Se escriben al final, cuando las demás partes estén terminadas |

> Renzo expuso el capítulo II: debe **revisar los cambios de José en 2.1.2 y 2.1.3** por si le preguntan.

---

## José – Análisis e inventario

| Sección | Qué entregar |
|---|---|
| **1.3 Segmentos objetivo** | Agregar **características demográficas** e **información estadística de sustento** (Statista, INEI, CENAGRO) de ambos segmentos |
| **2.1.2 Registro de entrevistas** | Completar nombre, apellidos, edad y distrito del entrevistado, el URL del video y el minuto de inicio y duración de la entrevista |
| **2.1.3 Análisis de entrevistas** | Análisis con **sustento estadístico (porcentajes)** de las características objetivas y subjetivas, y el **arquetipo** del segmento |
| **Excel del inventario de objetos** | Inventario de los objetos de la base (tablas, columnas, PK, FK, CHECK, UNIQUE, índices, triggers, procedimientos, funciones) con una **tabla dinámica** por módulo y tipo de objeto |

---

## Bloque común (todos los integrantes)

La nota del trabajo final es **individual**. Cada integrante debe tener su propia evidencia de los criterios de la rúbrica.

| Tarea | Qué entregar |
|---|---|
| **5 consultas SQL** | Sobre su área (ver [Consultas SQL](#consultas-sql)). Entre ellas: **1 procedimiento de reporte** con HAVING, subconsultas y manejo de errores (`TRY…CATCH` + `THROW`), y **1 procedimiento con cursor**, IF-ELSE y manejo de errores. Se escriben en `scripts/04_consultas/<nombre>.sql`, que ya contiene sus consultas base y plantillas comentadas. Se documentan en su subsección de 4.4.1 |
| **Medición y optimización** | Sobre **1** de sus consultas SQL, después de ejecutar `scripts/sqlserver/05_carga_masiva.sql` (crea `AgriTechDB_Masiva` con más volumen de datos): ejecutar con `SET STATISTICS IO, TIME ON` y el plan de ejecución real (Ctrl + M en SSMS), proponer un **índice**, volver a medir y comparar el **antes y después** (lecturas lógicas, tiempo, *scan* vs *seek*). Llenar su fila en la tabla de 4.4.1 E, adjuntar las capturas del plan de ejecución y de las estadísticas (antes y después) e interpretar el resultado |
| **3 consultas NoSQL** | Sobre la colección de su área (ver [Colecciones NoSQL](#colecciones-nosql)). Se escriben en `scripts/04_consultas/<nombre>.js` y sus capturas van en 4.4.2 (los archivos se guardan en `Capitulo_4_Implementacion_de_base_de_datos/imagenes/`) |
| **Comparativa SQL Server vs MongoDB** | Ejecutar **1** consulta, la asignada en la tabla de 4.4.3 en ambos motores, con los datos de `scripts/sqlserver/05_carga_masiva.sql` y `scripts/mongodb/04_carga_masiva.js`. Escribirla al final de su `.sql` y de su `.js` en `scripts/04_consultas/`, llenar su fila de resultados, adjuntar las capturas de SSMS y de Compass, y escribir una conclusión |
| **Triggers de su área** | No los programa, pero **debe saber explicarlos**: qué evento los dispara, qué validan y qué hacen (ver [Triggers](#triggers-a-explicar)) |
| **Diapositivas** | Las de su parte en el PPT del TF1 |

---

## Asignación por área

### Consultas SQL

Cada integrante trabaja sobre los módulos que expuso. Las consultas marcadas como **existentes** ya están en `scripts/04_consultas/<nombre>.sql`; las **nuevas** son temas sugeridos.

| Área | Consulta | Integrante |
|---|---|---|
| Ganadería y genética | 1. Árbol genealógico y detección de consanguinidad (existente) | Alvaro |
| Ganadería y genética | 2. Evolución de ganancia de peso (existente) | Alvaro |
| Ganadería y genética | 3. Eficiencia reproductiva y natalidad (existente) | Alvaro |
| Ganadería y genética | 4. Mortalidad por lote y etapa (nueva, procedimiento con HAVING) | Alvaro |
| Ganadería y genética | 5. Ranking de reproductores por natalidad (nueva, procedimiento con cursor) | Alvaro |
| Agrícola e inventario | 6. Control de stock y alertas de reposición (existente) | Mauricio |
| Agrícola e inventario | 7. Trazabilidad y costo de insumos por parcela (existente) | Mauricio |
| Labores | 8. Productividad laboral y cumplimiento de planificación (existente) | Mauricio |
| Siniestros | 9. Pérdidas por siniestro por cultivo y temporada (nueva, procedimiento con HAVING) | Mauricio |
| Agrícola e inventario | 10. Costo por hectárea recorriendo parcelas (nueva, procedimiento con cursor) | Mauricio |
| Sanidad | 11. Historial clínico y tratamientos sanitarios (existente) | Renzo |
| Alimentación | 12. Desviación de consumo vs. ración recomendada (existente) | Renzo |
| Sanidad | 13. Brotes por poza o lote (nueva, procedimiento con HAVING) | Renzo |
| Sanidad | 14. Costo sanitario por especie (nueva, procedimiento con cursor) | Renzo |
| Incidencias | 15. Incidencias abiertas por responsable (nueva) | Renzo |
| Ventas | 16. Ingresos comerciales por línea de producto (existente) | José |
| Gerencial | 17. Resumen ejecutivo multiempresa (existente) | José |
| Ventas | 18. Clientes más rentables (nueva, procedimiento con HAVING y subconsulta) | José |
| Gerencial | 19. Reporte mensual por empresa (nueva, procedimiento con cursor) | José |
| Ventas | 20. Margen por línea de producto (nueva) | José |

### Colecciones NoSQL

Una colección por área en la base `AgriTechNoSQL`, para que cada integrante haga sus 3 consultas sobre la suya. Ya están creadas y cargadas con `scripts/mongodb/01_creacion_colecciones.js` y `02_carga_datos.js`; su estructura está en la sección 3.4.

| Área | Colección | Contenido | Integrante |
|---|---|---|---|
| Ganadería y sanidad | `historial_animal` | Historial clínico y genealógico de cada animal o lote | Alvaro |
| Agrícola | `bitacora_campo` | Bitácora de campo y siniestros (fotos, datos climáticos) | Mauricio |
| Operación | `incidencias` | Incidencias con comentarios en hilo | Renzo |
| Gerencial | `reportes_diarios` | Snapshots de reportes y ventas | José |

### Consultas NoSQL

Temas de consulta según las colecciones. Los datos cargados permiten resolver todos.

| Área | Consulta | Integrante |
|---|---|---|
| Ganadería y sanidad | Animales tratados por una enfermedad en los últimos meses | Alvaro |
| Ganadería y sanidad | Ganancia de peso promedio por raza | Alvaro |
| Ganadería y sanidad | Ancestros de un animal hasta varias generaciones | Alvaro |
| Agrícola | Siniestros por tipo y mes con la pérdida total | Mauricio |
| Agrícola | Registros de bitácora con helada (temperatura bajo 0 °C) y fotos adjuntas | Mauricio |
| Agrícola | Las 5 parcelas más afectadas por siniestros | Mauricio |
| Operación | Incidencias abiertas agrupadas por prioridad | Renzo |
| Operación | Tiempo promedio de resolución por tipo de incidencia | Renzo |
| Operación | Incidencias con más comentarios o que contienen una palabra clave | Renzo |
| Gerencial | Evolución diaria de ventas por empresa en un rango de fechas | José |
| Gerencial | Productos más vendidos en los reportes | José |
| Gerencial | Días con alertas críticas por encima de un umbral | José |

### Triggers a explicar

Todos están en `scripts/sqlserver/02_triggers_procedimientos.sql` y se describen en 4.3.1 B.

| Área | Trigger | Integrante |
|---|---|---|
| Ganadería y genética | `trg_Empadre_Procesar` (sexo, especie, fecha de parto y consanguinidad) | Alvaro |
| Ganadería y genética | `trg_MovimientoLote_Aplicar` y `trg_MovimientoLote_Inmutable` (cantidad actual y cierre del lote) | Alvaro |
| Ganadería y genética | `trg_Animal_Historial` (trigger histórico) y `trg_Animal_Validar` | Alvaro |
| Ganadería y genética | `trg_Parto_Procesar` y `trg_LoteAnimal_Validar` | Alvaro |
| Inventario | `trg_Kardex_ControlStock` (stock y alerta de reposición) | Mauricio |
| Inventario | `trg_AplicacionInsumo_Validar` y `trg_Consumo_Validar` (salida de almacén) | Mauricio |
| Agrícola y labores | `trg_CicloSiembra_Validar` y `trg_RegistroLabor_Validar` | Mauricio |
| Siniestros | `trg_EventoSiniestro_Alerta` y `trg_AfectacionSiniestro_Procesar` (ciclo siniestrado, bajas y alerta) | Mauricio |
| Sanidad | `trg_Diagnostico_Procesar` y `trg_Tratamiento_Validar` | Renzo |
| Incidencias | `trg_Incidencia_Alerta` | Renzo |
| Multiempresa | Llaves foráneas compuestas, validaciones entre empresas y seguridad a nivel de fila (`seguridad.Politica_Multiempresa`) | Renzo |
| Ventas | `trg_DetalleVenta_Procesar`, `trg_DetalleVenta_Bloquear` y `trg_DetalleVenta_RecalcularMonto` | José |
| Gerencial | `sp_Generar_Reporte_Diario`, `sp_Generar_Alertas_Programadas` y su programación diaria (`06_programar_reporte_diario.bat`) | José |

---

## Al final (entre todos)
- Consolidar el informe en Word con formato **APA 7** (interlineado 1, sangría de 0.5", páginas numeradas, sin viudas ni huérfanas) y exportarlo a PDF.
- Unir las diapositivas del PPT.
- Verificar la nomenclatura de los archivos: `UNI-pre-202602-SW609--<startup>-<report|keynote|performance>-tf1`.
