<center>UNIVERSIDAD NACIONAL DE INGENIERÍA</center>
<br>
<center>FACULTAD DE INGENIERÍA INDUSTRIAL Y DE SISTEMAS</center>
<br>
<div align="center">
  <img src="image.png" alt="alt text" width="50%">
</div>
<br>
<center>SW609U Sistemas de Gestión de Base de Datos</center>
<br>
<center>Entregable Final</center>
<br>
<center>DOCENTE: Berrocal Navarro Richard Leonardo</center>
<br>
<center>Participantes del Grupo 1:</center>
<br>
<center> - Chavarria Llamacponcca Renzo Moises </center>
<br>
<center> - Chinchayhuara Pantoja Mauricio Miguel </center>
<br>
<center> - Rojas Sanchez Jose Martin </center>
<br>
<center> - Vera Palacios Alvaro Martin </center>
<br>
<center> 17 de diciembre de 2026 </center>
<br>
<center> 2026 - II </center>

## Student Outcome


**ABET - EAC - Student Outcome 7**  

En el siguiente cuadro se describen las acciones realizadas y los enunciados de conclusiones por parte del grupo, que permiten sustentar el haber alcanzado el logro del ABET EAC - Student Outcome 7:

| Criterio específico | Acciones realizadas | Conclusiones |
| :--- | :--- | :--- |
| **Actualiza conceptos y conocimientos necesarios para su desarrollo profesional y en especial para su proyecto en soluciones de ingeniería de software.** | **Renzo Moises Chavarria Llamacponcca**<br>- TP1: Diseño de la guía de entrevista en 5 bloques, ejecución/análisis de entrevista a Granja D'Alejos, especificación de requisitos funcionales (RF-01 a RF-11) y no funcionales (RNF-01 a RNF-07), y elaboración del Capítulo II en la presentación.<br><br>**Mauricio Miguel Chinchayhuara Pantoja**<br>- TP1: Análisis de segmentos, propuesta de valor, análisis de entrevistas y modelado relacional de los módulos de seguridad multiempresa, personal, agrícola e inventario.<br><br>**Jose Martin Rojas Sanchez**<br>- TP1: Realizar y guiar la entrevista para obtener las verdaderas necesidades del cliente; además de interpretar y aterrizar el modelado al diagrama físico.<br><br>**Alvaro Martin Vera Palacios**<br>- TP1: Formulación de la propuesta tecnológica centrada en el productor agropecuario, coordinación del informe y estructuración del modelo de datos con enfoque en integridad y trazabilidad. | El desarrollo de AgriTech permitió al equipo aplicar fundamentos de ingeniería de software y modelado de bases de datos relacionales a una problemática agropecuaria real. Mediante entrevistas y análisis de requisitos se identificaron necesidades críticas como el control de consanguinidad, la trazabilidad de insumos y el aislamiento multiempresa, estructurando un esquema normalizado que garantiza la integridad de la información. |
| **Reconoce la necesidad del aprendizaje permanente para el desempeño profesional y el desarrollo de proyectos en soluciones de tecnologías de ingeniería de software.** | **Renzo Moises Chavarria Llamacponcca**<br>- TP1: Aplicación de técnicas de levantamiento de requisitos para dominar reglas de negocio pecuarias y agrícolas, validando el flujo operativo antes del diseño lógico y trabajando con control de versiones en GitHub.<br><br>**Mauricio Miguel Chinchayhuara Pantoja**<br>- TP1: Investigación y aplicación de patrones de diseño relacional multiempresa (*multi-tenant*) y reglas de trazabilidad operativa.<br><br>**Jose Martin Rojas Sanchez**<br>- TP1: Aplicar técnicas de elicitación y de escritura de código T-SQL para la implementación en SQL Server.<br><br>**Alvaro Martin Vera Palacios**<br>- TP1: Investigación sobre gestión agropecuaria empírica y aplicación de estándares de documentación técnica y diagramación entidad-relación. | El proyecto evidenció la importancia del aprendizaje continuo para comprender dominios de negocio especializados y traducirlos en soluciones tecnológicas escalables. El equipo fortaleció sus competencias en herramientas colaborativas de control de versiones, modelado lógico/físico y validación de restricciones de integridad referencial. |


# Capítulo I: Introducción

## 1.1.   Startup profile

### 1.1.1.    Descripción del startup

**AgroProyecciones** es una startup agrotecnológica enfocada en el desarrollo de software de gestión integral para granjas y fundos de producción mixta (agrícola y ganadera). Nuestro producto principal es **AgriTech**, un sistema digital diseñado para modernizar y automatizar el control operativo de pequeños y medianos productores. 

A través de nuestra plataforma, resolvemos problemas críticos del día a día, como la asignación de trabajadores a parcelas específicas, la trazabilidad del uso de insumos (semillas, fertilizantes) y el control zootécnico y genético de animales de crianza (vacunos y cuyes). El núcleo de nuestro software se apoya en una arquitectura de datos robusta, permitiendo transformar fundos que operan de manera empírica en negocios eficientes, escalables y respaldados por información exacta.

### 1.1.2.    Perfiles de integrantes del equipo

- Chavarria Llamacponcca Renzo Moises (20231281J): Estudiante de la carrera de Ing de Software en la Universidad Nacional de Ingeniería cursando el 7mo ciclo. Experiencia previa en base de datos sql y lenguajes de programación como python, c, c++ además de diseño web como HTML y css, considero que tengo gran capacidad de analisis y búsqueda de soluciones.

- Chinchayhuara Pantoja Mauricio Miguel (20244112G): Estudiante de la carrera de Ingenieria de Software en la Universidad Nacional de Ingeniería del Sexto Ciclo. Experiencia previa en Base de Datos SQL tales como MYSQL y SQLServer; lenguajes de programación como Python, Java y C++ y la capacidad de analizar casos extensos para un modelamiento de datos con gran cantidad de relaciones y tablas.

- Rojas Sanchez Jose Martin (20244126H): Esduaitnate de la carrera de Ingeniería de Software, 6to ciclo, enfocado directamente en la creación de sistemas web y movil, con proyectos reales y desplegados en estas tecnologías. Además, cuento con experiencia manejando base de datos en producción, modificando reglas de seguridad y RLS's 

- Vera Palacios Alvaro Martin (Código 20234137G): Estudiante de la carrera de Ingeniería de Software en la Universidad Nacional de Ingeniería, con sexto ciclo relativo, experiencia previa en bases de datos relacionales como PostgreSQL, Oracle, MySQL y SQL Server, en lenguajes de programación como Python. Java, C++, C y JavaScript, en frameworks con React y Express.js, con la capacidad de diseñar y estructurar ecosistemas con grandes cantidades de tablas.

<div align="center">
  <img src="foto_traje.jpg" alt="alt text" width="30%">
</div>


## 1.2.   Solution profile

### 1.2.1.    Antecedentes y problemática

### Matriz 5W y 2H

| Pregunta | Respuesta |
|---|---|
| **¿Qué? (What)** | Los fundos agropecuarios administran sus operaciones con cuadernos físicos y memoria, generando islas de información. No pueden rastrear el uso de insumos por parcela, asignar trabajadores de forma eficiente ni controlar la genealogía y reproducción del ganado. |
| **¿Por qué? (Why)** | La falta de digitalización genera "ceguera administrativa": sobrecostos por mala dosificación de insumos, horas-hombre desperdiciadas, consanguinidad en los animales y dificultad para contener enfermedades, lo que limita los márgenes de ganancia. |
| **¿Quién? (Who)** | Principal: empresarios agropecuarios y criadores que poseen parcelas. Secundario: asociaciones, cooperativas, veterinarios y extensionistas. Internamente: usuarios operativos y administrador del sistema. |
| **¿Dónde? (Where)** | En fundos y granjas de pequeños y medianos productores (parcelas de cultivo y corrales de vacunos y cuyes), con acceso desde celular o computadora. |
| **¿Cuándo? (When)** | En la operación diaria y durante todo el ciclo productivo: siembra, uso de insumos, empadre, gestación, engorde, sanidad y venta. |
| **¿Cómo? (How)** | Con AgriTech, un sistema de base de datos relacional que integra parcelas, lotes, animales, genealogía, sanidad, alimentación, producción y ventas, con roles de acceso, reportes, alertas y estructura multiempresa. |
| **¿Cuánto? (How much)** | Inversión inicial acotada al desarrollo del MVP sobre motores gratuitos en etapa inicial (SQL Server Express y MongoDB Community), modelo de licencias o suscripción para otros criadores, y ahorro esperado por menor desperdicio de insumos y mayor valor del ganado en las 2 hectáreas de cultivo. |

#### Problemática Central

La problemática central radica en la ausencia de herramientas de software y la total dependencia de registros manuales (cuadernos físicos y memoria visual) en la administración diaria de los fundos agropecuarios. Esta falta de digitalización genera islas de información que impiden tener una visión completa del negocio.

Al no contar con un sistema que integre ambas áreas (agricultura y ganadería), los productores son incapaces de rastrear el uso exacto de insumos en sus hectáreas, correlacionar la producción de forraje con la alimentación del ganado, o mantener un control genético y reproductivo estricto para especies de rápida multiplicación (como los cuyes). Esta desconexión operativa provoca una "ceguera administrativa" que oculta ineficiencias, dificulta la contención de enfermedades y frena el crecimiento comercial de la granja.

### 1.2.2.    Propuesta de valor


<table border="1" width="100%">
  <tr>
    <td><b>Problema del Negocio:</b><br>Las granjas agropecuarias sufren fugas de capital y pérdida de valor comercial debido a procesos ineficientes y no estandarizados. Al carecer de un software de gestión, el negocio asume sobrecostos constantes por la mala dosificación de insumos, horas-hombre desperdiciadas en la asignación de labores en las parcelas, y una fuerte devaluación de sus animales por la consanguinidad (cruce entre familiares) o mala rotación genética, limitando severamente sus márgenes de ganancia.</td>
    <td rowspan="2"><b>Soluciones Propuestas:</b><br>Implementar <b>AgriTech</b>, un sistema de gestión de base de datos relacional, seguro y escalable, que integre el registro de parcelas, lotes, animales, genealogía, reproducción, sanidad, alimentación, peso, producción, mortalidad y ventas. La base de datos permitirá relacionar cada animal con su parcela, lote e historial productivo y sanitario, garantizando integridad referencial. Incluirá roles y permisos de acceso, reportes de producción y rentabilidad, alertas sanitarias y reproductivas, respaldo de información y una estructura multiempresa que permita al empresario ofrecer la solución a otros criadores de su rubro</td>
    <td><b>Resultados del Negocio:</b><br>Mediante la implementación de nuestro software, AgroProyecciones espera que las granjas obtengan los siguientes resultados cuantificables:
    <ul>
      <li><b>Reducción de sobrecostos operativos:</b> Disminución en la pérdida y desperdicio de insumos agrícolas y veterinarios mediante un control estricto de inventarios vinculados a parcelas y corrales.</li>
      <li><b>Incremento del valor del ganado:</b> Aumento en los índices de natalidad sana y mejora en las métricas de engorde gracias al monitoreo genético y rotación inteligente de toros, vacas y cuyes.</li>
      <li><b>Eficiencia operativa unificada:</b> Eliminación del uso de papel y cuadernos, logrando que el productor pueda auditar el rendimiento de sus trabajadores y el estado de sus 2 hectáreas de cultivo en tiempo real desde una sola plataforma.</li>
    </ul></td>
  </tr>
  <tr>
    <td><b>Usuarios:</b><br>Empresarios agropecuarios y criadores de animales de ganado que poseen parcelas, y que buscan mejorar el rastreo de sus animales sin abandonar el conocimiento adquirido por experiencia. Usuarios operativos: responsables de la crianza que registran datos diarios. Usuarios técnicos: veterinarios y extensionistas que consultan historiales. Usuario administrador: gestiona usuarios, roles, reportes y licencias del sistema.</td>
    <td><b>Resultados y Beneficios del Usuario:</b><br>El empresario podrá conocer el historial reproductivo, sanitario y productivo de cada animal, tomar decisiones basadas en datos y respaldar su método empírico con información organizada. Podrá detectar oportunamente enfermedades, mejorar la alimentación y aumentar la productividad. Además, podrá ofrecer el sistema a otros criadores de su rubro, generando ingresos adicionales y posicionándose como referente en la facilitación de información para la crianza de animales de ganado</td>
  </tr>
  <tr>
    <td><b>Hipótesis:</b><br>
    <ul>
      <li><b>Hipótesis de Adopción y Eficiencia:</b> Creemos que al proveer a los empresarios y operarios agrícolas una interfaz sencilla para registrar insumos y labores por parcela en lugar de cuadernos físicos, se reducirá el desperdicio de insumos en un 20%. Sabremos que tuvimos éxito cuando el 85% de las labores diarias sean registradas digitalmente durante el primer mes de uso.</li>
      <li><b>Hipótesis de Control Zootécnico:</b> Creemos que al incorporar un control genealógico con alertas automáticas de consanguinidad para vacunos y cuyes, aumentará la tasa de crías sanas y el valor comercial del ganado. Sabremos que tuvimos éxito cuando los cruces consanguíneos involuntarios se reduzcan a 0% y la supervivencia de crías aumente en un 15%.</li>
      <li><b>Hipótesis de Escalabilidad y Negocio:</b> Creemos que al estructurar el sistema con capacidades multiempresa y reportes de rentabilidad, los empresarios agropecuarios estarán dispuestos a pagar un modelo de suscripción o licencia y comercializar la solución a otros criadores del rubro. Sabremos que tuvimos éxito cuando al menos 3 granjas piloto decidan contratar el servicio tras el período de evaluación.</li>
    </ul></td>
    <td><b>¿Qué es lo primero y más importante a saber?:</b><br>
    <ul>
      <li><b>Disposición y facilidad de adopción operativa:</b> Determinar si los trabajadores y operarios de campo (con fuerte arraigo en prácticas empíricas y baja familiaridad digital) realmente utilizarán la plataforma de manera constante y sin fricción para registrar labores diarias, o si el ingreso de datos será percibido como una sobrecarga de trabajo.</li>
      <li><b>Viabilidad de la información genealógica inicial:</b> Identificar si los criadores poseen suficiente trazabilidad histórica o datos confiables para poblar el registro inicial de parentesco de sus animales de crianza y validar la efectividad de las alertas reproductivas.</li>
      <li><b>Disposición real de pago y valor percibido:</b> Confirmar si el ahorro operativo generado en insumos y la reducción de pérdidas en animales son lo suficientemente tangibles como para que el productor justifique la inversión en licencias del software.</li>
    </ul></td>
    <td><b>¿Cuál es la menor cantidad de trabajo que necesitamos para aprender algo muy importante?:</b><br>
    <ul>
      <li><b>Desarrollo de un MVP Core (Prototipo funcional mínimo):</b> Construir una versión ligera y accesible desde celular/computadora centrada únicamente en dos flujos esenciales:
        <ol>
          <li>Formulario simplificado para el registro diario de insumos aplicados a una parcela específica.</li>
          <li>Ficha zootécnica elemental con verificación instantánea de parentesco (evitar consanguinidad) al programar un cruce o empadre.</li>
        </ol>
      </li>
      <li><b>Prueba piloto de campo (2 a 3 semanas):</b> Desplegar este MVP en un entorno controlado (las 2 hectáreas de cultivo y un corral piloto de cuyes o vacunos) con un operario clave y el empresario agropecuario.</li>
      <li><b>Mecanismos de medición y aprendizaje directo:</b> Evaluar la tasa de registro efectivo frente al cuaderno tradicional, registrar el tiempo invertido por carga de datos y realizar entrevistas cortas in situ para identificar bloqueos de usabilidad antes de invertir recursos en módulos avanzados o multiempresa.</li>
    </ul></td>
  </tr>
</table>


## 1.3.   Segmentos objetivo 

### 1.3.1. Segmento objetivo principal: empresarios agropecuarios y criadores con parcelas

El segmento objetivo principal está conformado por pequeños y medianos empresarios agropecuarios y criadores que conducen parcelas agrícolas junto con crianza de ganado (principalmente vacunos y cuyes), y que actualmente gestionan su producción a partir de experiencia empírica, cuadernos físicos o registros dispersos. Estos usuarios requieren consolidar en un solo sistema el control de reproducción, genealogía, alimentación, sanidad, pesaje, mortalidad, labores y ventas, además de contar con una plataforma escalable para ofrecerla posteriormente a otros productores del rubro.

**Características demográficas y sustento estadístico (INEI y MIDAGRI):**

- **Estructura predial y predominio de la pequeña propiedad:** Según los resultados definitivos del **IV Censo Nacional Agropecuario (IV CENAGRO)** del Instituto Nacional de Estadística e Informática (**INEI**), en el Perú existen **2 213 506** productores con unidades agropecuarias con tierra, de los cuales el **81,8 %** (alrededor de 1,81 millones) conduce unidades de **hasta 5,0 hectáreas** (INEI, 2013). Asimismo, la **Encuesta Nacional Agropecuaria (ENA)** confirma que el **95,4 %** de las unidades agropecuarias del país corresponde a la **agricultura familiar** (INEI, 2025).
- **Perfil etario, nivel educativo y tenencia:** De acuerdo con la ENA del **INEI**, el segmento presenta un marcado envejecimiento poblacional: el **34,4 %** de los productores tiene entre 50 y 64 años y el **25,7 %** supera los 65 años, frente a apenas un **8,7 %** de productores jóvenes. En cuanto a escolaridad, el **49,4 %** cuenta solo con educación primaria y el **11,2 %** no posee nivel educativo formal; además, aunque el **70,8 %** es propietario de al menos una parcela, solo el **16,1 %** de quienes declaran título tiene su predio inscrito en Registros Públicos (INEI, 2025). Este perfil sustenta directamente el requisito de usabilidad (**RNF-03**) para diseñar flujos simples e intuitivos.
- **Brecha de conectividad y gestión empírica:** Si bien la telefonía móvil se ha extendido en zonas rurales, la conectividad continua a internet fijo o banda ancha en los hogares rurales del país ronda apenas el **20 %** según las mediciones TIC del **INEI**, lo que perpetúa la dependencia de cuadernos físicos y retrasa el análisis de costos, rendimientos y pérdidas sanitarias o climáticas.
- **Peso productivo de cuyes y vacunos:** Según cifras oficiales del Ministerio de Desarrollo Agrario y Riego (**MIDAGRI**) respaldadas por la ENA, la población nacional de cuyes supera los **25 millones de ejemplares** (con un crecimiento del **7,8 %** frente al promedio previo de 23,2 millones) y una producción cercana a **22 000 toneladas anuales** de carne; cerca del **57 %** de los productores agropecuarios del país participa en esta crianza —involucrando a más de **800 000 productores/familias**—, con fuerte concentración en Cajamarca, Cusco, Áncash, Apurímac, Junín, Lima, Arequipa y Huancavelica (MIDAGRI, s. f.; INEI, 2025). En ganadería bovina, el Perú cuenta con aproximadamente **5,8 millones de cabezas de ganado vacuno**, concentradas en un **73 %** en la Sierra, con **63,9 %** de ganado criollo seguido de razas como **Brown Swiss (17,6 %)** y **Holstein (10,3 %)**, y alrededor de **428 782** productores dedicados a la producción de carne vacuna (MIDAGRI, s. f.).

### 1.3.2. Segmento objetivo secundario: asociaciones, cooperativas y técnicos agropecuarios

Como segmento secundario se consideran las asociaciones, cooperativas y otros criadores de cuyes o vacunos que necesitan sistematizar sus registros productivos para acceder a mejores mercados, créditos o certificaciones. También incluye a médicos veterinarios, técnicos y extensionistas agropecuarios que asesoran a múltiples fundos y requieren consultar historiales clínicos, reproductivos y alimenticios centralizados. Adicionalmente, la arquitectura multiempresa permite que el empresario principal comercialice licencias de acceso a otros productores y organizaciones de su rubro.

**Características y sustento estadístico (INEI y MIDAGRI):**

- **Baja asociatividad formal:** Según la **ENA del INEI**, solo el **6,7 %** de los productores agropecuarios a nivel nacional pertenece a alguna organización agraria (cooperativas, asociaciones de productores o comités), alcanzando una mayor proporción en la Selva (**12,9 %**) respecto de la Sierra y la Costa (INEI, 2025). La digitalización compartida mediante un esquema multiempresa resulta clave para fortalecer la gestión administrativa de estas organizaciones emergentes.
- **Brecha crítica de asistencia técnica y capacitación:** De acuerdo con la **ENA del INEI**, únicamente entre el **3,8 % y 4,0 %** de los productores agropecuarios recibe asistencia técnica formal y alrededor del **6,6 %** accede a capacitaciones productivas (INEI, 2025), pese a que en los relevamientos censales más del **90 %** de los productores declara necesitar asistencia técnica para mejorar sus rendimientos (INEI, 2013). Esta brecha genera una demanda directa de herramientas que permitan a veterinarios, extensionistas y programas sectoriales del **MIDAGRI** (como **AGROIDEAS** y **AGRO RURAL**) monitorear a distancia el estado sanitario y genealógico de múltiples granjas.

| Segmento | Actores clave | Indicadores oficiales de respaldo (INEI / MIDAGRI) | Necesidad atendida por AgriTech |
| :--- | :--- | :--- | :--- |
| **Principal** | Pequeños y medianos empresarios agropecuarios y criadores con parcelas (cultivos + vacunos/cuyes) | 2 213 506 productores con tierra; 81,8 % con ≤ 5 ha; 95,4 % agricultura familiar; 60,1 % ≥ 50 años; 49,4 % con primaria; ~57 % cría cuyes (> 25 M cabezas); ~5,8 M vacunos (73 % en Sierra) | Reemplazar cuadernos físicos por control integrado de parcelas, insumos, genealogía (consanguinidad), sanidad y ventas |
| **Secundario** | Asociaciones, cooperativas, otros criadores, médicos veterinarios y extensionistas | 6,7 % de asociatividad nacional (12,9 % en Selva); 3,8 %–4,0 % con asistencia técnica y 6,6 % con capacitación frente a > 90 % de demanda censal | Aislamiento multiempresa para comercializar licencias e historiales clínicos/productivos centralizados para asesoría técnica |

# Capítulo II: Recopilación y análisis de requisitos

## 2.1 Entrevistas

### 2.1.1 Diseño de entrevistas

Para poder validar todo lo hablado en el capítulo I, se ha buscado realizar la entrevista a un dueño o administrador de una granja.

Para ello se ha desarrollado distintos bloques enfocados en distintos temas donde se plantearon las siguientes preguntas:

#### - Bloque 1: Contexto Operativo y Estructura del Negocio
- ¿Cómo está organizada físicamente la granja actualmente (hectáreas de cultivo, galpones de cuyes, pozas, establos, etc)?

- ¿Qué personal labora en el fundo y cómo se delegan o supervisan las tareas diarias (cuadernos, indicaciones verbales, WhatsApp)?

- ¿Cuáles son los principales cuellos de botella administrativos o pérdidas económicas que experimenta en el día a día?

#### - Bloque 2: Cultivos, Parcelas e Insumos Agrícolas
- ¿Cómo registran el stock y la aplicación de insumos (semillas, fertilizantes, pesticidas) por cada lote o parcela?

- ¿Existe una relación directa entre las cosechas de forraje y la alimentación del ganado/cuyes, o se maneja como un inventario independiente?

#### - Bloque 3: Crianza de Cuyes y Programa de Mejora Genética (Eje Central)
- ¿Cómo identifican individualmente o por lote a los reproductores y reproductores élite (aretes, muescas, tatuaje, placas en pozas)?

- ¿Qué líneas manejan (Perú, Andina, Inti, criollos)? ¿Cuentan hoy con historial escrito de padres/abuelos para evitar la consanguinidad?

- ¿Qué datos registran al momento de la parición (tamaño de camada, crías vivas/muertas, peso al destete)?

- ¿Bajo qué parámetros seleccionan a los cuyes destinados a pie de cría (mejora genética) frente a los destinados a beneficio/carne (ganancia diaria de peso, prolificidad, conformación)?

- ¿Cómo controlan las bajas (mortalidad), causas comunes y los tratamientos sanitarios preventivos o curativos?

#### - Bloque 4: Ganado Vacuno
- ¿Cuál es el propósito del hato vacuno (leche, carne, doble propósito)?

- ¿Qué eventos veterinarios requieren registrar de forma mandatoria (vacunas, desparasitaciones, control mastitis, inseminación/monta natural)?

#### - Bloque 5: Adopción Tecnológica y Requisitos No Funcionales (BD & App)
- ¿Los trabajadores que registran labores usan smartphones personales o se designará un dispositivo central?

- ¿Qué reporte o resumen le gustaría ver cada mañana para tomar decisiones antes de iniciar la jornada (alertas de empadre, stock bajo, costos de insumos)?


### 2.1.2 Registro de entrevistas

#### 2.1.2.1 Ficha Técnica de la Entrevista 1

- **Entrevistado:** Demetrio Rojas – Dueño / Administrador de la Granja D'Alejos.
- **Entrevistadores:** Equipo de AgroProyecciones.
- **Objetivo principal:** Levantar las reglas de negocio, entidades, atributos, flujos operativos y métricas críticas de la granja (ganado vacuno, cuyes, cultivos y mejora genética) para diseñar la base de datos relacional y validar las hipótesis del MVP.
- **Modalidad:** Virtual con grabación autorizada.
- **Link de Entrevista:** https://drive.google.com/file/d/1qtcShp3ZaVf1Kd2DCxAVF852t-Jcdkq-/view

![alt text](image-1.png)

#### 2.1.2.2. Estructura y Cronograma de la Sesión 1
|Fase|Duración|Objetivo|
|---|---|---|
|I. Introducción y Apertura|5 min|Encuadre del proyecto, agradecimiento y solicitud de consentimiento para grabar|
|II. Contexto General y Estructura del Fundo|10 min|Dimensionamiento de parcelas, corrales y personal.|
|III. Módulo Agrícola y Manejo de Insumos|10 min|Trazabilidad de siembra, fertilización, forraje y labores.|
|IV. Módulo Zootécnico: Cuyes y Mejora Genética|15 min|Identificación, líneas genéticas, empadres, consanguinidad y camadas.|
|V. Módulo Pecuario: Ganado Vacuno|8 min|Control de ganado, sanidad, pesaje y alimentación.|
|VI. Viabilidad Técnica, Usabilidad y Cierre|12 min|Dispositivos disponibles, conectividad, expectativas y acuerdos de MVP.|

#### 2.1.2.3 Ficha Técnica de la Entrevista 2

- **Entrevistado:** Jorge Rojas – Técnico en Jefe de la Granja D'Alejos (56 años, distrito de San Jerónimo, Cusco).
- **Entrevistadores:** Equipo de AgroProyecciones.
- **Fecha:** 23 de noviembre de 2026.
- **Inicio y duración en grabación:** Inicio en el minuto 0:30, con una duración total de 15 minutos.
- **Objetivo principal:** Validar el flujo operativo diario desde la perspectiva técnica en campo (control sanitario, dosificación de tratamientos, raciones alimenticias, manejo de lotes/pozas y registro móvil en galpones) y recoger requerimientos del usuario técnico.
- **Modalidad:** Virtual con grabación autorizada.
- **Link de Entrevista:** https://youtu.be/G3XpaJCpD4E

#### 2.1.2.4. Estructura y Cronograma de la Sesión 2
|Fase|Duración|Objetivo|
|---|---|---|
|I. Apertura y Rol Técnico|1 min|Presentación del entrevistado, contexto de su labor como Técnico en Jefe y validación del alcance.|
|II. Control Sanitario y Tratamientos|4 min|Registro de diagnósticos, brotes en pozas, dosis de medicamentos y seguimiento clínico.|
|III. Alimentación, Pesaje y Lotes|4 min|Estandarización de raciones por etapa, control de conversión alimenticia y movimientos de lote.|
|IV. Registro Operativo en Campo y Alertas|4 min|Uso de dispositivos móviles en galpones, alertas de stock mínimo e incidencias.|
|V. Cierre|2 min|Priorización de reportes diarios para el equipo técnico y acuerdos finales.|

### 2.1.3 Análisis de entrevistas

A partir de las dos entrevistas realizadas —la primera a **Demetrio Rojas** (gerente y propietario de la Granja D'Alejos, segmento principal) y la segunda a **Jorge Rojas** (Técnico en Jefe de la Granja D'Alejos, perfil técnico-operativo)— se identificaron patrones convergentes respecto a las necesidades, dificultades y expectativas frente a la gestión integral del fundo. Ambos entrevistados coinciden (100 %) en que la operación combina cultivos forrajeros (2 hectáreas de alfalfa) con crianza de vacunos de doble propósito y cuyes con mejoramiento genético, apoyándose en un equipo reducido y tareas calendarizadas.

En primer lugar, se evidenció que la principal dificultad operativa radica en la dependencia de registros manuales. En la primera entrevista se señaló que los datos de nacimientos, pesos, destetes, sexado y mortalidad se anotan en cuadernos físicos, provocando una "ceguera administrativa" que retrasa decisiones hasta por 15 o 30 días. En la segunda entrevista, Jorge Rojas confirmó este problema desde el trabajo diario en campo: al no contar con un registro digital centralizado, el historial de tratamientos sanitarios, dosis aplicadas y traslados entre pozas queda fragmentado entre anotaciones del personal de turno, elevando el riesgo de repetir medicamentos o subdosificar animales.

En segundo lugar, ambos entrevistados (100 %) destacaron la criticidad del control zootécnico, genético y sanitario. Demetrio Rojas enfatizó la necesidad de evitar cruces consanguíneos entre líneas o razas, ya que detectar si un problema de natalidad proviene del macho o de las hembras toma hasta un año de prueba y error. Por su parte, Jorge Rojas profundizó en la necesidad de vincular cada diagnóstico (como brotes de salmonelosis en cuyes o mastitis en vacunos) con la salida real de medicamentos del almacén y de estandarizar las raciones de forraje y concentrado según la etapa productiva (lactancia, recría y engorde) para detectar desviaciones de consumo oportunamente.

En tercer lugar, respecto a la adopción tecnológica y las alertas tempranas, los dos entrevistados subrayaron que la solución debe ser intuitiva y usable desde teléfonos móviles en los propios corrales y parcelas, evitando que los operarios tengan que transcribir apuntes al final de la jornada. Jorge Rojas resaltó como prioridad contar con alertas automáticas de stock mínimo de insumos veterinarios, partos próximos e incidencias operativas, mientras que Demetrio Rojas valoró los reportes consolidados diarios y la información oportuna ante cambios climáticos bruscos.

De este modo, la segunda entrevista permitió validar los requerimientos del perfil técnico-operativo que interactúa directamente con los módulos de sanidad, alimentación, inventario e incidencias. A partir de ambos levantamientos se consolidan dos arquetipos complementarios: **"El empresario agropecuario empírico"** (orientado a la rentabilidad, control genético y toma de decisiones gerenciales) y **"El técnico agropecuario de campo"** (enfocado en la trazabilidad clínica, dosificación exacta de insumos, raciones y respuesta rápida ante alertas diarias).



## 2.2 Requisitos

### 2.2.1. Requisitos Funcionales

| Código | Nombre | Descripción |
| :--- | :--- | :--- |
| **RF-01** | Gestión Agrícola | El sistema debe permitir el registro y control de parcelas de cultivo.|
| **RF-02** | Trazabilidad de Insumos | El software debe registrar de manera exacta el uso y dosificación de insumos agrícolas (semillas, fertilizantes) vinculándolos a cada parcela. |
| **RF-03** | Control Zootécnico | El sistema debe permitir el registro de perfiles individuales o por lotes de animales, rastreando su peso, crecimiento y mortalidad. |
| **RF-04** | Registro Genealógico | El sistema debe mantener un registro exacto del parentesco (línea de ascendencia y descendencia) de cada animal registrado en la granja. |
| **RF-05** | Alertas Reproductivas | El sistema debe evaluar el parentesco y generar alertas automáticas al programar empadres para prevenir cruces con consanguinidad. |
| **RF-06** | Control Sanitario | El sistema debe mantener el historial clínico de los animales, registrando enfermedades diagnosticadas, tratamientos aplicados y vacunas. |
| **RF-07** | Gestión de Alimentación | El sistema debe permitir el registro y asignación de esquemas de alimentación (raciones y consumo de forraje) para cada animal o lote. |
| **RF-08** | Generación de Reportes | El sistema debe generar reportes automáticos y cuadros de mando sobre las métricas de producción y la rentabilidad general de la granja. |
| **RF-09** | Registro de Ventas | El sistema debe contar con un módulo transaccional para registrar las ventas finales de los animales y cultivos. |
| **RF-10** | Gestión de Accesos | El sistema debe incluir un módulo para la administración de usuarios y roles con permisos específicos (administrador, operarios de campo, veterinarios). |
| **RF-11** | Módulo Multiempresa | El software debe contar con aislamiento de datos por cuenta (multi-tenant) para que el empresario principal pueda comercializar licencias a otros criadores. |
| **RF-12** | Gestión de Siniestros | El sistema debe mantener un catálogo de siniestros (heladas, sequías, granizadas, huaicos, plagas, epizootias, entre otros) y el historial de los eventos ocurridos en cada empresa, registrando qué parcelas, cultivos, corrales, lotes o animales afectó, el porcentaje de daño y la pérdida estimada. |
| **RF-13** | Registro de Incidencias | El sistema debe permitir reportar incidencias operativas (fallas de riego, daños de infraestructura, ingreso de depredadores, entre otras), asignarles un responsable y una prioridad, y registrar su solución y fecha de cierre. |
| **RF-14** | Alertas y Reporte Diario | El sistema debe procesar automáticamente los datos registrados para generar alertas (stock bajo, brotes sanitarios, siniestros, incidencias críticas, capacidad de corrales, partos próximos, actividades vencidas) y un reporte diario por empresa con su nivel de riesgo, para apoyar la toma de decisiones del productor. |

### 2.2.2. Requisitos No Funcionales

| Código | Nombre | Descripción |
| :--- | :--- | :--- |
| **RNF-01** | Rendimiento | El sistema debe procesar las consultas de los reportes de producción (cruces entre parcelas, animales e insumos) y mostrar la información en pantalla en un tiempo máximo de 1 segundo bajo condiciones de carga normal. |
| **RNF-02** | Integridad de Datos | Se debe garantizar la coherencia estricta entre animales, parcelas y su historial, sin redundancias. |
| **RNF-03** | Usabilidad | La interfaz debe ser intuitiva y guiada, permitiendo que operarios de campo sin experiencia tecnológica avanzada registren insumos o tareas. |
| **RNF-04** | Adaptabilidad | Las vistas del sistema deben renderizarse y funcionar correctamente en los dispositivos disponibles. |
| **RNF-05** | Seguridad de Acceso | El sistema debe encriptar las credenciales de los usuarios y bloquear el acceso a módulos no autorizados según el rol asignado. |
| **RNF-06** | Respaldo de Información | El sistema debe ejecutar copias de seguridad (backups) automáticas de manera diaria para salvaguardar todos los registros operativos y comerciales de las granjas. |
| **RNF-07** | Escalabilidad | La arquitectura backend y de base de datos debe soportar el crecimiento continuo del esquema multiempresa sin que el tiempo de respuesta de las consultas supere los 2 segundos. |
| **RNF-08** | Procesamiento Automático | Las reglas de negocio que dependen de varias tablas deben validarse en la propia base de datos (restricciones y triggers), de modo que ningún registro incoherente pueda guardarse aunque provenga de otra aplicación. |

### 2.2.3. Reglas de Negocio

Cada regla de negocio se implementa en la base de datos mediante una restricción (`CHECK`, `UNIQUE`, `FOREIGN KEY`), un trigger o un procedimiento almacenado. Los scripts se describen en la sección 4.3.

| Código | Regla de negocio | Implementación en la base de datos |
| :--- | :--- | :--- |
| **RN-01** | Cada empresa solo puede ver y modificar sus propios datos, y ningún registro puede relacionar datos de dos empresas distintas. | Columna `id_empresa`, llaves foráneas compuestas `(id_empresa, id_x)`, validaciones en los triggers y seguridad a nivel de fila (`seguridad.Politica_Multiempresa`) |
| **RN-02** | Un usuario del sistema corresponde como máximo a un trabajador, y un trabajador tiene como máximo una cuenta de usuario. | Índice único filtrado `UX_Usuario_Trabajador` |
| **RN-03** | El RUC tiene 11 dígitos y el DNI 8 dígitos; los documentos, correos, nombres de usuario y códigos no se repiten dentro de una empresa. | `CHECK` de formato y restricciones `UNIQUE` |
| **RN-04** | Una labor no puede registrarse con fecha anterior al ingreso del trabajador ni superar 24 horas, y el trabajador y la labor deben ser de la misma empresa. | `CHECK` de horas y `trg_RegistroLabor_Validar` |
| **RN-05** | Una actividad planificada cuya fecha pasó sin completarse se marca como vencida y se alerta. | `sp_Generar_Alertas_Programadas` |
| **RN-06** | El área sembrada de un ciclo no puede superar el tamaño de la parcela, y la suma de los ciclos en curso de una parcela tampoco. | `trg_CicloSiembra_Validar` |
| **RN-07** | Una parcela está "En uso" mientras tenga algún ciclo en curso y "Disponible" en caso contrario (salvo que esté inactiva). | `trg_CicloSiembra_Validar` |
| **RN-08** | Un ciclo en curso no tiene fecha de fin real; un ciclo finalizado, cancelado o siniestrado sí la tiene. Si un ciclo supera su fecha de fin esperada, se alerta. | `CHECK CK_CicloSiembra_EstadoFecha` y `sp_Generar_Alertas_Programadas` |
| **RN-09** | La cosecha se registra en kg, t o sacos y con una calidad de Primera, Segunda, Tercera o Descarte. | `CHECK` de unidad y calidad |
| **RN-10** | El padre de un animal debe ser macho y la madre hembra, ambos de la misma especie que la cría y nacidos antes que ella. | `CHECK` de autorreferencia y `trg_Animal_Validar` |
| **RN-11** | Un animal vivo no tiene fecha ni causa de baja; un animal muerto, vendido o descartado debe tener fecha de baja. | `CHECK CK_Animal_Baja` |
| **RN-12** | Todo cambio de corral o de estado vital de un animal queda registrado con el valor anterior, el nuevo, la fecha y el usuario. | Trigger histórico `trg_Animal_Historial` |
| **RN-13** | Si un corral supera su capacidad máxima (animales individuales más animales en lotes), se genera una alerta. | `trg_Animal_Validar` y `trg_LoteAnimal_Validar` |
| **RN-14** | Un lote se crea con su cantidad actual igual a la inicial; después, la cantidad actual solo cambia con un movimiento de lote (muerte, venta, saca a reproductor o descarte), nunca queda negativa y el lote se cierra al llegar a cero. Un traslado cambia el corral del lote. | `CHECK`, `trg_LoteAnimal_Validar` y `trg_MovimientoLote_Aplicar` |
| **RN-15** | Los movimientos de lote son un registro histórico: no se modifican ni se eliminan. | `trg_MovimientoLote_Inmutable` |
| **RN-16** | Un pesaje por lote registra el peso promedio de una muestra e indica cuántos animales se pesaron; no se repite el pesaje de un mismo animal o lote en la misma fecha. | `CHECK CK_ControlPeso_Muestra` e índices únicos filtrados |
| **RN-17** | Un empadre requiere un macho y una hembra vivos, de la misma especie y empresa; la fecha esperada de parto es la fecha del empadre más los días de gestación de la especie. | `trg_Empadre_Procesar` |
| **RN-18** | Si el macho y la hembra de un empadre comparten un ancestro hasta la tercera generación (o uno es ancestro del otro), se genera una alerta crítica de consanguinidad. | `trg_Empadre_Procesar` (CTE recursiva) |
| **RN-19** | Un parto debe ser posterior a su empadre y no puede registrarse si la gestación fue fallida; al registrarse, la gestación queda confirmada. Las crías de animales menores se asignan a un lote activo de la misma especie. | `trg_Parto_Procesar` |
| **RN-20** | Un diagnóstico se hace a un animal o a un lote (brote), con una enfermedad propia de su especie y sin superar la cantidad de animales del lote. Un positivo de enfermedad grave o un brote en lote genera una alerta sanitaria. | `CHECK` de exclusividad y `trg_Diagnostico_Procesar` |
| **RN-21** | Un tratamiento curativo indica la enfermedad tratada; si proviene de un diagnóstico, debe aplicarse al mismo animal o lote y a la misma enfermedad. | `CHECK` y `trg_Tratamiento_Validar` |
| **RN-22** | La ración suministrada debe corresponder a la especie del animal o lote; si el alimento sale del almacén, lo consumido no puede superar lo que salió. | `trg_Consumo_Validar` |
| **RN-23** | El stock de un insumo nunca puede ser negativo; cuando llega al stock mínimo se genera una alerta de reposición. | `trg_Kardex_ControlStock` |
| **RN-24** | Un insumo aplicado en campo o en un tratamiento debe provenir de una salida de almacén de la misma empresa, sin exceder la cantidad que salió. | `trg_AplicacionInsumo_Validar` |
| **RN-25** | El subtotal de cada línea de venta es la cantidad por el precio unitario, y el total de la venta es la suma de sus subtotales. | Columna calculada `subtotal` y `trg_DetalleVenta_RecalcularMonto` |
| **RN-26** | Solo se vende un animal vivo, que pasa a estado "Vendido"; la venta de un lote descuenta los animales vendidos; no se vende más cosecha de la obtenida. | `trg_DetalleVenta_Procesar` |
| **RN-27** | Las líneas de venta de animales o lotes no se modifican ni se eliminan una vez registradas. | `trg_DetalleVenta_Bloquear` |
| **RN-28** | Todo siniestro registrado genera una alerta cuyo nivel depende de su severidad. | `trg_EventoSiniestro_Alerta` |
| **RN-29** | Una afectación de siniestro corresponde a un solo elemento (parcela, ciclo, corral, lote o animal) de la misma empresa. Un ciclo con 100 % de daño queda "Siniestrado", un animal con 100 % de daño queda "Muerto" y la pérdida de animales de un lote se descuenta del lote. | `CHECK` de exclusividad y `trg_AfectacionSiniestro_Procesar` |
| **RN-30** | Una incidencia cerrada debe tener fecha de cierre y solución; una incidencia crítica genera una alerta. | `CHECK` y `trg_Incidencia_Alerta` |
| **RN-31** | Una alerta atendida registra la fecha de atención y el usuario que la atendió. | `CHECK` de la tabla `Alerta` |
| **RN-32** | Cada día se genera un único reporte por empresa con sus indicadores y un nivel de riesgo (Alto, Medio o Bajo); se programa automáticamente. | `sp_Generar_Reporte_Diario`, `UNIQUE (id_empresa, fecha_reporte)` y tarea programada |
| **RN-33** | Los partos esperados en los próximos 7 días generan una alerta de reproducción. | `sp_Generar_Alertas_Programadas` |

### 2.2.4. Plataformas y Dispositivos

| Componente | Plataforma | Uso |
| :--- | :--- | :--- |
| Base de datos relacional | Microsoft SQL Server 2022 (edición Express para desarrollo) | Datos transaccionales y reglas de negocio (capítulo 4) |
| Base de datos no relacional | MongoDB | Información de estructura flexible (sección 3.4) |
| Herramientas de administración | SQL Server Management Studio y MongoDB Compass | Desarrollo, consultas y medición de rendimiento |
| Proceso diario | Programador de tareas de Windows con `sqlcmd` | Ejecución automática de las alertas programadas y el reporte diario |
| Aplicación de oficina | Navegador web en computadora de escritorio o portátil | Administración, reportes y ventas |
| Aplicación de campo | Navegador web adaptable en *smartphone* o *tablet* (Android) | Registro de labores, pesajes, alimentación, sanidad, siniestros e incidencias por los operarios (RNF-04) |

### 2.2.5. Normativas Aplicables

| Normativa | Aplicación en el sistema |
| :--- | :--- |
| **Ley N.° 29733, Ley de Protección de Datos Personales**, y su reglamento | La base guarda datos personales de trabajadores y clientes (DNI, teléfono, dirección). Se protegen con el aislamiento por empresa (RLS), el control de acceso por roles y el almacenamiento de contraseñas solo como *hash* (RNF-05). |
| **Reglamento de Comprobantes de Pago de SUNAT** | Las ventas se registran con el tipo de comprobante (factura, boleta o recibo interno) y su número de serie y correlativo, que no se repite dentro de la empresa. |
| **Decreto Legislativo N.° 1059, Ley General de Sanidad Agraria (SENASA)** | El historial sanitario (diagnósticos, tratamientos e insumos veterinarios aplicados) y la trazabilidad de los animales por arete, lote y movimientos permiten sustentar el control sanitario ante SENASA. |
| **Ley N.° 29783, Ley de Seguridad y Salud en el Trabajo** | El módulo de incidencias registra los eventos ocurridos en la operación, su responsable y su solución, como apoyo al registro de incidentes del empleador. |

# Capítulo III: DIseño de Base de Datos

## 3.1. Entidades
En la siguiente tabla, se especifican las 41 entidades identificadas a partir de las entrevistas y de los requisitos de la sección 2.2, agrupadas por módulo:

|Módulo|Entidad|Descripción|
|---|---|---|
|Seguridad|Empresa|Entidad que almacena los datos de cada granja o empresa cliente|
|Seguridad|Usuario|Entidad que identifica las credenciales de acceso; cada usuario corresponde como máximo a un trabajador|
|Seguridad|Rol|Entidad que representa los niveles de acceso|
|Seguridad|Usuario_Rol|Entidad que designa uno o más roles a un usuario|
|Labores|Trabajador|Entidad que almacena los datos personales del personal de campo de cada empresa|
|Labores|Tipo_Labor|Entidad que contiene el catálogo de tareas que se pueden realizar en la empresa|
|Labores|Registro_Labor|Entidad que almacena el historial sobre qué trabajador hizo qué labor, en qué fecha y cuántas horas invirtió|
|Labores|Planificacion_Actividad|Entidad que programa las labores futuras (como limpieza o alimentación) asignando fecha, hora, tipo de labor y trabajador|
|Agrícola|Parcela|Entidad que contiene las subdivisiones de tierra de la empresa|
|Agrícola|Especie_Cultivo|Entidad que contiene el catálogo de lo que se siembra|
|Agrícola|Ciclo_Siembra|Entidad que vincula un cultivo con una parcela en un rango de fechas y un área sembrada|
|Agrícola|Cosecha|Entidad que almacena el rendimiento obtenido en el ciclo de siembra|
|Ganadería|Especie_Animal|Entidad que cataloga las especies criadas en la granja (ej. Vacuno, Cuy, Ovino) y sus días de gestación|
|Ganadería|Raza|Entidad que clasifica las razas específicas correspondientes a cada especie animal|
|Ganadería|Corral|Entidad que representa la ubicación física (establos, pozas, galpones o jaulas) donde se alojan los animales|
|Ganadería|Lote_Animal|Entidad que agrupa animales menores (como los cuyes) que se manejan como una sola unidad: se alimentan, pesan, tratan, trasladan y venden en grupo|
|Ganadería|Movimiento_Lote|Entidad que registra cada cambio en un lote (muerte, venta, traslado, saca a reproductor o descarte) y explica su cantidad actual|
|Ganadería|Animal|Entidad central que registra los datos individuales (arete, nacimiento), las llaves de parentesco (padre y madre) para la genealogía y, si corresponde, el lote del que fue seleccionado|
|Ganadería|Historial_Animal|Entidad que guarda la auditoría de los cambios de corral y de estado vital de cada animal|
|Ganadería|Control_Peso|Entidad que almacena el historial de pesaje de un animal o el peso promedio de una muestra de un lote|
|Ganadería|Empadre|Entidad que registra el cruce entre un macho y una hembra; la fecha esperada de parto se calcula automáticamente|
|Ganadería|Parto|Entidad que detalla los resultados de un empadre (crías vivas, muertas y complicaciones) y el lote al que pasan las crías|
|Sanidad|Enfermedad|Entidad que contiene el catálogo de enfermedades comunes por especie|
|Sanidad|Diagnostico|Entidad que almacena los diagnósticos hechos a un animal o a un lote (brote), indicando cuántos animales están afectados|
|Sanidad|Tratamiento_Sanitario|Entidad que almacena la intervención aplicada a un animal o lote (curativa, preventiva, vacunación, desparasitación o vitaminización)|
|Alimentación|Racion_Dieta|Entidad que registra las fórmulas de alimento preparadas para distintas etapas|
|Alimentación|Consumo_Alimentacion|Entidad que contiene la cantidad de ración asignada a un animal, lote o corral por día y, si sale del almacén, su salida de inventario|
|Inventario|Categoria_Insumo|Entidad que clasifica los tipos de productos del almacén (ej. Fertilizante, Medicina, Alimento)|
|Inventario|Insumo|Entidad que detalla los productos específicos que la granja tiene registrados en su inventario|
|Inventario|Kardex_Inventario|Entidad transaccional que registra las entradas (compras), salidas (uso) y mermas para mantener el stock actualizado|
|Inventario|Aplicacion_Insumo|Entidad intermedia que vincula el retiro de un insumo del almacén con su uso exacto en un ciclo de siembra o en un tratamiento|
|Ventas|Cliente|Entidad que almacena los datos comerciales de los compradores finales o intermediarios|
|Ventas|Venta|Entidad de cabecera que registra los datos generales de la transacción comercial (fecha, comprobante, total, cliente)|
|Ventas|Detalle_Venta|Entidad que desglosa los ítems vendidos (animales, lotes o cosechas) en una venta|
|Siniestros|Tipo_Siniestro|Entidad que contiene el catálogo de siniestros (helada, sequía, granizada, huaico, plaga, epizootia, incendio, etc.) y su categoría|
|Siniestros|Evento_Siniestro|Entidad que guarda el historial de siniestros ocurridos en cada empresa con sus fechas, severidad y estado|
|Siniestros|Afectacion_Siniestro|Entidad que detalla qué parcela, ciclo, corral, lote o animal afectó cada siniestro, con el porcentaje de daño y la pérdida estimada|
|Incidencias|Tipo_Incidencia|Entidad que contiene el catálogo de incidencias operativas de cada empresa con su prioridad sugerida|
|Incidencias|Incidencia|Entidad que registra cada incidencia reportada, su responsable, prioridad, solución y estado|
|Alertas y reportes|Alerta|Entidad que almacena las alertas generadas automáticamente por los triggers y procedimientos, y su atención|
|Alertas y reportes|Reporte_Diario|Entidad que guarda el resumen diario de indicadores de cada empresa y su nivel de riesgo|

## 3.2. Atributos

Los atributos de las 41 entidades identificadas se agrupan por módulo. En la columna *Tipo de dato* se usan tipos lógicos (`BOOLEAN`, `TIMESTAMP`, `TEXT`); su equivalencia física en SQL Server se detalla en la sección 4.2.1.

### Módulo: Seguridad, Accesos y Multiempresa

#### Tabla Empresa
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_empresa` | Identificador único de la empresa o granja | INT | PRIMARY KEY |
| `ruc` | RUC de la empresa o fundo | CHAR(11) |  |
| `nombre` | Nombre o razón social de la empresa/granja | VARCHAR(150) |  |
| `direccion` | Dirección fiscal o ubicación de la granja | VARCHAR(200) |  |
| `estado` | Indica si la empresa está activa o inactiva | BOOLEAN |  |

#### Tabla Usuario
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_usuario` | Identificador único del usuario | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja a la que pertenece el usuario | INT | FOREIGN KEY |
| `id_trabajador` | Trabajador al que corresponde la cuenta (como máximo una cuenta por trabajador; nulo para cuentas sin trabajador) | INT | FOREIGN KEY |
| `email` | Correo electrónico usado como credencial de acceso | VARCHAR(150) |  |
| `contrasena_hash` | Contraseña encriptada o hash de la contraseña | VARCHAR(255) |  |
| `nombre_usuario` | Nombre visible del usuario dentro del sistema | VARCHAR(100) |  |
| `fecha_creacion` | Fecha y hora de creación del usuario | TIMESTAMP |  |
| `ultimo_acceso` | Fecha y hora del último inicio de sesión | TIMESTAMP |  |
| `estado` | Indica si el usuario está activo o bloqueado | BOOLEAN |  |

#### Tabla Rol
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_rol` | Identificador único del rol | INT | PRIMARY KEY |
| `nombre_rol` | Nombre del rol: Administrador, Operario, Veterinario, etc. | VARCHAR(50) |  |
| `descripcion` | Descripción de las funciones o permisos del rol | TEXT |  |
| `estado` | Indica si el rol está activo o inactivo | BOOLEAN |  |

#### Tabla Usuario_Rol
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_usuario` | Usuario al que se le asigna el rol. Parte de la clave primaria compuesta | INT | PRIMARY KEY, FOREIGN KEY |
| `id_rol` | Rol asignado al usuario. Parte de la clave primaria compuesta | INT | PRIMARY KEY, FOREIGN KEY |
| `fecha_asignacion` | Fecha y hora en que se asignó el rol al usuario | TIMESTAMP |  |
| `estado` | Indica si la asignación del rol está vigente | BOOLEAN |  |

### Módulo: Gestión Laboral y Planificación

#### Tabla Trabajador
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_trabajador` | Identificador único del trabajador | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja a la que pertenece el trabajador | INT | FOREIGN KEY |
| `dni` | Documento nacional de identidad del trabajado | CHAR(8) |  |
| `nombres` | Nombres del trabajador | VARCHAR(100) |  |
| `apellidos` | Apellidos del trabajador | VARCHAR(100) |  |
| `telefono` | Número de contacto del trabajador | VARCHAR(20) |  |
| `direccion` | Dirección del trabajador | VARCHAR(200) |  |
| `fecha_nacimiento` | Fecha de nacimiento del trabajador | DATE |  |
| `fecha_ingreso` | Fecha en que ingresó a laborar en la empresa | DATE |  |
| `cargo` | Cargo o función principal del trabajador | VARCHAR(100) |  |
| `estado` | Indica si el trabajador está activo o inactivo | BOOLEAN |  |

#### Tabla Tipo_Labor
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_tipo_labor` | Identificador único del tipo de labor | INT | PRIMARY KEY |
| `id_empresa` | Identificador de empresa para que la lista de labores sea diferente para cada una | INT | FOREIGN KEY |
| `nombre_labor` | Nombre de la labor: Riego, Desparasitación, Siembra, Cosecha, etc. | VARCHAR(100) |  |
| `descripcion` | Descripción detallada de la labor | TEXT |  |
| `estado` | Indica si el tipo de labor está activo o inactivo | BOOLEAN |  |

#### Tabla Registro_Labor
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_registro_labor` | Identificador único del registro de labor | INT | PRIMARY KEY |
| `id_trabajador` | Trabajador que realizó la labor | INT | FOREIGN KEY |
| `id_tipo_labor` | Tipo de labor realizada | INT | FOREIGN KEY |
| `fecha_labor` | Fecha en que se realizó la labor | DATE |  |
| `horas_invertidas` | Cantidad de horas invertidas en la labor | DECIMAL(5,2) |  |
| `observaciones` | Comentarios adicionales sobre la labor realizada | TEXT |  |
| `fecha_registro` | Fecha y hora en que se registró la labor en el sistema | TIMESTAMP |  |
| `estado` | Indica si el registro está vigente o anulado | BOOLEAN |  |

#### Tabla Planificacion_Actividad
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_planificacion` | Identificador único de la tarea programada | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja donde se realizará la labor | INT | FOREIGN KEY |
| `id_tipo_labor` | Labor específica a ejecutar (Riego, Alimentación, Limpieza) | INT | FOREIGN KEY |
| `id_trabajador` | Empleado designado para cumplir la labor | INT | FOREIGN KEY |
| `fecha_programada` | Día en el que debe realizarse la labor | DATE |  |
| `hora_programada` | Hora exacta (crucial para alimentación de animales) | TIME |  |
| `estado_ejecucion` | Pendiente, En Progreso, Completada, Vencida | VARCHAR(50) |  |
| `observaciones` | Instrucciones específicas para el trabajador ese día | TEXT |  |

### Módulo: Gestión Agrícola

#### Tabla Parcela
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_parcela` | Identificador único de la parcela | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja a la que pertenece la parcela | INT | FOREIGN KEY |
| `nombre_parcela` | Nombre o código de la parcela, por ejemplo: "Hectárea 1", "Hectárea 2" | VARCHAR(100) |  |
| `tamano_hectareas` | Tamaño de la parcela expresado en hectáreas | DECIMAL(10,2) |  |
| `ubicacion` | Ubicación o referencia física de la parcela dentro del fundo | VARCHAR(200) |  |
| `tipo_suelo` | Tipo o característica del suelo de la parcela | VARCHAR(100) |  |
| `estado` | Indica si la parcela está disponible, en uso o inactiva | VARCHAR(20) |  |
| `observaciones` | Comentarios adicionales sobre la parcela | TEXT |  |

#### Tabla Especie_Cultivo
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_especie_cultivo` | Identificador único de la especie o tipo de cultivo | INT | PRIMARY KEY |
| `nombre_cultivo` | Nombre del cultivo: Maíz chala, Alfalfa, etc. | VARCHAR(100) |  |
| `descripcion` | Descripción del cultivo y sus características | TEXT |  |
| `tipo_cultivo` | Clasificación del cultivo: forraje, grano, hortaliza, etc. | VARCHAR(50) |  |
| `ciclo_dias_promedio` | Duración promedio del ciclo de siembra en días | INT |  |
| `estado` | Indica si el cultivo está activo en el catálogo | BOOLEAN |  |

#### Tabla Ciclo_Siembra
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_ciclo_siembra` | Identificador único del ciclo de siembra | INT | PRIMARY KEY |
| `id_parcela` | Parcela donde se realiza la siembra | INT | FOREIGN KEY |
| `id_especie_cultivo` | Cultivo sembrado en la parcela | INT | FOREIGN KEY |
| `fecha_inicio` | Fecha de inicio de la siembra | DATE |  |
| `fecha_fin_esperada` | Fecha estimada de fin del ciclo de siembra | DATE |  |
| `fecha_fin_real` | Fecha real en que finalizó el ciclo, si ya concluyó | DATE |  |
| `area_sembrada` | Área efectivamente sembrada en hectáreas | DECIMAL(10,2) |  |
| `estado` | Estado del ciclo: En curso, Finalizado, Cancelado o Siniestrado | VARCHAR(20) |  |
| `observaciones` | Comentarios adicionales sobre el ciclo de siembra | TEXT |  |

#### Tabla Cosecha
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_cosecha` | Identificador único de la cosecha | INT | PRIMARY KEY |
| `id_ciclo_siembra` | Ciclo de siembra del que se obtiene la cosecha | INT | FOREIGN KEY |
| `fecha_cosecha` | Fecha en que se realizó la cosecha | DATE |  |
| `cantidad_obtenida` | Cantidad total obtenida en la cosecha | DECIMAL(12,2) |  |
| `unidad_medida` | Unidad de medida del rendimiento: kg, t o saco | VARCHAR(20) |  |
| `calidad` | Calidad del producto cosechado: Primera, Segunda, Tercera o Descarte | VARCHAR(50) |  |
| `observaciones` | Comentarios adicionales sobre la cosecha | TEXT |  |
| `fecha_registro` | Fecha y hora en que se registró la cosecha en el sistema | TIMESTAMP |  |

### Módulo: Gestión Ganadera, Genealogía y Reproducción

#### Tabla Especie_Animal
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_especie_animal` | Identificador único de la especie | INT | PRIMARY KEY |
| `nombre_especie` | Nombre de la especie: Vacuno, Cuy, Ovino, etc. | VARCHAR(100) |  |
| `descripcion` | Descripción general de la especie | TEXT |  |
| `dias_gestacion` | Días promedio de gestación de la especie; se usa para calcular la fecha esperada de parto | INT |  |
| `estado` | Indica si la especie está activa en el catálogo | BOOLEAN |  |

#### Tabla Raza
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_raza` | Identificador único de la raza | INT | PRIMARY KEY |
| `id_especie_animal` | Especie a la que pertenece la raza | INT | FOREIGN KEY |
| `nombre_raza` | Nombre de la raza: Holstein, Andina, etc. | VARCHAR(100) |  |
| `descripcion` | Características fenotípicas o propósito de la raza | TEXT |  |
| `estado` | Indica si la raza está activa en el catálogo | BOOLEAN |  |

#### Tabla Corral
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_corral` | Identificador único del corral, galpón o poza | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja a la que pertenece el corral | INT | FOREIGN KEY |
| `nombre_corral` | Código o nombre identificador del corral | VARCHAR(100) |  |
| `tipo_corral` | Tipo de instalación: Establo, Poza, Galpón o Jaula | VARCHAR(20) |  |
| `capacidad_maxima` | Número máximo de animales que puede albergar | INT |  |
| `ubicacion` | Ubicación física dentro del fundo | VARCHAR(200) |  |
| `estado` | Indica si el corral está en uso, en mantenimiento o inactivo | VARCHAR(50) |  |

#### Tabla Lote_Animal
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_lote_animal` | Identificador único del lote | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja propietaria del lote | INT | FOREIGN KEY |
| `id_raza` | Raza predominante del lote | INT | FOREIGN KEY |
| `id_corral` | Corral o poza donde se ubica el lote | INT | FOREIGN KEY |
| `codigo_lote` | Nombre o código de referencia del lote | VARCHAR(100) |  |
| `sexo` | Sexo de los animales del lote: Macho, Hembra o Mixto | VARCHAR(10) |  |
| `etapa` | Etapa productiva del lote: Recría, Engorde o Reposición | VARCHAR(20) |  |
| `fecha_creacion` | Fecha en que se agrupó el lote | DATE |  |
| `fecha_cierre` | Fecha en que el lote se cerró (nula mientras está activo) | DATE |  |
| `cantidad_inicial` | Número de animales al crear el lote | INT |  |
| `cantidad_actual` | Número de animales que quedan en el lote; la actualizan los movimientos de lote (desnormalización controlada) | INT |  |
| `proposito` | Fin zootécnico del lote: Carne, Pie de cría o Engorde | VARCHAR(50) |  |
| `estado` | Estado del lote: Activo o Cerrado (se cierra automáticamente al llegar a cero animales) | VARCHAR(10) |  |

#### Tabla Movimiento_Lote
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_movimiento_lote` | Identificador único del movimiento | INT | PRIMARY KEY |
| `id_lote_animal` | Lote afectado por el movimiento | INT | FOREIGN KEY |
| `id_trabajador` | Trabajador que registra el movimiento | INT | FOREIGN KEY |
| `tipo_movimiento` | Muerte, Venta, Traslado, Saca a reproductor o Descarte | VARCHAR(30) |  |
| `cantidad` | Animales que salen del lote (nulo en un traslado) | INT |  |
| `id_corral_destino` | Corral al que se traslada el lote (solo en traslados) | INT | FOREIGN KEY |
| `id_detalle_venta` | Línea de venta que originó el movimiento (solo en ventas) | INT | FOREIGN KEY |
| `id_afectacion` | Afectación de siniestro que originó el movimiento (solo en muertes por siniestro) | INT | FOREIGN KEY |
| `fecha_movimiento` | Fecha en que ocurrió el movimiento | DATE |  |
| `motivo` | Descripción del motivo del movimiento | VARCHAR(200) |  |
| `fecha_registro` | Fecha y hora en que se registró el movimiento | TIMESTAMP |  |

#### Tabla Animal
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_animal` | Identificador único interno del animal | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja propietaria del animal | INT | FOREIGN KEY |
| `id_raza` | Raza del animal | INT | FOREIGN KEY |
| `id_corral` | Corral o ubicación actual del animal | INT | FOREIGN KEY |
| `id_padre` | Identificador del padre (Clave foránea recursiva a Animal) | INT | FOREIGN KEY |
| `id_madre` | Identificador de la madre (Clave foránea recursiva a Animal) | INT | FOREIGN KEY |
| `id_lote_origen` | Lote del que se seleccionó el animal como reproductor (nulo si no proviene de un lote) | INT | FOREIGN KEY |
| `codigo_arete` | Código físico visible en el animal (arete, tatuaje, muesca) | VARCHAR(50) |  |
| `sexo` | Sexo del animal (M/F) | CHAR(1) |  |
| `fecha_nacimiento` | Fecha en que nació el animal | DATE |  |
| `proposito` | Fin zootécnico: Carne, Leche, Pie de cría (reproducción) | VARCHAR(50) |  |
| `estado_vital` | Estado actual: Vivo, Muerto, Vendido o Descartado | VARCHAR(50) |  |
| `fecha_baja` | Fecha en que el animal murió, se vendió o se descartó | DATE |  |
| `causa_baja` | Motivo de la baja del animal | VARCHAR(200) |  |

#### Tabla Historial_Animal
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_historial` | Identificador único del registro histórico | INT | PRIMARY KEY |
| `id_animal` | Animal cuyo dato cambió | INT | FOREIGN KEY |
| `campo_modificado` | Campo modificado: id_corral o estado_vital | VARCHAR(30) |  |
| `valor_anterior` | Valor antes del cambio | VARCHAR(100) |  |
| `valor_nuevo` | Valor después del cambio | VARCHAR(100) |  |
| `fecha_cambio` | Fecha y hora del cambio | TIMESTAMP |  |
| `usuario_bd` | Usuario de base de datos que realizó el cambio | NVARCHAR(256) |  |

#### Tabla Control_Peso
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_control_peso` | Identificador único del registro de pesaje | INT | PRIMARY KEY |
| `id_animal` | Animal pesado (nulo si el pesaje es por lote) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote pesado (nulo si el pesaje es individual) | INT | FOREIGN KEY |
| `fecha_pesaje` | Fecha en que se tomó el peso | DATE |  |
| `peso_registrado` | Peso del animal, o peso promedio de la muestra si el pesaje es de un lote | DECIMAL(10,2) |  |
| `unidad_medida` | Unidad del peso (Kg, gr) | VARCHAR(20) |  |
| `cantidad_pesada` | Número de animales pesados en la muestra del lote (nulo en pesajes individuales) | INT |  |
| `observaciones` | Comentarios sobre el estado del animal/lote al pesar | TEXT |  |

#### Tabla Empadre
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_empadre` | Identificador único del registro de cruce | INT | PRIMARY KEY |
| `id_padre` | Animal macho utilizado como reproductor | INT | FOREIGN KEY |
| `id_madre` | Animal hembra empadrada | INT | FOREIGN KEY |
| `id_trabajador` | Empleado responsable de supervisar el cruce | INT | FOREIGN KEY |
| `fecha_empadre` | Fecha en que ocurrió la monta o inseminación | DATE |  |
| `tipo_empadre` | Monta natural, Inseminación artificial, etc. | VARCHAR(50) |  |
| `fecha_parto_esperada` | Fecha esperada del parto, calculada por trigger con los días de gestación de la especie | DATE |  |
| `estado_gestacion` | Confirmada, Fallida, Pendiente de confirmación | VARCHAR(50) |  |

#### Tabla Parto
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_parto` | Identificador único del evento de parto | INT | PRIMARY KEY |
| `id_empadre` | Registro del cruce que originó este parto | INT | FOREIGN KEY |
| `id_lote_destino` | Lote al que pasan las crías (en especies que se manejan por lotes) | INT | FOREIGN KEY |
| `fecha_parto_real` | Fecha exacta en que ocurrió el nacimiento | DATE |  |
| `crias_vivas` | Cantidad de crías que nacieron vivas | INT |  |
| `crias_muertas` | Cantidad de crías que nacieron muertas | INT |  |
| `peso_camada_total` | Peso total de las crías al nacer | DECIMAL(10,2) |  |
| `complicaciones` | Descripción de problemas durante el parto (distocia, retención) | TEXT |  |

### Módulo: Sanidad y Alimentación

#### Tabla Enfermedad
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_enfermedad` | Identificador único de la enfermedad | INT | PRIMARY KEY |
| `id_especie_animal` | Especie animal afectada por la enfermedad | INT | FOREIGN KEY |
| `nombre_enfermedad` | Nombre de la enfermedad: Neumonía, Salmonelosis, etc. | VARCHAR(100) |  |
| `descripcion` | Descripción de la enfermedad y sus características | TEXT |  |
| `tipo_enfermedad` | Clasificación: viral, bacteriana, parasitaria, metabólica, etc. | VARCHAR(50) |  |
| `sintomas` | Síntomas comunes asociados a la enfermedad | TEXT |  |
| `gravedad` | Nivel de gravedad: leve, moderada, grave | VARCHAR(20) |  |
| `estado` | Indica si la enfermedad está activa en el catálogo | BOOLEAN |  |

#### Tabla Diagnostico
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_diagnostico` | Identificador único del diagnóstico | INT | PRIMARY KEY |
| `id_animal` | Animal diagnosticado (nulo si el diagnóstico es de un lote) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote diagnosticado como brote (nulo si el diagnóstico es individual) | INT | FOREIGN KEY |
| `id_enfermedad` | Enfermedad detectada en el animal | INT | FOREIGN KEY |
| `id_trabajador` | Trabajador responsable del diagnóstico | INT | FOREIGN KEY |
| `fecha_diagnostico` | Fecha y hora en que se realizó el diagnóstico | TIMESTAMP |  |
| `resultado` | Resultado del diagnóstico: positivo, negativo, sospechoso | VARCHAR(20) |  |
| `cantidad_afectada` | Número de animales afectados del lote | INT |  |
| `observaciones` | Comentarios adicionales del diagnóstico | TEXT |  |
| `estado` | Indica si el diagnóstico está vigente o anulado | BOOLEAN |  |

#### Tabla Tratamiento_Sanitario
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_tratamiento` | Identificador único del tratamiento sanitario | INT | PRIMARY KEY |
| `id_diagnostico` | Diagnóstico asociado al tratamiento, si corresponde | INT | FOREIGN KEY |
| `id_animal` | Animal al que se le aplica el tratamiento (nulo si es a un lote) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote al que se le aplica el tratamiento (nulo si es a un animal) | INT | FOREIGN KEY |
| `id_enfermedad` | Enfermedad tratada; obligatoria en tratamientos curativos | INT | FOREIGN KEY |
| `id_trabajador` | Trabajador responsable de la aplicación | INT | FOREIGN KEY |
| `tipo_tratamiento` | Tipo de intervención: Curativo, Preventivo, Vacunación, Desparasitación o Vitaminización | VARCHAR(50) |  |
| `cantidad_tratada` | Número de animales tratados del lote (nulo en tratamientos individuales) | INT |  |
| `descripcion` | Descripción de la intervención aplicada | TEXT |  |
| `fecha_aplicacion` | Fecha y hora en que se aplicó el tratamiento | TIMESTAMP |  |
| `observaciones` | Comentarios adicionales del tratamiento | TEXT |  |
| `estado` | Indica si el tratamiento está vigente o anulado | BOOLEAN |  |

#### Tabla Racion_Dieta
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_racion` | Identificador único de la ración o dieta | INT | PRIMARY KEY |
| `id_especie_animal` | Especie animal a la que está destinada la ración | INT | FOREIGN KEY |
| `nombre_racion` | Nombre de la ración: "Engorde", "Gestación", "Crecimiento", etc. | VARCHAR(100) |  |
| `descripcion` | Descripción de la fórmula o combinación de alimento | TEXT |  |
| `etapa_destino` | Etapa productiva a la que está destinada: engorde, gestación, lactancia, etc. | VARCHAR(50) |  |
| `cantidad_diaria_recomendada` | Cantidad diaria recomendada por animal o lote | DECIMAL(10,2) |  |
| `unidad_medida` | Unidad de medida de la cantidad recomendada: kg, g, etc. | VARCHAR(20) |  |
| `estado` | Indica si la ración está activa o inactiva | BOOLEAN |  |

#### Tabla Consumo_Alimentacion
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_consumo` | Identificador único del registro de consumo | INT | PRIMARY KEY |
| `id_racion` | Ración o dieta asignada | INT | FOREIGN KEY |
| `id_animal` | Animal que consume la ración (nulo si es por lote o corral) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote que consume la ración (nulo si es por animal o galpón) | INT | FOREIGN KEY |
| `id_corral` | Galpón o corral donde se asigna la ración (nulo si es por animal o lote) | INT | FOREIGN KEY |
| `id_kardex` | Salida de almacén de la que proviene el alimento (nulo si es forraje propio) | INT | FOREIGN KEY |
| `fecha_consumo` | Fecha en que se asigna o registra el consumo | DATE |  |
| `cantidad_asignada` | Cantidad de ración asignada | DECIMAL(10,2) |  |
| `unidad_medida` | Unidad de medida de la cantidad asignada: kg, g, etc. | VARCHAR(20) |  |
| `observaciones` | Comentarios adicionales del consumo | TEXT |  |
| `fecha_registro` | Fecha y hora en que se registró el consumo en el sistema | TIMESTAMP |  |

### Módulo: Inventario e Insumos

#### Tabla Categoria_Insumo
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_categoria_insumo` | Identificador único de la categoría | INT | PRIMARY KEY |
| `nombre_categoria` | Fertilizante, Medicina, Semilla, Concentrado | VARCHAR(100) |  |
| `descripcion` | Descripción del tipo de productos que agrupa | TEXT |  |
| `estado` | Indica si la categoría está activa | BOOLEAN |  |

#### Tabla Insumo
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_insumo` | Identificador único del producto en almacén | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja dueña del inventario | INT | FOREIGN KEY |
| `id_categoria_insumo` | Categoría a la que pertenece el insumo | INT | FOREIGN KEY |
| `nombre_insumo` | Nombre comercial o técnico del producto | VARCHAR(150) |  |
| `unidad_medida` | Litros, Kilogramos, Sacos, Unidades, etc. | VARCHAR(50) |  |
| `stock_minimo` | Cantidad mínima para lanzar alerta de reposición | DECIMAL(10,2) |  |
| `estado` | Indica si el producto sigue en uso en la granja | BOOLEAN |  |

#### Tabla Kardex_Inventario
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_kardex` | Identificador único de la transacción de inventario | INT | PRIMARY KEY |
| `id_insumo` | Producto cuyo stock se está modificando | INT | FOREIGN KEY |
| `id_trabajador` | Empleado que registra o autoriza el movimiento | INT | FOREIGN KEY |
| `tipo_movimiento` | ENTRADA (Compra), SALIDA (Uso), MERMA (Pérdida) | VARCHAR(20) |  |
| `cantidad` | Cantidad sumada o restada al stock | DECIMAL(10,2) |  |
| `fecha_movimiento` | Fecha y hora de la transacción | TIMESTAMP |  |
| `costo_unitario` | Precio por unidad al momento de la entrada (para costeo) | DECIMAL(10,2) |  |
| `observaciones` | Motivo de la salida o número de factura de entrada | TEXT |  |

#### Tabla Aplicacion_Insumo
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_aplicacion_insumo` | Identificador único del evento de uso | INT | PRIMARY KEY |
| `id_kardex` | Movimiento de salida del inventario asociado | INT | FOREIGN KEY |
| `id_ciclo_siembra` | Ciclo agrícola donde se aplicó (nulo si fue uso veterinario) | INT | FOREIGN KEY |
| `id_tratamiento` | Intervención sanitaria donde se aplicó (nulo si fue uso agrícola) | INT | FOREIGN KEY |
| `id_trabajador` | Persona que físicamente aplicó el producto | INT | FOREIGN KEY |
| `dosis_aplicada` | Cantidad exacta utilizada en el campo o animal | DECIMAL(10,2) |  |
| `fecha_aplicacion` | Fecha exacta en que se usó el producto | DATE |  |
| `observaciones` | Detalles sobre el método de aplicación o clima | TEXT |  |

### Módulo: Comercialización y Ventas

#### Tabla Cliente
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_cliente` | Identificador único del comprador | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja que registra a su cliente | INT | FOREIGN KEY |
| `tipo_documento` | DNI, RUC, Pasaporte | VARCHAR(20) |  |
| `numero_documento` | Número de identificación del cliente | VARCHAR(20) |  |
| `nombre_razon_social` | Nombres y apellidos o razón social de la empresa compradora | VARCHAR(150) |  |
| `telefono` | Número de contacto | VARCHAR(20) |  |
| `direccion` | Dirección fiscal o de entrega | VARCHAR(200) |  |
| `estado` | Indica si es un cliente activo o bloqueado | BOOLEAN |  |

#### Tabla Venta
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_venta` | Identificador único de la transacción comercial | INT | PRIMARY KEY |
| `id_empresa` | Empresa o granja que realiza la venta | INT | FOREIGN KEY |
| `id_cliente` | Comprador registrado | INT | FOREIGN KEY |
| `id_usuario` | Usuario del sistema que registró la venta | INT | FOREIGN KEY |
| `fecha_venta` | Fecha y hora de emisión del comprobante | TIMESTAMP |  |
| `tipo_comprobante` | Boleta, Factura, Recibo Interno | VARCHAR(50) |  |
| `numero_comprobante` | Serie y correlativo del documento | VARCHAR(50) |  |
| `monto_total` | Suma de los subtotales del detalle; la mantiene un trigger (desnormalización controlada) | DECIMAL(12,2) |  |
| `estado` | Pagado, Pendiente, Anulado | VARCHAR(50) |  |

#### Tabla Detalle_Venta
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_detalle_venta` | Identificador único de la línea de venta | INT | PRIMARY KEY |
| `id_venta` | Transacción de cabecera a la que pertenece | INT | FOREIGN KEY |
| `id_animal` | Animal específico vendido (nulo si es cosecha o lote) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote vendido (nulo si es animal individual o cosecha) | INT | FOREIGN KEY |
| `id_cosecha` | Cultivo/Forraje vendido (nulo si son animales) | INT | FOREIGN KEY |
| `cantidad` | Unidades o kilos vendidos del ítem | DECIMAL(10,2) |  |
| `precio_unitario` | Precio cobrado por cada unidad/kilo | DECIMAL(12,2) |  |
| `subtotal` | Columna calculada: cantidad multiplicada por precio unitario | DECIMAL(12,2) (calculado) |  |

### Módulo: Siniestros

#### Tabla Tipo_Siniestro
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_tipo_siniestro` | Identificador único del tipo de siniestro | INT | PRIMARY KEY |
| `nombre_siniestro` | Nombre del siniestro (ej. Helada, Sequía, Plaga de insectos) | VARCHAR(100) |  |
| `categoria` | Categoría: Climático, Geológico/Hídrico, Biológico u Otro | VARCHAR(30) |  |
| `descripcion` | Descripción del siniestro y sus efectos | TEXT |  |
| `estado` | Indica si el tipo de siniestro está activo en el catálogo | BOOLEAN |  |

#### Tabla Evento_Siniestro
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_evento_siniestro` | Identificador único del siniestro ocurrido | INT | PRIMARY KEY |
| `id_empresa` | Empresa afectada | INT | FOREIGN KEY |
| `id_tipo_siniestro` | Tipo de siniestro ocurrido | INT | FOREIGN KEY |
| `id_trabajador_reporta` | Trabajador que reporta el siniestro | INT | FOREIGN KEY |
| `fecha_inicio` | Fecha en que empezó el siniestro | DATE |  |
| `fecha_fin` | Fecha en que terminó (nula mientras sigue activo) | DATE |  |
| `severidad` | Severidad: Leve, Moderada, Grave o Catastrófica | VARCHAR(20) |  |
| `descripcion` | Descripción de lo ocurrido | TEXT |  |
| `estado` | Estado del siniestro: Activo o Finalizado | VARCHAR(20) |  |
| `fecha_registro` | Fecha y hora en que se registró | TIMESTAMP |  |

#### Tabla Afectacion_Siniestro
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_afectacion` | Identificador único de la afectación | INT | PRIMARY KEY |
| `id_evento_siniestro` | Siniestro que causó la afectación | INT | FOREIGN KEY |
| `id_parcela` | Parcela afectada (sin ciclo en curso) | INT | FOREIGN KEY |
| `id_ciclo_siembra` | Ciclo de siembra afectado | INT | FOREIGN KEY |
| `id_corral` | Corral afectado (infraestructura) | INT | FOREIGN KEY |
| `id_lote_animal` | Lote de animales afectado | INT | FOREIGN KEY |
| `id_animal` | Animal individual afectado | INT | FOREIGN KEY |
| `porcentaje_dano` | Porcentaje de daño (mayor que 0 y hasta 100) | DECIMAL(5,2) |  |
| `cantidad_perdida` | Cantidad perdida (kg de cultivo o número de animales) | DECIMAL(12,2) |  |
| `unidad_medida` | Unidad de la cantidad perdida | VARCHAR(20) |  |
| `perdida_estimada` | Pérdida económica estimada en soles | DECIMAL(12,2) |  |
| `observaciones` | Detalle adicional de la afectación | TEXT |  |

### Módulo: Incidencias

#### Tabla Tipo_Incidencia
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_tipo_incidencia` | Identificador único del tipo de incidencia | INT | PRIMARY KEY |
| `id_empresa` | Empresa que define el tipo de incidencia | INT | FOREIGN KEY |
| `nombre_incidencia` | Nombre de la incidencia (ej. Falla del sistema de riego) | VARCHAR(100) |  |
| `prioridad_sugerida` | Prioridad por defecto: Baja, Media, Alta o Crítica | VARCHAR(10) |  |
| `descripcion` | Descripción del tipo de incidencia | TEXT |  |
| `estado` | Indica si el tipo está activo | BOOLEAN |  |

#### Tabla Incidencia
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_incidencia` | Identificador único de la incidencia | INT | PRIMARY KEY |
| `id_empresa` | Empresa donde ocurre la incidencia | INT | FOREIGN KEY |
| `id_tipo_incidencia` | Tipo de incidencia | INT | FOREIGN KEY |
| `id_trabajador_reporta` | Trabajador que reporta la incidencia | INT | FOREIGN KEY |
| `id_trabajador_responsable` | Trabajador responsable de atenderla | INT | FOREIGN KEY |
| `id_parcela` | Parcela donde ocurre (opcional) | INT | FOREIGN KEY |
| `id_corral` | Corral donde ocurre (opcional) | INT | FOREIGN KEY |
| `fecha_reporte` | Fecha y hora del reporte | TIMESTAMP |  |
| `fecha_cierre` | Fecha y hora de cierre (obligatoria si está cerrada) | TIMESTAMP |  |
| `prioridad` | Prioridad: Baja, Media, Alta o Crítica | VARCHAR(10) |  |
| `descripcion` | Descripción del problema | TEXT |  |
| `solucion` | Solución aplicada (obligatoria si está cerrada) | TEXT |  |
| `estado` | Estado: Abierta, En atención o Cerrada | VARCHAR(20) |  |

### Módulo: Alertas y Reportes

#### Tabla Alerta
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_alerta` | Identificador único de la alerta | INT | PRIMARY KEY |
| `id_empresa` | Empresa a la que va dirigida la alerta | INT | FOREIGN KEY |
| `tipo_alerta` | Tipo: Stock, Sanitaria, Siniestro, Incidencia, Capacidad, Reproducción, Consanguinidad, Agrícola o Planificación | VARCHAR(30) |  |
| `nivel` | Nivel: Info, Advertencia o Crítica | VARCHAR(15) |  |
| `mensaje` | Texto de la alerta para el productor | VARCHAR(500) |  |
| `tabla_origen` | Tabla del registro que originó la alerta | VARCHAR(50) |  |
| `id_origen` | Identificador del registro que originó la alerta | INT |  |
| `fecha_generacion` | Fecha y hora en que se generó | TIMESTAMP |  |
| `atendida` | Indica si la alerta ya fue atendida | BOOLEAN |  |
| `fecha_atencion` | Fecha y hora de atención | TIMESTAMP |  |
| `id_usuario_atiende` | Usuario que atendió la alerta | INT | FOREIGN KEY |

#### Tabla Reporte_Diario
| Atributo | Descripción | Tipo de dato | Clave |
|---|---|---|---|
| `id_reporte` | Identificador único del reporte | INT | PRIMARY KEY |
| `id_empresa` | Empresa del reporte | INT | FOREIGN KEY |
| `fecha_reporte` | Día al que corresponde el reporte | DATE |  |
| `alertas_pendientes` | Alertas sin atender | INT |  |
| `alertas_criticas` | Alertas críticas sin atender | INT |  |
| `insumos_bajo_minimo` | Insumos con stock en el mínimo o por debajo | INT |  |
| `animales_vivos` | Animales individuales vivos | INT |  |
| `animales_en_lotes` | Animales en lotes activos | INT |  |
| `bajas_del_dia` | Muertes y descartes del día | INT |  |
| `partos_proximos_7d` | Partos esperados en los próximos 7 días | INT |  |
| `ventas_del_dia` | Monto de ventas pagadas del día | DECIMAL(12,2) |  |
| `incidencias_abiertas` | Incidencias no cerradas | INT |  |
| `siniestros_activos` | Siniestros activos | INT |  |
| `perdidas_siniestro_mes` | Pérdida estimada por siniestros en el mes | DECIMAL(12,2) |  |
| `nivel_riesgo` | Nivel de riesgo del día: Alto, Medio o Bajo | VARCHAR(10) |  |
| `fecha_generacion` | Fecha y hora en que se generó el reporte | TIMESTAMP |  |

## 3.3. Enfoque Relacional
Se presentan las relaciones encontradas entre las tablas, agrupadas por módulo:

| Entidad 1 | Relación | Entidad 2 | Descripción |
|---|---|---|---|
| Empresa | 1:M | Usuario | Una empresa tiene muchos usuarios; cada usuario pertenece a una empresa |
| Trabajador | 1:0..1 | Usuario | Un trabajador tiene como máximo una cuenta de usuario y una cuenta corresponde como máximo a un trabajador de la misma empresa |
| Usuario | 1:M | Usuario_Rol | Un usuario puede tener varias asignaciones de rol |
| Rol | 1:M | Usuario_Rol | Un rol puede estar asignado a varios usuarios |
| Usuario | M:N | Rol | Un usuario puede tener varios roles y un rol varios usuarios; se resuelve con Usuario_Rol |
| Empresa | 1:M | Trabajador | Una empresa tiene muchos trabajadores; cada trabajador pertenece a una empresa |
| Empresa | 1:M | Tipo_Labor | Cada empresa define sus propios tipos de labor |
| Trabajador | 1:M | Registro_Labor | Un trabajador realiza muchos registros de labor |
| Tipo_Labor | 1:M | Registro_Labor | Un tipo de labor puede aparecer en muchos registros |
| Empresa | 1:M | Planificacion_Actividad | Una empresa programa muchas actividades |
| Tipo_Labor | 1:M | Planificacion_Actividad | Un tipo de labor se usa en muchas planificaciones de la misma empresa |
| Trabajador | 1:M | Planificacion_Actividad | Un trabajador tiene muchas actividades programadas en su empresa |
| Empresa | 1:M | Parcela | Una empresa tiene muchas parcelas |
| Parcela | 1:M | Ciclo_Siembra | Una parcela puede tener varios ciclos de siembra |
| Especie_Cultivo | 1:M | Ciclo_Siembra | Un cultivo puede sembrarse en muchos ciclos |
| Ciclo_Siembra | 1:M | Cosecha | Un ciclo de siembra puede generar varias cosechas (cortes) |
| Especie_Animal | 1:M | Raza | Una especie tiene varias razas; cada raza pertenece a una especie |
| Empresa | 1:M | Corral | Una empresa tiene varios corrales |
| Empresa | 1:M | Animal | Una empresa posee muchos animales |
| Raza | 1:M | Animal | Una raza clasifica muchos animales |
| Corral | 1:M | Animal | Un corral alberga varios animales de la misma empresa |
| Animal (padre) | 1:M | Animal (hijo) | Relación recursiva: un padre tiene muchas crías; cada animal tiene un padre o nulo |
| Animal (madre) | 1:M | Animal (hijo) | Relación recursiva: una madre tiene muchas crías; cada animal tiene una madre o nulo |
| Lote_Animal | 1:M | Animal | De un lote se pueden seleccionar varios animales como reproductores (`id_lote_origen`) |
| Animal | 1:M | Historial_Animal | Un animal tiene muchos registros de cambios de corral o de estado vital |
| Empresa | 1:M | Lote_Animal | Una empresa posee varios lotes de animales |
| Raza | 1:M | Lote_Animal | Un lote tiene una raza predominante; una raza puede estar en varios lotes |
| Corral | 1:M | Lote_Animal | Un corral puede alojar varios lotes de la misma empresa |
| Lote_Animal | 1:M | Movimiento_Lote | Un lote tiene muchos movimientos (muertes, ventas, traslados, sacas y descartes) |
| Corral | 1:M | Movimiento_Lote | Un corral puede ser destino de varios traslados |
| Trabajador | 1:M | Movimiento_Lote | Un trabajador registra varios movimientos de lote |
| Detalle_Venta | 1:0..1 | Movimiento_Lote | La venta de un lote genera un movimiento de tipo Venta |
| Afectacion_Siniestro | 1:0..1 | Movimiento_Lote | La pérdida de animales de un lote por un siniestro genera un movimiento de tipo Muerte |
| Animal | 1:M | Control_Peso | Un animal puede tener varios pesajes |
| Lote_Animal | 1:M | Control_Peso | Un lote puede tener varios pesajes por muestra |
| Animal (padre) | 1:M | Empadre | Un macho reproductor puede participar en varios empadres |
| Animal (madre) | 1:M | Empadre | Una hembra puede tener varios empadres |
| Trabajador | 1:M | Empadre | Un trabajador supervisa varios empadres |
| Empadre | 1:0..1 | Parto | Un empadre origina como máximo un parto (puede fallar o estar pendiente) |
| Lote_Animal | 1:M | Parto | Las crías de varios partos pueden pasar a un mismo lote |
| Especie_Animal | 1:M | Enfermedad | Una especie puede tener varias enfermedades catalogadas |
| Animal | 1:M | Diagnostico | Un animal puede tener varios diagnósticos individuales |
| Lote_Animal | 1:M | Diagnostico | Un lote puede tener varios diagnósticos de brote |
| Enfermedad | 1:M | Diagnostico | Una enfermedad puede diagnosticarse muchas veces |
| Trabajador | 1:M | Diagnostico | Un trabajador realiza varios diagnósticos |
| Diagnostico | 1:M | Tratamiento_Sanitario | Un diagnóstico puede originar varios tratamientos |
| Animal | 1:M | Tratamiento_Sanitario | Un animal puede recibir varios tratamientos |
| Lote_Animal | 1:M | Tratamiento_Sanitario | Un lote puede recibir varios tratamientos masivos |
| Enfermedad | 1:M | Tratamiento_Sanitario | Una enfermedad puede tratarse o prevenirse en varios tratamientos |
| Trabajador | 1:M | Tratamiento_Sanitario | Un trabajador aplica varios tratamientos |
| Especie_Animal | 1:M | Racion_Dieta | Una especie tiene varias raciones o dietas |
| Racion_Dieta | 1:M | Consumo_Alimentacion | Una ración se usa en muchos consumos |
| Animal | 1:M | Consumo_Alimentacion | Un animal puede tener varios consumos |
| Lote_Animal | 1:M | Consumo_Alimentacion | Un lote puede tener varios consumos |
| Corral | 1:M | Consumo_Alimentacion | Un corral puede tener varios consumos |
| Kardex_Inventario | 1:M | Consumo_Alimentacion | Una salida de alimento del almacén puede repartirse en varios consumos |
| Empresa | 1:M | Insumo | Una empresa posee muchos insumos en inventario |
| Categoria_Insumo | 1:M | Insumo | Una categoría agrupa muchos insumos |
| Insumo | 1:M | Kardex_Inventario | Un insumo tiene muchos movimientos de kardex |
| Trabajador | 1:M | Kardex_Inventario | Un trabajador registra o autoriza varios movimientos |
| Kardex_Inventario | 1:M | Aplicacion_Insumo | Una salida del almacén puede repartirse en varias aplicaciones |
| Ciclo_Siembra | 1:M | Aplicacion_Insumo | Un ciclo agrícola puede tener varias aplicaciones de insumos |
| Tratamiento_Sanitario | 1:M | Aplicacion_Insumo | Un tratamiento puede tener varias aplicaciones de insumos |
| Trabajador | 1:M | Aplicacion_Insumo | Un trabajador aplica varios insumos |
| Empresa | 1:M | Cliente | Una empresa registra muchos clientes |
| Empresa | 1:M | Venta | Una empresa realiza muchas ventas |
| Cliente | 1:M | Venta | Un cliente puede tener muchas ventas en la misma empresa |
| Usuario | 1:M | Venta | Un usuario registra muchas ventas en su empresa |
| Venta | 1:M | Detalle_Venta | Una venta tiene muchas líneas de detalle |
| Animal | 1:0..1 | Detalle_Venta | Un animal solo puede venderse una vez (luego queda en estado Vendido) |
| Lote_Animal | 1:M | Detalle_Venta | Un lote puede venderse por partes en varias líneas o ventas |
| Cosecha | 1:M | Detalle_Venta | Una cosecha puede venderse por partes en varias líneas o ventas |
| Venta | M:N | Lote_Animal | Una venta puede incluir varios lotes y un lote puede figurar en varias ventas; se resuelve con Detalle_Venta |
| Venta | M:N | Cosecha | Una venta puede incluir varias cosechas y una cosecha puede figurar en varias ventas; se resuelve con Detalle_Venta |
| Tipo_Siniestro | 1:M | Evento_Siniestro | Un tipo de siniestro puede ocurrir muchas veces |
| Empresa | 1:M | Evento_Siniestro | Una empresa tiene un historial de muchos siniestros |
| Trabajador | 1:M | Evento_Siniestro | Un trabajador reporta varios siniestros |
| Evento_Siniestro | 1:M | Afectacion_Siniestro | Un siniestro puede afectar varios elementos |
| Parcela / Ciclo_Siembra / Corral / Lote_Animal / Animal | 1:M | Afectacion_Siniestro | Cada afectación corresponde exactamente a uno de estos elementos |
| Empresa | 1:M | Tipo_Incidencia | Cada empresa define su catálogo de incidencias |
| Tipo_Incidencia | 1:M | Incidencia | Un tipo de incidencia puede reportarse muchas veces |
| Trabajador (reporta) | 1:M | Incidencia | Un trabajador reporta varias incidencias |
| Trabajador (responsable) | 1:M | Incidencia | Un trabajador puede ser responsable de varias incidencias |
| Parcela / Corral | 1:M | Incidencia | Una incidencia puede ubicarse en una parcela o en un corral |
| Empresa | 1:M | Alerta | Una empresa recibe muchas alertas |
| Usuario | 1:M | Alerta | Un usuario atiende varias alertas |
| Empresa | 1:M | Reporte_Diario | Una empresa tiene un reporte por cada día |

Las relaciones entre tablas que tienen `id_empresa` se implementan con llaves foráneas compuestas `(id_empresa, id_x)`, de manera que un registro solo puede relacionarse con registros de su misma empresa (por ejemplo, una venta no puede tener un cliente de otra empresa ni un animal puede tener un padre de otra empresa).

### 3.3.1. Diagrama Entidad-Relación Lógico

El diagrama lógico de las 41 entidades se mantiene como código PlantUML en [`diagramas/AgriTechDB_Logico.puml`](Capitulo_3_Diseno_de_Base_de_Datos/diagramas/AgriTechDB_Logico.puml). Las entidades se agrupan por módulo; `*` indica atributo obligatorio y `<<PK>>`/`<<FK>>` las llaves.

![Diagrama entidad-relación lógico](image-2.png)

### 3.3.2. Normalización

El modelo cumple la **tercera forma normal (3FN)**:

| Forma normal | Cómo se cumple |
| :--- | :--- |
| **1FN** | Todos los atributos son atómicos y no hay grupos repetidos: los roles de un usuario, las líneas de una venta, los pesajes, los movimientos de lote y las afectaciones de un siniestro están en tablas propias. |
| **2FN** | Todas las tablas tienen clave primaria simple (identificador subrogado), excepto `Usuario_Rol`, cuyos atributos (`fecha_asignacion`, `estado`) dependen de la combinación completa de usuario y rol. No hay dependencias parciales. |
| **3FN** | Ningún atributo no clave depende de otro atributo no clave. Los datos descriptivos están en catálogos (`Especie_Animal`, `Raza`, `Enfermedad`, `Tipo_Siniestro`, `Tipo_Incidencia`, etc.) y se referencian por llave foránea. |

Decisiones revisadas durante la corrección del modelo:

| Caso | Decisión | Justificación |
| :--- | :--- | :--- |
| `Detalle_Venta.subtotal` | Columna calculada `cantidad * precio_unitario` | Era un dato derivado almacenado; como columna calculada no puede contradecir a la cantidad y al precio. |
| `Tratamiento_Sanitario.medicamento_aplicado` y `dosis` | Eliminadas | Repetían como texto lo que ya registra `Aplicacion_Insumo` (insumo del almacén y dosis aplicada). |
| `Parto.estado` | Eliminado | Repetía el estado de la gestación, que ya está en `Empadre.estado_gestacion`. |
| `Empadre.fecha_parto_esperada` | Se mantiene, calculada por trigger | Depende de la fecha del empadre y de los días de gestación de la especie; se guarda para consultar los partos próximos sin recalcular, y el trigger impide que quede inconsistente. |
| `Venta.monto_total` y `Lote_Animal.cantidad_actual` | Desnormalización controlada | Son totales que se consultan en todos los reportes. Solo los actualizan los triggers (`trg_DetalleVenta_RecalcularMonto` y `trg_MovimientoLote_Aplicar`), y `Movimiento_Lote` deja el sustento de cada cambio de la cantidad. |
| `id_empresa` en `Animal`, `Lote_Animal`, `Planificacion_Actividad`, `Venta`, etc. | Se mantiene | Permite la seguridad a nivel de fila (RLS) por empresa y las llaves foráneas compuestas que impiden relacionar datos de empresas distintas. No genera anomalías, porque las llaves compuestas obligan a que coincida con la empresa del registro relacionado. |

## 3.4. Enfoque No Relacional

La base relacional `AgriTechDB` (sección 3.3) registra las transacciones del negocio: cada venta, movimiento de almacén o empadre se valida con llaves foráneas, restricciones y triggers. Sin embargo, parte de la información de AgriTech no tiene una estructura fija:

- El historial de un animal acumula pesajes, diagnósticos, tratamientos y partos en cantidades distintas para cada animal, y no es igual para un animal individual que para un lote.
- La bitácora de campo registra mediciones que cambian según la visita (temperatura, humedad del suelo, pH, plagas), además de fotos.
- Una incidencia crece con un hilo de comentarios y adjuntos que no se conoce de antemano.
- El reporte diario es una "fotografía" de los indicadores de un día que no debe cambiar aunque luego cambien los datos de origen.

Para esta información se usa **MongoDB**, en la base **`AgriTechNoSQL`**. Cada documento reúne en una sola lectura lo que en SQL Server requeriría unir varias tablas, y los campos pueden variar de un documento a otro sin modificar el esquema. SQL Server sigue siendo la fuente principal de las transacciones; los documentos guardan el identificador de la fila de origen (`id_sql`) cuando existe.

### 3.4.1. Colecciones

| Colección | Área | Un documento representa | Tablas relacionadas en `AgriTechDB` |
| :--- | :--- | :--- | :--- |
| `historial_animal` | Ganadería y sanidad | Un animal individual o un lote, con su genealogía, pesajes, eventos sanitarios, reproducción y cambios de ubicación | `Animal`, `Lote_Animal`, `Movimiento_Lote`, `Historial_Animal`, `Control_Peso`, `Empadre`, `Parto`, `Diagnostico`, `Tratamiento_Sanitario` |
| `bitacora_campo` | Agrícola | Una visita o registro de campo en una parcela: clima, mediciones, labores, cosecha, fotos y evaluación de siniestros | `Parcela`, `Ciclo_Siembra`, `Cosecha`, `Registro_Labor`, `Evento_Siniestro`, `Afectacion_Siniestro` |
| `incidencias` | Operación | Una incidencia con su hilo de comentarios, adjuntos y cambios de estado | `Incidencia`, `Tipo_Incidencia`, `Trabajador` |
| `reportes_diarios` | Gerencial | El reporte de una empresa en un día: indicadores, ventas del día con sus productos y alertas pendientes | `Reporte_Diario`, `Venta`, `Detalle_Venta`, `Alerta` |

En los ejemplos de documentos de esta sección, algunos arreglos muestran solo parte de sus elementos.

#### A. `historial_animal`

**Por qué es un documento.** La ficha de un animal es la consulta más frecuente del veterinario y del criador. En SQL Server requiere unir más de nueve tablas; en MongoDB se obtiene en una sola lectura. Además, su estructura es dinámica:

- Un animal individual tiene fecha de nacimiento y genealogía; un lote tiene cantidad inicial, cantidad actual y movimientos. Ambos se guardan en la misma colección y se distinguen por `tipo_registro`.
- La cantidad de pesajes, diagnósticos, tratamientos y partos es distinta en cada animal.
- Un diagnóstico tiene `resultado`; un tratamiento tiene `tipo_tratamiento` y medicamentos; una desparasitación puede no tener enfermedad.
- La genealogía guarda el arreglo de ancestros ya calculado, para no recorrer el árbol en cada consulta.

```json
{
  "version_esquema": 1,
  "id_sql": 5,
  "id_empresa": 1,
  "empresa": { "id_empresa": 1, "nombre": "Fundo AgroProyectados S.A.C." },
  "tipo_registro": "Animal",
  "codigo": "VAC-005",
  "especie": "Vacuno", "raza": "Holstein", "sexo": "F",
  "fecha_nacimiento": ISODate("2025-08-05T05:00:00Z"),
  "proposito": "Doble propósito", "estado": "Vivo",
  "corral_actual": { "nombre": "Establo Vacunos 1", "tipo": "Establo" },
  "genealogia": {
    "padre": "VAC-004", "madre": "VAC-003",
    "ancestros": [
      { "codigo": "VAC-004", "parentesco": "Padre", "generacion": 1, "sexo": "M", "raza": "Brown Swiss" },
      { "codigo": "VAC-003", "parentesco": "Madre", "generacion": 1, "sexo": "F", "raza": "Holstein" },
      { "codigo": "VAC-001", "parentesco": "Abuelo materno", "generacion": 2, "sexo": "M", "raza": "Holstein" },
      { "codigo": "VAC-002", "parentesco": "Abuela materna", "generacion": 2, "sexo": "F", "raza": "Holstein" }
    ]
  },
  "pesajes": [
    { "fecha": ISODate("2026-08-01T05:00:00Z"), "peso_kg": 210, "observaciones": "Crecimiento óptimo" },
    { "fecha": ISODate("2026-12-01T05:00:00Z"), "peso_kg": 306 }
  ],
  "resumen_peso": { "peso_inicial_kg": 210, "peso_actual_kg": 306, "ganancia_total_kg": 96, "dias": 122, "ganancia_diaria_kg": 0.7869 },
  "eventos_sanitarios": [
    { "fecha": ISODate("2026-09-10T14:00:00Z"), "tipo": "Tratamiento", "enfermedad": null,
      "tipo_tratamiento": "Desparasitación", "responsable": "Ana Salazar Paredes" },
    { "fecha": ISODate("2026-12-02T12:30:00Z"), "tipo": "Diagnóstico", "enfermedad": "Fiebre de leche",
      "resultado": "Negativo", "responsable": "Ana Salazar Paredes" }
  ],
  "reproduccion": [
    { "rol": "Madre", "pareja": "VAC-001", "fecha_empadre": ISODate("2026-12-01T05:00:00Z"),
      "tipo_empadre": "Monta natural", "estado_gestacion": "Pendiente",
      "fecha_parto_esperada": ISODate("2027-09-10T05:00:00Z"), "alerta_consanguinidad": true }
  ],
  "historial_ubicacion": [
    { "fecha": ISODate("2026-08-05T05:00:00Z"), "campo": "corral",
      "valor_anterior": "Establo Terneras", "valor_nuevo": "Establo Vacunos 1" }
  ],
  "ultima_actualizacion": ISODate("2026-12-14T05:00:00Z")
}
```

Un documento de tipo `Lote` no tiene `fecha_nacimiento` ni `genealogia`. En su lugar tiene el subdocumento `lote` (etapa, fecha de creación, cantidad inicial, cantidad actual y movimientos), y sus pesajes registran el promedio de una muestra (`cantidad_pesada`).

#### B. `bitacora_campo`

**Por qué es un documento.** Cada visita al campo registra datos distintos:

- Un riego registra horas de trabajo.
- Una cosecha registra cantidad y calidad.
- Un siniestro registra el porcentaje de daño y la pérdida estimada.
- Un muestreo de suelo registra pH, conductividad o materia orgánica.

Estas mediciones no caben en columnas fijas. Los registros incluyen además fotos con etiquetas y los datos del clima del día, que no existen en la base relacional. La bitácora también guarda observaciones menores que no llegan a registrarse como siniestro formal en SQL Server (por ejemplo, una granizada leve); en esos casos `id_afectacion_sql` es `null`.

```json
{
  "version_esquema": 1,
  "id_empresa": 3,
  "empresa": { "id_empresa": 3, "nombre": "Asociación Agropecuaria Valle del Mantaro" },
  "parcela": { "id_sql": 5, "nombre": "Parcela Mantaro A", "hectareas": 2, "ubicacion": "Anexo Pilcomayo" },
  "ciclo": { "id_sql": 6, "cultivo": "Papa Yungay", "fecha_inicio": ISODate("2026-08-01T05:00:00Z"), "estado": "Siniestrado" },
  "fecha": ISODate("2026-12-08T05:00:00Z"),
  "tipo_registro": "Siniestro",
  "registrado_por": { "nombre": "Wilber Quispe Ñaupari", "cargo": "Operario Agrícola" },
  "clima": { "temp_min_c": -5, "temp_max_c": 15, "humedad_relativa_pct": 30, "precipitacion_mm": 0, "viento_kmh": 6, "fuente": "SENAMHI" },
  "siniestro": { "id_evento_sql": 4, "id_afectacion_sql": 5, "tipo": "Helada", "categoria": "Climático",
                 "severidad": "Grave", "porcentaje_dano": 100, "cantidad_perdida": 12000, "unidad": "kg",
                 "perdida_estimada": 18000 },
  "observaciones": "Helada de -5 °C; follaje de la papa completamente quemado, pérdida total del cultivo",
  "fotos": [
    { "ruta": "bitacora/E3/2026-12-08/helada_papa_01.jpg", "descripcion": "Follaje de papa quemado",
      "tomada_en": ISODate("2026-12-08T11:30:00Z"), "etiquetas": ["helada", "papa", "daño"] }
  ],
  "etiquetas": ["siniestro", "helada"]
}
```

En otro registro, el muestreo de suelo de una parcela en descanso no tiene `siniestro` ni `fotos` con contenido, pero sí un arreglo `lecturas` (`ph_suelo`, `materia_organica`, `conductividad_electrica`).

#### C. `incidencias`

**Por qué es un documento.** En SQL Server una incidencia guarda solo su estado final (descripción, solución y fechas). En la práctica, el operario y el responsable conversan sobre el problema: reportan avances, adjuntan fotos o videos y cambian el estado varias veces. Ese hilo tiene una cantidad variable de mensajes y siempre se lee junto con la incidencia, por eso se embebe. El índice de texto sobre la descripción, los comentarios y la solución permite buscar por palabras clave.

```json
{
  "version_esquema": 1,
  "id_sql": 5,
  "id_empresa": 2,
  "empresa": { "id_empresa": 2, "nombre": "Granja San Isidro E.I.R.L." },
  "codigo": "INC-E2-0004",
  "tipo": { "nombre": "Ingreso de depredadores", "prioridad_sugerida": "Crítica" },
  "prioridad": "Crítica",
  "estado": "Abierta",
  "descripcion": "Ingreso de ratas al Galpón Cuyes 1",
  "ubicacion": { "tipo": "Corral", "nombre": "Galpón Cuyes 1" },
  "reportado_por": { "nombre": "Pedro Ccori Mamani", "cargo": "Operario de Galpón" },
  "responsable": { "nombre": "Jorge Huamán Torres", "cargo": "Propietario Criador" },
  "fecha_reporte": ISODate("2026-12-12T10:45:00Z"),
  "comentarios": [
    { "autor": "Pedro Ccori Mamani", "fecha": ISODate("2026-12-12T10:50:00Z"),
      "texto": "Hay excremento de ratas y alimento regado en las pozas",
      "adjuntos": [ { "ruta": "incidencias/E2/INC-E2-0004/excremento.jpg", "tipo": "imagen" } ] },
    { "autor": "Jorge Huamán Torres", "fecha": ISODate("2026-12-12T12:00:00Z"),
      "texto": "Comprar trampas y revisar por dónde entran" }
  ],
  "historial_estados": [
    { "estado": "Abierta", "fecha": ISODate("2026-12-12T10:45:00Z"), "por": "Pedro Ccori Mamani" }
  ],
  "etiquetas": ["depredadores", "ratas", "roedores"]
}
```

Al cerrarse, la incidencia agrega `fecha_cierre`, `solucion` y `horas_resolucion`.

#### D. `reportes_diarios`

**Por qué es un documento.** El reporte diario es un documento de solo lectura que el gerente consulta por rangos de fechas. Si se recalculara desde SQL Server, cambiaría cada vez que se corrige un dato antiguo. Guardarlo como documento conserva la situación tal como estaba ese día: los indicadores, las ventas con sus productos y las alertas pendientes. La cantidad de comprobantes y de productos varía cada día, desde ninguno hasta varios.

```json
{
  "version_esquema": 1,
  "id_empresa": 1,
  "empresa": { "id_empresa": 1, "nombre": "Fundo AgroProyectados S.A.C.", "ruc": "20601234567" },
  "fecha": ISODate("2026-11-28T05:00:00Z"),
  "nivel_riesgo": "Alto",
  "indicadores": {
    "alertas_pendientes": 5, "alertas_criticas": 1, "insumos_bajo_minimo": 2,
    "animales_vivos": 6, "animales_en_lotes": 81, "bajas_del_dia": 0, "partos_proximos_7d": 0,
    "incidencias_abiertas": 0, "siniestros_activos": 1, "perdidas_siniestro_mes": 2420
  },
  "ventas": {
    "total_dia": 4850, "cantidad_comprobantes": 1,
    "comprobantes": [
      { "numero": "F001-000118", "tipo": "Factura", "cliente": "Distribuidora Carnes del Sur S.A.C.",
        "estado": "Pagado", "monto": 4850,
        "productos": [
          { "tipo": "Lote", "producto": "Cuy de engorde", "origen": "LOTE-CUY-2026-01",
            "cantidad": 25, "unidad": "und", "precio_unitario": 42, "subtotal": 1050 },
          { "tipo": "Animal", "producto": "Vacuno Holstein", "origen": "VAC-007",
            "cantidad": 1, "unidad": "und", "precio_unitario": 3800, "subtotal": 3800 }
        ] }
    ]
  },
  "alertas": [
    { "tipo": "Sanitaria", "nivel": "Crítica", "fecha": ISODate("2026-11-05T05:00:00Z"),
      "mensaje": "Brote de Salmonelosis (Grave) en el lote LOTE-CUY-2026-01: 6 animales afectados." }
  ],
  "generado_en": ISODate("2026-11-28T11:00:00Z")
}
```

Las fechas se guardan en UTC. Una fecha de Lima (UTC-5) a las 00:00 se ve como las 05:00 UTC; para agrupar por día se usa la zona horaria `America/Lima`.

#### E. Correspondencia entre entidades y colecciones

No todas las entidades del modelo relacional (sección 3.1) se convierten en una colección. Siguiendo el criterio de seleccionar las entidades con estructura flexible y dinámica, cada una de las 41 entidades se trata de una de estas cuatro formas:

| Forma | Significado | Ejemplo |
| :--- | :--- | :--- |
| **Documento raíz** | Cada documento de la colección representa una fila de la entidad. | Cada documento de `historial_animal` es un animal o un lote. |
| **Embebida** | Los datos de la entidad se guardan dentro del documento de su entidad principal, como arreglo o subdocumento, y se leen junto con él sin necesidad de unir tablas. | Los pesajes de un animal están en su arreglo `pesajes`. |
| **Referencia extendida** | El documento guarda solo el identificador y los pocos campos que necesita mostrar (por ejemplo, el nombre); el registro completo permanece en SQL Server. | De la raza solo se guarda `"Holstein"`; de la empresa, `{ id_empresa, nombre }`. |
| **Solo en SQL Server** | La entidad no se lleva a MongoDB porque no tiene estructura flexible o necesita integridad transaccional. | El kardex de inventario. |

| # | Entidad | Colección | Forma | Razón |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Animal | `historial_animal` | Documento raíz | La ficha de cada animal reúne toda su vida y es la consulta más frecuente del veterinario y del criador. |
| 2 | Lote_Animal | `historial_animal` | Documento raíz | Un lote tiene su propia ficha en la misma colección, con campos distintos a los de un animal (cantidades y movimientos). |
| 3 | Control_Peso | `historial_animal` | Embebida | Los pesajes solo se consultan junto con su animal o lote. |
| 4 | Diagnostico | `historial_animal` | Embebida | Forma parte del historial sanitario del animal. |
| 5 | Tratamiento_Sanitario | `historial_animal` | Embebida | Se guarda junto a los diagnósticos en `eventos_sanitarios`, aunque sus campos sean distintos. |
| 6 | Empadre | `historial_animal` | Embebida | La historia reproductiva pertenece a la ficha del animal. |
| 7 | Parto | `historial_animal` | Embebida | Se guarda junto al empadre del que resulta. |
| 8 | Movimiento_Lote | `historial_animal` | Embebida | Las muertes, ventas y traslados explican la cantidad actual del lote. |
| 9 | Historial_Animal | `historial_animal` | Embebida | Los cambios de corral y de estado se guardan en `historial_ubicacion`. |
| 10 | Especie_Animal | `historial_animal` | Referencia extendida | Catálogo; basta con el nombre de la especie. |
| 11 | Raza | `historial_animal` | Referencia extendida | Catálogo; basta con el nombre de la raza. |
| 12 | Corral | `historial_animal` | Referencia extendida | Solo se muestra el nombre y el tipo del corral actual. |
| 13 | Enfermedad | `historial_animal` | Referencia extendida | Catálogo; basta con el nombre en cada evento sanitario. |
| 14 | Registro_Labor | `bitacora_campo` | Embebida | Las labores del día se anotan en la visita a la parcela. |
| 15 | Cosecha | `bitacora_campo` | Embebida | Subdocumento que solo existe cuando el registro es una cosecha. |
| 16 | Evento_Siniestro | `bitacora_campo` | Embebida | La evaluación del siniestro se registra en la visita, junto con fotos y clima. |
| 17 | Afectacion_Siniestro | `bitacora_campo` | Embebida | El porcentaje de daño y la pérdida estimada se guardan en el mismo subdocumento del siniestro. |
| 18 | Parcela | `bitacora_campo` | Referencia extendida | Solo se muestra nombre, hectáreas y ubicación. |
| 19 | Ciclo_Siembra | `bitacora_campo` | Referencia extendida | Solo se muestra cultivo, fecha de inicio y estado. |
| 20 | Especie_Cultivo | `bitacora_campo` | Referencia extendida | Catálogo; basta con el nombre del cultivo. |
| 21 | Tipo_Labor | `bitacora_campo` | Referencia extendida | Catálogo; basta con el nombre de la labor. |
| 22 | Tipo_Siniestro | `bitacora_campo` | Referencia extendida | Catálogo; basta con el tipo y la categoría. |
| 23 | Incidencia | `incidencias` | Documento raíz | Cada incidencia crece con un hilo de comentarios y adjuntos de tamaño variable. |
| 24 | Tipo_Incidencia | `incidencias` | Referencia extendida | Solo se muestra el nombre y la prioridad sugerida. |
| 25 | Trabajador | `incidencias`, `historial_animal` | Referencia extendida | Solo se muestra el nombre y el cargo de quien reporta, resuelve o atiende. |
| 26 | Reporte_Diario | `reportes_diarios` | Documento raíz | Es una fotografía del día que no debe cambiar después. |
| 27 | Venta | `reportes_diarios` | Embebida | Los comprobantes del día se guardan tal como se emitieron. |
| 28 | Detalle_Venta | `reportes_diarios` | Embebida | Los productos vendidos van dentro de cada comprobante. |
| 29 | Alerta | `reportes_diarios` | Embebida | Solo las 5 alertas pendientes más importantes (patrón subconjunto). |
| 30 | Cliente | `reportes_diarios` | Referencia extendida | Solo se muestra el nombre del comprador. |
| 31 | Empresa | Todas | Referencia extendida | Todos los documentos guardan `id_empresa` y el nombre de la empresa. |
| 32 | Usuario | — | Solo en SQL Server | Credenciales y accesos: importan la seguridad y la unicidad, no la flexibilidad. |
| 33 | Rol | — | Solo en SQL Server | Catálogo pequeño y fijo. |
| 34 | Usuario_Rol | — | Solo en SQL Server | Tabla intermedia sin atributos propios. |
| 35 | Planificacion_Actividad | — | Solo en SQL Server | Agenda con columnas fijas (fecha, hora, labor, trabajador). |
| 36 | Racion_Dieta | — | Solo en SQL Server | Fórmula de alimento con estructura fija. |
| 37 | Consumo_Alimentacion | — | Solo en SQL Server | Genera salidas del almacén, por lo que debe registrarse en la misma transacción que el kardex. |
| 38 | Categoria_Insumo | — | Solo en SQL Server | Catálogo con estructura fija. |
| 39 | Insumo | — | Solo en SQL Server | Su stock lo actualizan los triggers y no puede quedar inconsistente. |
| 40 | Kardex_Inventario | — | Solo en SQL Server | Movimiento de almacén que requiere transacciones e integridad referencial. |
| 41 | Aplicacion_Insumo | — | Solo en SQL Server | Vincula una salida de almacén con su uso y depende de llaves foráneas. |

En total, 4 entidades son documento raíz, 14 están embebidas, 13 aparecen como referencia extendida y 10 permanecen solo en SQL Server. La colección `bitacora_campo` no tiene una entidad raíz: cada documento es una visita a una parcela, que reúne datos de varias entidades con información que no existe en la base relacional (clima, lecturas y fotos).

**Relación entre ambas bases.** Las tablas de `AgriTechDB` no se eliminan. SQL Server sigue siendo la fuente principal de las transacciones, donde se aplican las llaves foráneas, las restricciones y los triggers; MongoDB guarda una copia organizada para leerla en una sola consulta y la información de estructura variable. Cada documento conserva el identificador de su fila de origen (`id_sql`, `id_evento_sql`, `id_afectacion_sql`). En la aplicación, cada registro se escribiría primero en SQL Server y luego se actualizaría el documento correspondiente, y los reportes diarios se generarían a partir de SQL Server. En este proyecto ambas bases se cargan con los mismos datos mediante sus scripts (sección 4.3). Los datos que solo existen en MongoDB, como las fotos, el clima, los comentarios de las incidencias y algunos registros de campo, tienen `id_sql` en `null`.

### 3.4.2. Validación de esquema

Cada colección se crea con un validador **`$jsonSchema`**, con `validationLevel: "strict"` (se valida toda inserción y actualización) y `validationAction: "error"` (el documento inválido se rechaza). El validador define:

- Los campos obligatorios (`required`) y el tipo BSON de cada campo (`bsonType`: `int`, `number`, `string`, `date`, `bool`, `object`, `array`).
- Los valores permitidos (`enum`), que son los mismos dominios de las restricciones `CHECK` de SQL Server.
- Los rangos numéricos (`minimum`, `maximum`, `exclusiveMinimum`) y la longitud de los textos (`minLength`, `maxLength`).
- Los formatos con expresiones regulares (`pattern`).
- La estructura de los subdocumentos y de los elementos de cada arreglo (`items`).
- Las reglas condicionales con `oneOf` y `anyOf`.

Los campos no declarados se permiten (no se usa `additionalProperties: false`), para que cada documento pueda agregar información nueva sin modificar el validador. Así, un lote guarda `observaciones` y un producto vendido guarda su `origen`.

#### Reglas por colección

| Colección | Campo o regla | Validación |
| :--- | :--- | :--- |
| Todas | `version_esquema`, `id_empresa` | Entero `>= 1` |
| Todas | `empresa` | Objeto con `id_empresa` y `nombre` obligatorios; `ruc` de 11 dígitos (`^[0-9]{11}$`) |
| `historial_animal` | `codigo` | `^((VAC\|CUY\|OV)-[0-9]{3}\|LOTE-[A-Z]+(-[A-Z0-9]+)+)$` (arete `VAC-001` o lote `LOTE-CUY-2026-01`) |
| `historial_animal` | `especie`, `proposito`, `estado` | `enum` de los catálogos de SQL (`Vacuno`/`Cuy`/`Ovino`; `Carne`, `Leche`, …; `Vivo`, `Vendido`, …) |
| `historial_animal` | `tipo_registro` | `oneOf`: un `Animal` exige sexo `M`/`F`, estado vital, `fecha_nacimiento` y `genealogia`; un `Lote` exige sexo `Macho`/`Hembra`/`Mixto`, estado `Activo`/`Cerrado` y el subdocumento `lote` |
| `historial_animal` | `pesajes[].peso_kg` | Número mayor que 0 y hasta 2000 |
| `historial_animal` | `eventos_sanitarios[]` | `fecha`, `tipo` (`Diagnóstico`/`Tratamiento`) y `responsable` obligatorios; `resultado` y `tipo_tratamiento` con los valores de SQL |
| `historial_animal` | `genealogia.ancestros[].generacion` | Entero entre 1 y 5 |
| `historial_animal` | `lote.cantidad_inicial` / `cantidad_actual` | Entero `>= 1` / `>= 0` |
| `bitacora_campo` | `tipo_registro` | `anyOf`: un registro `Cosecha` exige `cosecha` y uno `Siniestro` exige `siniestro` |
| `bitacora_campo` | `clima` | `temp_min_c` y `temp_max_c` entre -30 y 50 °C; humedad de 0 a 100 %; precipitación y viento `>= 0`; `fuente` en `Estación propia`, `SENAMHI`, `Observación` |
| `bitacora_campo` | `siniestro` | `categoria` y `severidad` con los valores de SQL; `porcentaje_dano` de 0 a 100; `perdida_estimada >= 0` |
| `bitacora_campo` | `fotos[].ruta` | `^bitacora/E[0-9]+/AAAA-MM-DD/….(jpg\|jpeg\|png)$` |
| `bitacora_campo` | `cosecha` | `unidad` en `kg`, `t`, `saco`; `calidad` en `Primera` … `Descarte` |
| `incidencias` | `codigo` | `^INC-E[0-9]+-[0-9]{4}$` (por ejemplo, `INC-E1-0004`) |
| `incidencias` | `prioridad`, `estado` | `Baja`/`Media`/`Alta`/`Crítica`; `Abierta`/`En atención`/`Cerrada` |
| `incidencias` | Estado `Cerrada` | `anyOf`: exige `fecha_cierre`, `solucion` y `horas_resolucion` (la misma regla que la restricción `CHECK` de SQL) |
| `incidencias` | `fecha_cierre` | Expresión `$expr` combinada con el `$jsonSchema`: no puede ser anterior a `fecha_reporte` |
| `incidencias` | `comentarios[]` | `autor`, `fecha` y `texto` (1 a 1000 caracteres) obligatorios; adjuntos de tipo `imagen`, `video` o `documento` |
| `incidencias` | `historial_estados` | Al menos un elemento (`minItems: 1`) |
| `reportes_diarios` | `nivel_riesgo` | `Bajo`/`Medio`/`Alto` |
| `reportes_diarios` | `indicadores.*` | Los 10 indicadores obligatorios, enteros o números `>= 0` |
| `reportes_diarios` | `ventas.comprobantes[].numero` | `^[FBR][0-9]{3}-[0-9]{6}$` (por ejemplo, `F001-000118`) |
| `reportes_diarios` | `ventas.comprobantes[].productos` | Al menos un producto; `tipo` en `Animal`, `Lote`, `Cosecha`; cantidad y precio mayores que 0 |
| `reportes_diarios` | `alertas` | Máximo 10 elementos; `tipo` y `nivel` con los valores de la tabla `Alerta` |

Las reglas de unicidad no se pueden expresar con `$jsonSchema`; se implementan con índices únicos: `(id_empresa, codigo)` en `historial_animal` y en `incidencias`, y `(id_empresa, fecha)` en `reportes_diarios`.

Fragmento del validador de `incidencias`, que combina `$jsonSchema` con una expresión:

```javascript
validator: {
  $and: [
    { $jsonSchema: {
        bsonType: "object",
        required: ["version_esquema", "id_empresa", "empresa", "codigo", "tipo", "prioridad", "estado", /* ... */],
        properties: {
          codigo:    { bsonType: "string", pattern: "^INC-E[0-9]+-[0-9]{4}$" },
          prioridad: { enum: ["Baja", "Media", "Alta", "Crítica"] },
          estado:    { enum: ["Abierta", "En atención", "Cerrada"] },
          // ...
        },
        anyOf: [
          { properties: { estado: { enum: ["Abierta", "En atención"] } } },
          { properties: { estado: { enum: ["Cerrada"] } },
            required: ["fecha_cierre", "solucion", "horas_resolucion"] }
        ]
    } },
    { $expr: { $or: [
        { $eq: [{ $type: "$fecha_cierre" }, "missing"] },
        { $gte: ["$fecha_cierre", "$fecha_reporte"] }
    ] } }
  ]
},
validationLevel: "strict",
validationAction: "error"
```

Los validadores completos están en [`01_creacion_colecciones.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/01_creacion_colecciones.js).

#### Prueba de los validadores

El script [`03_prueba_validadores.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/03_prueba_validadores.js) toma documentos válidos ya cargados, les cambia un campo e intenta insertarlos. Las 19 pruebas dieron el resultado esperado:

| N.° | Colección | Caso | Resultado |
| :---: | :--- | :--- | :--- |
| 1 | `historial_animal` | Animal válido (copia de VAC-003 con otro arete) | Aceptado |
| 2 | `historial_animal` | Arete repetido en la misma empresa | Rechazado (llave duplicada) |
| 3 | `historial_animal` | Arete con formato inválido (`VACA-1`) | Rechazado |
| 4 | `historial_animal` | Animal sin genealogía | Rechazado |
| 5 | `historial_animal` | Lote con sexo de animal individual (`M`) | Rechazado |
| 6 | `historial_animal` | Pesaje con peso negativo | Rechazado |
| 7 | `historial_animal` | Evento sanitario de tipo no permitido | Rechazado |
| 8 | `bitacora_campo` | Temperatura mínima de 80 °C | Rechazado |
| 9 | `bitacora_campo` | Registro de tipo `Siniestro` sin evaluación del siniestro | Rechazado |
| 10 | `bitacora_campo` | Porcentaje de daño mayor que 100 | Rechazado |
| 11 | `bitacora_campo` | Foto con ruta o formato no permitido | Rechazado |
| 12 | `incidencias` | Incidencia cerrada sin fecha de cierre ni solución | Rechazado |
| 13 | `incidencias` | Fecha de cierre anterior al reporte | Rechazado |
| 14 | `incidencias` | Prioridad fuera del catálogo (`Urgente`) | Rechazado |
| 15 | `incidencias` | Comentario sin fecha | Rechazado |
| 16 | `reportes_diarios` | Segundo reporte de la misma empresa y día | Rechazado (llave duplicada) |
| 17 | `reportes_diarios` | Nivel de riesgo fuera del catálogo (`Crítico`) | Rechazado |
| 18 | `reportes_diarios` | Número de comprobante con formato inválido | Rechazado |
| 19 | `reportes_diarios` | Indicador negativo | Rechazado |

### 3.4.3. Patrones de modelo de datos

| Patrón | Dónde se aplica | Por qué |
| :--- | :--- | :--- |
| **Documentos embebidos** | Pesajes, eventos sanitarios, reproducción y movimientos en `historial_animal`; fotos, lecturas y labores en `bitacora_campo`; comentarios e historial de estados en `incidencias`; comprobantes y productos en `reportes_diarios` | Son relaciones uno a muchos en las que los elementos pertenecen a un solo documento, se leen siempre junto con él y no crecen sin límite: un animal tiene unos 12 pesajes al año y una incidencia, pocos comentarios. Así se evita unir tablas y la lectura se hace de una vez. |
| **Referencia** | `genealogia.padre` y `genealogia.madre` (código de otro documento de `historial_animal`); `id_sql`, `id_evento_sql` e `id_afectacion_sql` | Un animal es un documento propio y no se puede copiar dentro de sus hijos. La referencia por código permite recorrer la genealogía con `$graphLookup`. Los `id_sql` enlazan el documento con su fila en SQL Server. |
| **Referencia extendida** | `empresa`, `parcela`, `corral_actual`, `tipo` de incidencia, `registrado_por`, `responsable`, `cliente` | Se copian, junto con el identificador, los pocos campos que se muestran (nombre, cargo, hectáreas), de modo que no hace falta consultar otra colección ni SQL Server para mostrarlos. Son datos que casi no cambian. |
| **Polimórfico** | `historial_animal` (`tipo_registro`: `Animal` o `Lote`); `bitacora_campo` (`Monitoreo`, `Labor`, `Cosecha`, `Siniestro`); `eventos_sanitarios` (`Diagnóstico` o `Tratamiento`) | Documentos con forma distinta conviven en la misma colección porque se consultan juntos (por ejemplo, todos los tratados por una enfermedad, sean animales o lotes). El validador exige los campos propios de cada tipo con `oneOf` y `anyOf`. |
| **Árbol con arreglo de ancestros** | `genealogia.ancestros` | El árbol genealógico se guarda ya recorrido hasta 3 generaciones (padres, abuelos y bisabuelos), con parentesco y generación. Los ancestros de un animal se obtienen sin recursión, y con el índice sobre `genealogia.ancestros.codigo` también se encuentran los descendientes. |
| **Campos calculados** | `resumen_peso` (ganancia total y diaria), `horas_resolucion`, `lote.cantidad_actual`, `monto`, `subtotal` y `total_dia` | Se calculan una vez al escribir y no en cada lectura. Permiten comparar la ganancia de peso por raza o el tiempo de resolución por tipo sin recorrer los arreglos. |
| **Atributos** | `bitacora_campo.lecturas` (`{ variable, valor, unidad }`) | Las mediciones de campo cambian según la visita (humedad del suelo, pH, altura de planta, plantas con larvas). En lugar de un campo por medición, se usa un arreglo de pares con un solo índice `(lecturas.variable, lecturas.valor)`. |
| **Bucket por día** | `reportes_diarios` | Agrupa en un documento por empresa y día los indicadores, las ventas y las alertas de ese día. Las consultas por rango de fechas leen pocos documentos y el índice único `(id_empresa, fecha)` impide duplicarlos. |
| **Instantánea (snapshot)** | `reportes_diarios` | Conserva los valores tal como estaban al generarse, aunque luego cambien los datos de origen. |
| **Subconjunto** | `reportes_diarios.alertas` | Guarda solo las 5 alertas pendientes más importantes (primero las críticas). El total está en `indicadores.alertas_pendientes`, y el detalle completo, en la tabla `Alerta` de SQL Server. |
| **Versionado de esquema** | `version_esquema` en todos los documentos | Si la estructura cambia, los documentos nuevos usan la versión 2 y la aplicación puede leer ambas versiones mientras se migran los antiguos. |

#### Índices

| Colección | Índice | Uso |
| :--- | :--- | :--- |
| `historial_animal` | `UX_historial_empresa_codigo` (único) | Un código por empresa; búsqueda de un animal o lote |
| `historial_animal` | `IX_historial_enfermedad_fecha` (multiclave) | Animales y lotes con una enfermedad en un periodo |
| `historial_animal` | `IX_historial_especie_raza` | Agrupaciones por especie y raza |
| `historial_animal` | `IX_historial_ancestros` (multiclave) | Descendientes de un reproductor |
| `bitacora_campo` | `IX_bitacora_parcela_fecha` | Bitácora de una parcela ordenada por fecha |
| `bitacora_campo` | `IX_bitacora_siniestro_fecha` (parcial: solo registros con siniestro) | Siniestros por tipo y fecha |
| `bitacora_campo` | `IX_bitacora_temp_min` | Registros con heladas (temperatura bajo 0 °C) |
| `bitacora_campo` | `IX_bitacora_lecturas` (multiclave) | Búsqueda por tipo y valor de medición |
| `incidencias` | `UX_incidencias_empresa_codigo` (único) | Un código por empresa |
| `incidencias` | `IX_incidencias_estado_prioridad` | Incidencias abiertas por prioridad |
| `incidencias` | `IX_incidencias_tipo` | Agrupaciones por tipo |
| `incidencias` | `TX_incidencias_texto` (texto, idioma español) | Búsqueda por palabras en la descripción, la solución y los comentarios |
| `reportes_diarios` | `UX_reportes_empresa_fecha` (único) | Un reporte por empresa y día |
| `reportes_diarios` | `IX_reportes_fecha` | Rangos de fechas |
| `reportes_diarios` | `IX_reportes_alertas_criticas` | Días con alertas críticas sobre un umbral |
| `reportes_diarios` | `IX_reportes_productos` (multiclave) | Ventas de un producto |

# Capítulo IV: Implementación de base de datos

## 4.1. Sistema de gestión de base de datos
El Sistema de Gestión de Bases de Datos Relacional (RDBMS) constituye la plataforma tecnológica central para la persistencia transaccional y analítica del sistema AgriTech. Su función es centralizar la gestión operativa de los fundos agropecuarios, reemplazando la dependencia de anotaciones manuales en cuadernos por un repositorio relacional estructurado, íntegro y auditable.

El motor de base de datos asegura el cumplimiento riguroso de las propiedades ACID (Atomicidad, Consistencia, Aislamiento y Durabilidad), garantizando la integridad de datos entre las 41 entidades del dominio identificadas. Administra de forma consistente las transacciones de inventario en `Kardex_Inventario` y `Aplicacion_Insumo`, la asignación de tareas operativas (`Registro_Labor`, `Planificacion_Actividad`), la trazabilidad zootécnica y genealógica en `Animal`, `Empadre` y `Parto`, el control sanitario (`Diagnostico`, `Tratamiento_Sanitario`), y las transacciones comerciales en `Venta` y `Detalle_Venta`. Asimismo, provee el aislamiento necesario para soportar una arquitectura multiempresa (multi-tenant) a través de la entidad `Empresa`.

### 4.1.1. Evaluación y elección del sistema de gestión de base de datos relacional

#### A. Criterios de Selección
Para la selección del motor de base de datos relacional entre las opciones autorizadas por la cátedra (SQL Server, MySQL y Oracle), se establecieron parámetros de evaluación acordes a los requisitos funcionales (RF) y no funcionales (RNF) de AgriTech, tomando como referencia los criterios de evaluación de sistemas de gestión de bases de datos de Coronel y Morris (2023):

1. **Integridad Referencial y Restricciones Complejas (RNF-02, RF-04, RF-05):** Capacidad de soportar claves foráneas recursivas en la tabla `Animal` (`id_padre` e `id_madre`), permitiendo construir árboles genealógicos y validar mediante restricciones, funciones de usuario o triggers que no se programen cruces con consanguinidad en `Empadre`.
2. **Rendimiento en Consultas Complejas y Reportes (RNF-01):** Alta eficiencia del optimizador de consultas para resolver agregaciones y uniones multicapa entre tablas operativas (`Parcela`, `Ciclo_Siembra`, `Cosecha`, `Consumo_Alimentacion`, `Venta`) con tiempos de respuesta en pantalla inferiores a 1 segundo.
3. **Soporte Multi-tenant y Seguridad Granular (RF-11, RNF-05, RNF-07):** Soporte nativo de Row-Level Security (RLS) y esquemas para segmentar y aislar los registros de cada cliente a partir de `Empresa`, garantizando que la arquitectura soporte el crecimiento de múltiples fundos sin degradar tiempos de respuesta más allá de 2 segundos.
4. **Manejo de Concurrencia y Respaldo Transaccional (RNF-06):** Motor transaccional de alto rendimiento que evite bloqueos entre la carga operativa diaria y la emisión de reportes, junto con utilidades automáticas de generación de copias de seguridad (.bak).
5. **Ecosistema y Herramientas del Curso:** Compatibilidad con herramientas de administración visuales (SSMS), soporte en Visual Studio Code mediante la extensión ERD Editor y alineación estricta con las tecnologías relacionales requeridas en la guía de la asignatura.

---

#### B. Análisis Comparativo de Alternativas

| Criterio | Microsoft SQL Server | MySQL (Motor InnoDB) | Oracle Database |
| :--- | :--- | :--- | :--- |
| **Integración con Herramientas Académicas y Entorno** | Integración nativa con SQL Server Management Studio (SSMS), drivers directos en VS Code y soporte inmediato en la extensión ERD Editor. | Amplio soporte mediante MySQL Workbench y extensiones de VS Code; estándar en desarrollos web ligeros. | Requiere Oracle SQL Developer; instalación y configuración de clientes más pesada y compleja para entornos locales. |
| **Consultas Jerárquicas y Recursividad (Genealogía)** | Soporte óptimo y maduro para CTEs recursivas (`WITH`) y tipos especializados de jerarquía en dialecto T-SQL para cálculo de consanguinidad en `Animal`. | Soporte para CTEs a partir de la versión 8.0, pero con menor optimización y flexibilidad en recorridos recursivos profundos. | Soporte maduro para cláusulas jerárquicas nativas (`CONNECT BY / START WITH`) y CTEs recursivas con alto rendimiento. |
| **Aislamiento Multiempresa (Multi-tenancy)** | Soporte nativo y granular de Row-Level Security (RLS) mediante predicados de seguridad y esquemas de base de datos para aislar por `id_empresa`. | No cuenta con RLS nativo en su versión comunitaria; requiere control manual en cláusulas `WHERE` o particionado de bases de datos. | Soporte avanzado de Virtual Private Database (VPD) y RLS empresarial; curva de configuración más compleja. |
| **Integridad Transaccional y Rendimiento** | Excelente optimizador de costos para planes de ejecución, manejo transaccional robusto y aislamiento configurable mediante Snapshots. | Cumplimiento ACID confiable en InnoDB, pero optimizador con limitaciones en planes de ejecución de joins multicapa masivos. | Rendimiento empresarial líder en grandes volúmenes de datos transaccionales, requiriendo mayor asignación de memoria y CPU. |
| **Curva de Despliegue y Administración** | Rápida instalación y configuración local con SQL Server Express o Developer Edition; herramientas gráficas intuitivas para backups y monitoreo. | Muy ligera y de bajo consumo en entornos locales y contenedores. | Elevada complejidad de administración (gestión de instancias, tablespaces, listeners de red y licenciamiento restrictivo). |

---

#### C. Justificación y Elección del SGBD
Tras evaluar las alternativas frente a los requerimientos de la plataforma **AgriTech** y los lineamientos tecnológicos del curso, el equipo seleccionó **Microsoft SQL Server** como el Sistema de Gestión de Bases de Datos Relacional, sustentado en las siguientes razones técnicas:

1. **Aislamiento Multi-tenant Nativo mediante Row-Level Security (RF-11):** SQL Server permite implementar políticas de seguridad a nivel de fila (RLS) usando funciones de predicado en T-SQL. Esto asegura que cada fundo asociado a la entidad `Empresa` visualice únicamente su información operativa, evitando fugas de datos entre clientes sin recargar la capa de aplicación.
2. **Capacidad de Análisis Jerárquico para Genealogía (RF-04, RF-05):** El soporte avanzado de CTEs recursivas en T-SQL permite recorrer eficientemente las relaciones de parentesco en la tabla `Animal` (ascendencia y descendencia a través de `id_padre` e `id_madre`), posibilitando la detección y bloqueo inmediato de cruces consanguíneos en `Empadre`.
3. **Consistencia Transaccional e Integridad Referencial (RNF-02, RNF-06):** Brinda un control estricto en transacciones complejas que comprometen inventario (`Kardex_Inventario`), aplicaciones de campo (`Aplicacion_Insumo`) y ventas (`Venta`, `Detalle_Venta`), ofreciendo mecanismos sencillos y programables para respaldos automáticos periódicos.
4. **Compatibilidad Plena con las Tecnologías del Proyecto:** Facilita la generación, validación y ejecución de scripts DDL/DML directamente desde **ERD Editor** en Visual Studio Code y su posterior administración y monitoreo visual en **SQL Server Management Studio (SSMS)**.

---

#### D. Evidencia de Implementación del SGBD
A continuación, se presenta la evidencia de la instancia de base de datos relacional creada y conectada en **Microsoft SQL Server**:

![Instancia de Base de Datos en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_sql_server.png)

### 4.1.2. Evaluación y elección del sistema de gestión de base de datos no relacional

La sección 3.4 definió el enfoque no relacional de AgriTech: cuatro colecciones en **MongoDB** (`historial_animal`, `bitacora_campo`, `incidencias` y `reportes_diarios`) para la información de estructura flexible y dinámica. En esta sección se evalúan las alternativas de base de datos no relacional y se sustenta la elección del motor.

#### A. Criterios de Selección

Para elegir el SGBD no relacional se aplicaron los criterios siguientes, derivados de los requisitos de AgriTech:

1. **Modelo de documentos con estructura flexible (RF-02, RF-12):** capacidad de guardar en un solo documento registros con campos variables (mediciones de campo, fotos, datos climáticos y comentarios en hilo) sin migrar el esquema.
2. **Validación de esquema en la base de datos (RNF-02, RNF-08):** el motor debe permitir definir campos obligatorios, tipos, rangos y valores permitidos por colección, sin depender solo de la aplicación.
3. **Consultas de agregación y análisis (RF-08, RF-14):** soporte de filtros, agrupaciones, ordenamientos y funciones de fecha sobre documentos anidados (por ejemplo, pérdidas por siniestro por cultivo y mes).
4. **Escalabilidad y rendimiento (RNF-01, RNF-07):** crecimiento horizontal del almacenamiento y tiempos de respuesta inferiores a 1 segundo en las consultas de reporte.
5. **Compatibilidad con el ecosistema del curso:** cliente gráfico (MongoDB Compass), ejecución local, driver oficial e ingeniería inversa para el diagrama de documentos (Hackolade).
6. **Costo de licenciamiento:** edición gratuita suficiente para desarrollar y sustentar el proyecto.

#### B. Análisis Comparativo de Alternativas

| Criterio | MongoDB | Apache Cassandra | Couchbase | Firebase Firestore |
| :--- | :--- | :--- | :--- | :--- |
| **Modelo de datos** | Documentos BSON/JSON con subdocumentos y arreglos anidados | Familias de columnas (*wide-row*) con esquema fijo en CQL | Documentos JSON con acceso clave-valor | Documentos JSON jerárquicos (colecciones y subcolecciones) |
| **Validación de esquema** | Validador `$jsonSchema` por colección con `validationLevel` y `validationAction` (MongoDB, s. f.) | Esquema fijo definido en CQL; no valida documentos flexibles | Validación por documento, opcional y orientada a la aplicación | Reglas de seguridad y validación básicas en la nube |
| **Consultas y agregación** | *Aggregation pipeline* (`$match`, `$group`, `$lookup`, `$graphLookup`) e índices multiclave | CQL limitado a la clave de partición; sin uniones ni agregaciones complejas | N1QL (SQL para documentos) y vistas *map-reduce* | Consultas simples por colección; agregaciones básicas (`count`, `sum`, `average`), sin un *pipeline* como el de MongoDB |
| **Escalabilidad** | *Sharding* horizontal y réplicas | Escalamiento lineal, orientado a alta escritura distribuida | Clústeres con *sharding* y réplica | Escalado administrado por el proveedor |
| **Rendimiento** | Buen rendimiento en lectura de documentos completos y escritura con índices | Muy alto en escritura masiva; lectura por clave de partición | Baja latencia por uso de memoria y disco | Latencia dependiente de la red y del plan contratado |
| **Despliegue y costo** | *Community Edition* gratuita; ejecución local en `localhost:27017` | *Open source*, pero de operación y mantenimiento complejos | *Community Edition* gratuita; funciones empresariales de pago | Servicio en la nube; requiere conexión a internet y un plan |
| **Herramientas y compatibilidad** | MongoDB Compass (con MONGOSH), driver oficial y plugin de MongoDB en Hackolade | `cqlsh` y herramientas de terceros | Consola web y SDK | Consola web y SDK de Firebase |
| **Ajuste a AgriTech** | **Alto:** documentos polimórficos, fotos y clima embebidos y ejecución local | **Bajo:** obliga a modelar una tabla por consulta y no cubre los reportes | **Medio:** N1QL es útil, pero el ecosistema local es menos usado en el curso | **Bajo:** dependencia de la nube y limitado para análisis y trabajo local |

---

#### C. Justificación y Elección del SGBD No Relacional

Tras comparar las alternativas frente a los requerimientos de **AgriTech**, el equipo seleccionó **MongoDB** como Sistema de Gestión de Base de Datos no relacional, sustentado en las siguientes razones técnicas:

1. **Modelo documental para los datos de estructura variable (RF-02, RF-12):** cada visita a una parcela se guarda como un documento de `bitacora_campo` que reúne en una sola lectura el clima, las mediciones de campo (`lecturas`), las labores, la cosecha, la evaluación del siniestro y las fotos. Los campos pueden variar de un documento a otro (un riego, una cosecha o un siniestro tienen estructuras distintas) sin modificar el esquema.
2. **Validación del esquema en la propia base de datos (RNF-02, RNF-08):** MongoDB permite declarar un validador `$jsonSchema` por colección con `validationLevel: "strict"` y `validationAction: "error"`, de modo que un documento inválido se rechaza aunque provenga de otra aplicación (MongoDB, s. f.). Es la misma estrategia aplicada en la sección 3.4.2.
3. **Consultas de agregación para los reportes (RF-08, RF-14):** la *aggregation pipeline* (`$match`, `$group`, `$sort`, `$dateToString`, `$graphLookup`) resuelve las consultas de la sección 4.4.2 —siniestros por tipo y mes, registros con helada y parcelas más afectadas— sin unir tablas.
4. **Rendimiento y escalabilidad documental:** los estudios comparativos de bases NoSQL confirman que MongoDB es una alternativa competitiva en el modelo de documentos y que la elección del motor depende del modelo de datos y de la carga de trabajo (Kausar et al., 2022; Carvalho et al., 2023). El crecimiento horizontal mediante *sharding* y réplicas cubre el requisito de escalabilidad (RNF-07).
5. **Ecosistema local, gratuito y compatible con las herramientas del curso:** MongoDB *Community Edition* se instala en el equipo sin costo de licencia, se administra con **MongoDB Compass** (pestaña MONGOSH) y su estructura puede leerse por ingeniería inversa en **Hackolade** para el diagrama de documentos de la sección 4.2.2.

---

#### D. Evidencia de Instalación de MongoDB

A continuación se presenta la evidencia de la instalación local de **MongoDB** y de la conexión de **MongoDB Compass** a la instancia `localhost:27017`:

![Evidencia de instalación de MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_mongodb_instalacion.png)

La figura muestra la versión instalada (`mongod` 9.0.8 y `mongosh` 2.14.4), la conexión a `mongodb://localhost:27017/AgriTechNoSQL` con sus cuatro colecciones y la misma base abierta en **MongoDB Compass**.

## 4.2. Diagramas de datos

### 4.2.1. Diagrama entidad-relación físico

En esta sección se resume la materialización física de la arquitectura relacional de **AgriTech** en **Microsoft SQL Server (T-SQL)** para las 41 tablas del dominio (el detalle completo columna por columna se encuentra en [`4.2_Diagramas_de_datos.md`](Capitulo_4_Implementacion_de_base_de_datos/4.2_Diagramas_de_datos.md)).

#### A. Convenciones de Mapeo Físico (T-SQL)

| Tipo Lógico | Tipo Físico (T-SQL) | Criterio de Implementación |
| :--- | :--- | :--- |
| `INT` (PK subrogada) | `INT IDENTITY(1,1)` | Generación autoincremental para claves primarias subrogadas. |
| `BOOLEAN` | `BIT` | Valores `0`/`1` con `DEFAULT 1` para borrado lógico y estados activos. |
| `TIMESTAMP` | `DATETIME2(0)` | Precisión al segundo con `DEFAULT SYSDATETIME()` (evita el tipo obsoleto `ROWVERSION`). |
| `TEXT` | `VARCHAR(MAX)` | Reemplaza al tipo obsoleto `TEXT` permitiendo funciones de cadena estándar. |
| `DECIMAL(p,s)` | `DECIMAL(p,s)` | Precisión fija para montos, hectáreas, dosis y pesajes. |
| Dato derivado | Columna calculada `PERSISTED` | `Detalle_Venta.subtotal = cantidad * precio_unitario`. |
| Aislamiento multiempresa | FK compuestas `(id_empresa, id_x)` + RLS | Impiden relacionar datos de empresas distintas y filtran las filas por la empresa de la sesión. |
| Integridad Referencial | `ON DELETE NO ACTION` | Evita rutas de cascada múltiples (*Error 1785* en SQL Server) hacia `Empresa`. |

#### B. Resumen del Modelo Físico por Módulos (41 Tablas)

| Módulo | Tablas Implementadas (41) | Claves y Restricciones Clave (`PK`, `FK`, `NOT NULL`, `CHECK`, `DEFAULT`) |
| :--- | :--- | :--- |
| **1. Seguridad y Multiempresa** | `Empresa`, `Rol`, `Trabajador`, `Usuario`, `Usuario_Rol` | `PK` compuesta en `Usuario_Rol`; `CHECK` de RUC (11 dígitos), DNI (8 dígitos) y formato de `email`; `fecha_ingreso >= fecha_nacimiento`; valores `DEFAULT` de auditoría y estado activo. |
| **2. Gestión Laboral y Planificación** | `Tipo_Labor`, `Registro_Labor`, `Planificacion_Actividad` | `horas_invertidas > 0 AND <= 24`; dominio de estados en planificación (`Pendiente`, `En Progreso`, `Completada`, `Vencida`). |
| **3. Gestión Agrícola** | `Parcela`, `Especie_Cultivo`, `Ciclo_Siembra`, `Cosecha` | Áreas, días promedio y cosechas estrictamente positivos (`> 0`); validación cronológica `fecha_fin_esperada >= fecha_inicio`; estados controlados por `CHECK`. |
| **4. Ganadería, Genealogía y Reproducción** | `Especie_Animal`, `Raza`, `Corral`, `Lote_Animal`, `Movimiento_Lote`, `Animal`, `Historial_Animal`, `Control_Peso`, `Empadre`, `Parto` | `FK` compuestas recursivas `id_padre` e `id_madre` en `Animal`; baja con fecha y causa; lote con sexo, etapa y estado; movimientos de lote (muerte, venta, traslado, saca, descarte); pesaje por muestra en lotes; `crias_vivas + crias_muertas > 0` en `Parto`. |
| **5. Sanidad y Alimentación** | `Enfermedad`, `Diagnostico`, `Tratamiento_Sanitario`, `Racion_Dieta`, `Consumo_Alimentacion` | Dominios de gravedad y resultados (`Positivo`, `Negativo`, `Sospechoso`); diagnóstico y tratamiento a un animal o a un lote (con cantidad afectada o tratada); XOR triple en `Consumo_Alimentacion` (animal, lote o corral) y vínculo con la salida del Kardex. |
| **6. Inventario e Insumos** | `Categoria_Insumo`, `Insumo`, `Kardex_Inventario`, `Aplicacion_Insumo` | Tipos de movimiento (`ENTRADA`, `SALIDA`, `MERMA`); `stock_minimo >= 0`; regla XOR en `Aplicacion_Insumo` (`Ciclo_Siembra` o `Tratamiento_Sanitario`). |
| **7. Comercialización y Ventas** | `Cliente`, `Venta`, `Detalle_Venta` | Documentos (`DNI`, `RUC`, `Pasaporte`) y comprobantes (`Boleta`, `Factura`, `Recibo Interno`); regla XOR triple en `Detalle_Venta` (animal, lote o cosecha) y `subtotal` calculado. |
| **8. Siniestros** | `Tipo_Siniestro`, `Evento_Siniestro`, `Afectacion_Siniestro` | Categorías del catálogo; severidad y estado; cada afectación corresponde a una sola parcela, ciclo, corral, lote o animal; porcentaje de daño entre 0 y 100. |
| **9. Incidencias** | `Tipo_Incidencia`, `Incidencia` | Prioridad (`Baja` a `Crítica`) y estado; una incidencia cerrada exige fecha de cierre y solución. |
| **10. Alertas y Reportes** | `Alerta`, `Reporte_Diario` | Tipos y niveles de alerta; atención con fecha y usuario; un reporte por empresa y fecha con nivel de riesgo. |

#### C. Estrategia de Restricciones `UNIQUE` e Índices Únicos Filtrados

| Categoría | Restricciones / Índices Aplicados | Propósito en Arquitectura Multi-tenant |
| :--- | :--- | :--- |
| **Globales** | `UQ_Empresa_Ruc`, `UQ_Empresa_Nombre`, `UQ_Usuario_Email`, `UQ_Rol_NombreRol`, `UQ_EspecieCultivo_Nombre`, `UQ_EspecieAnimal_Nombre`, `UQ_CategoriaInsumo_Nombre`, `UQ_TipoSiniestro_Nombre` | Garantizan unicidad absoluta en credenciales de acceso, empresas SaaS y catálogos maestros del sistema. |
| **Catálogo Jerárquico** | `UQ_Raza_Especie_Nombre`, `UQ_Enfermedad_Especie_Nombre`, `UQ_RacionDieta_Especie_Nombre` | Evitan duplicados dentro de una misma especie animal. |
| **Compuestas *Multi-tenant*** | `UQ_Usuario_Empresa_NombreUsuario`, `UQ_Trabajador_Empresa_Dni`, `UQ_TipoLabor_Empresa_Nombre`, `UQ_Parcela_Empresa_Nombre`, `UQ_Corral_Empresa_Nombre`, `UQ_Animal_Empresa_CodigoArete`, `UQ_LoteAnimal_Empresa_Codigo`, `UQ_Insumo_Empresa_Nombre`, `UQ_Cliente_Empresa_Documento`, `UQ_Venta_Empresa_Comprobante`, `UQ_TipoIncidencia_Empresa_Nombre`, `UQ_<Tabla>_Empresa_Id` | Aíslan la unicidad por `id_empresa`, permitiendo que distintos fundos utilicen nombres equivalentes (ej. `"Hectárea 1"`) o compartan clientes/veterinarios sin colisiones. |
| **Relación 1:1 y Operativas** | `UQ_Parto_Empadre`, `UQ_Empadre_Padre_Madre_Fecha`, `UQ_CicloSiembra_Parcela_Cultivo_Inicio`, `UQ_Planificacion_Trabajador_Horario`, `UQ_ReporteDiario_Empresa_Fecha` | Materializan la relación `1:0..1` entre `Empadre` y `Parto`, un reporte por empresa y día, y previenen cruces de horario o registros duplicados en el mismo día. |
| **Índices Únicos Filtrados (T-SQL)** | `UX_ControlPeso_Animal_Fecha`, `UX_ControlPeso_Lote_Fecha`, `UX_DetalleVenta_Venta_Animal`, `UX_DetalleVenta_Venta_Lote`, `UX_DetalleVenta_Venta_Cosecha`, `UX_Usuario_Trabajador` | Índices con cláusula `WHERE col IS NOT NULL` que impiden pesajes duplicados en el día o ítems repetidos en una venta sin bloquear valores `NULL` de las columnas XOR. |

#### D. Vista del Diagrama Entidad-Relación Físico

El código PlantUML del diagrama se encuentra en [`AgriTechDB_Fisico.puml`](Capitulo_4_Implementacion_de_base_de_datos/diagramas/AgriTechDB_Fisico.puml).

![Diagrama Entidad-Relación Físico - AgriTechDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/AgriTechDB_ERD_Fisico_2.svg)

#### E. Evidencia de Implementación del Diagrama Físico

![Evidencia del Diagrama Físico en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_diagrama_fisico.png)

### 4.2.2. Diagrama de documentos (Hackolade)

La base no relacional **`AgriTechNoSQL`** (MongoDB) contiene las cuatro colecciones definidas en la sección 3.4.1. Cada colección agrupa documentos con subdocumentos y arreglos embebidos, y enlaza con SQL Server mediante los campos `id_sql`, `id_evento_sql` y `id_afectacion_sql`.

#### A. Estructura de los documentos

| Colección | Documento raíz | Campos principales | Subdocumentos y arreglos embebidos | Referencias |
| :--- | :--- | :--- | :--- | :--- |
| `historial_animal` | Un animal o un lote (`tipo_registro`) | `version_esquema`, `id_empresa`, `empresa`, `codigo`, `especie`, `raza`, `sexo`, `fecha_nacimiento`, `proposito`, `estado`, `corral_actual`, `ultima_actualizacion` | `genealogia`, `pesajes[]`, `resumen_peso`, `eventos_sanitarios[]`, `reproduccion[]`, `historial_ubicacion[]`, `lote` | `genealogia.padre` y `genealogia.madre` → `codigo` de otro documento de la colección; `id_sql` → `Animal` / `Lote_Animal` |
| `bitacora_campo` | Una visita o registro de campo en una parcela | `version_esquema`, `id_empresa`, `empresa`, `parcela`, `ciclo`, `fecha`, `tipo_registro`, `registrado_por`, `observaciones`, `etiquetas[]` | `clima`, `lecturas[]`, `labores[]`, `cosecha`, `siniestro`, `fotos[]` | `parcela.id_sql` → `Parcela`; `ciclo.id_sql` → `Ciclo_Siembra`; `siniestro.id_evento_sql` / `id_afectacion_sql` → `Evento_Siniestro` / `Afectacion_Siniestro` |
| `incidencias` | Una incidencia con su hilo de comentarios | `version_esquema`, `id_sql`, `id_empresa`, `empresa`, `codigo`, `tipo`, `prioridad`, `estado`, `descripcion`, `ubicacion`, `reportado_por`, `responsable`, `fecha_reporte`, `etiquetas[]`, `fecha_cierre`, `solucion`, `horas_resolucion` | `comentarios[]` (con `adjuntos[]`), `historial_estados[]` | `id_sql` → `Incidencia` |
| `reportes_diarios` | El reporte de una empresa en un día | `version_esquema`, `id_empresa`, `empresa`, `fecha`, `nivel_riesgo`, `generado_en` | `indicadores`, `ventas` (`comprobantes[].productos[]`), `alertas[]` | `id_empresa` → `Empresa`; datos tomados de `Venta`, `Detalle_Venta` y `Alerta` |

#### B. Relaciones entre colecciones y documentos

- **Documentos embebidos (composición):** los pesajes, eventos sanitarios, reproducción y movimientos pertenecen a un documento de `historial_animal`; el clima, las lecturas, las labores, la cosecha, el siniestro y las fotos pertenecen a un documento de `bitacora_campo`; los comentarios y el historial de estados pertenecen a una incidencia; los indicadores, los comprobantes con sus productos y las alertas pertenecen a un reporte diario.
- **Referencia entre documentos:** `historial_animal.genealogia.padre` y `genealogia.madre` guardan el `codigo` de otro documento de la misma colección; esa referencia permite recorrer la genealogía con `$graphLookup` y encontrar descendientes con el índice `IX_historial_ancestros`.
- **Referencia extendida a la empresa:** los cuatro tipos de documento guardan `id_empresa` y el subdocumento `empresa: { id_empresa, nombre }` (el reporte diario agrega el `ruc`), sin necesidad de consultar otra colección.
- **Enlace con SQL Server:** `id_sql`, `id_evento_sql` e `id_afectacion_sql` identifican la fila de `AgriTechDB` que originó el documento; los datos que solo existen en MongoDB (fotos, clima, comentarios) tienen `id_sql: null`.
- **Índices:** los índices de la sección 3.4.3 (`UX_historial_empresa_codigo`, `IX_historial_enfermedad_fecha`, `IX_bitacora_parcela_fecha`, `IX_bitacora_siniestro_fecha`, `IX_bitacora_temp_min`, etc.) respaldan las consultas de la sección 4.4.2 sobre este diagrama.

#### C. Ingeniería inversa en Hackolade

El diagrama de documentos se obtuvo directamente de la base con la opción de ingeniería inversa de **Hackolade**. Adicionalmente, se añadió la relación de auto-referencia de la genealogía (cardinalidad `1` a `0..n`).

**Modelo de Hackolade:** [`AgriTechDB_Hackolade.hck.json`](Capitulo_4_Implementacion_de_base_de_datos/diagramas/AgriTechDB_Hackolade.hck.json)

#### D. Evidencia de Implementación del Diagrama de Documentos

![Diagrama de documentos de AgriTechNoSQL (Hackolade)](Capitulo_4_Implementacion_de_base_de_datos/diagramas/AgriTechDB_Hackolade.png)

El diagrama muestra las dos relaciones añadidas: `genealogia.padre` y `genealogia.madre` aparecen marcadas como `fk` y unidas por su línea de relación con `historial_animal.codigo`.

## 4.3. Scripts de creación de la base de datos

En esta sección se documentan los scripts desarrollados para implementar las dos bases de datos del proyecto: los scripts **T-SQL (Microsoft SQL Server)** de la base relacional **`AgriTechDB`**, con su lógica automática (triggers y procedimientos) y la carga de datos de prueba, y los scripts **mongosh (MongoDB)** de la base no relacional **`AgriTechNoSQL`**. Los scripts se encuentran separados en archivos independientes dentro de la carpeta [`scripts/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/) y de sus subcarpetas [`scripts/sqlserver/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/) y [`scripts/mongodb/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/).

---

### 4.3.1. Scripts de creación y carga de datos de la base de datos relacional

#### Orden de ejecución

| Orden | Archivo | Contenido |
| :---: | :--- | :--- |
| 1 | [`sqlserver/01_creacion_esquema_agritech.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/01_creacion_esquema_agritech.sql) | Crea la base `AgriTechDB`, las 41 tablas, sus restricciones y la seguridad a nivel de fila (RLS) |
| 2 | [`sqlserver/02_triggers_procedimientos.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/02_triggers_procedimientos.sql) | Funciones, 20 triggers y 2 procedimientos almacenados |
| 3 | [`sqlserver/03_carga_datos_agritech.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/03_carga_datos_agritech.sql) | Datos de prueba de 3 empresas (junio a diciembre de 2026) y primera ejecución del proceso diario |
| 4 | [`04_consultas/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/) | Consultas de cada integrante (sección 4.4) |
| 5 (opcional) | [`sqlserver/05_carga_masiva.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/05_carga_masiva.sql) | Crea la base `AgriTechDB_Masiva` con los datos de prueba multiplicados por 1000, para medir consultas y comparar con MongoDB |
| — | [`sqlserver/06_programar_reporte_diario.bat`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/06_programar_reporte_diario.bat) | Ejecución diaria automática de las alertas programadas y del reporte diario |

Los scripts se ejecutan en SQL Server Management Studio conectándose a la instancia `localhost` (o desde consola con `sqlcmd -S localhost -E -I -i <archivo>`). El script 01 elimina y vuelve a crear la base, por lo que toda la secuencia puede repetirse desde cero.

---

#### A. Script de Creación del Esquema (DDL)

- **Archivo fuente:** [`scripts/sqlserver/01_creacion_esquema_agritech.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/01_creacion_esquema_agritech.sql)
- **Base de datos creada:** `AgriTechDB`

El script crea las **41 tablas** en orden de dependencias, con 90 llaves foráneas y las restricciones `CHECK`, `UNIQUE` y `DEFAULT` detalladas en la sección 4.2.1:

| Módulo | Tablas | Aspectos clave implementados |
| :--- | :--- | :--- |
| **1. Seguridad y Multiempresa** | `Empresa`, `Rol`, `Trabajador`, `Usuario`, `Usuario_Rol` | `CHECK` de RUC (11 dígitos) y DNI (8 dígitos); `UNIQUE` por empresa; relación 1:0..1 entre `Trabajador` y `Usuario` con el índice único filtrado `UX_Usuario_Trabajador` y llave foránea compuesta. |
| **2. Gestión Laboral y Planificación** | `Tipo_Labor`, `Registro_Labor`, `Planificacion_Actividad` | Horas entre 0 y 24; llaves compuestas para que la labor y el trabajador sean de la misma empresa; `UNIQUE` que impide cruces de horario. |
| **3. Gestión Agrícola** | `Parcela`, `Especie_Cultivo`, `Ciclo_Siembra`, `Cosecha` | Coherencia de fechas; ciclo "En curso" sin fecha de fin real; estado "Siniestrado"; unidades (`kg`, `t`, `saco`) y calidades de cosecha. |
| **4. Ganadería, Genealogía y Reproducción** | `Especie_Animal`, `Raza`, `Corral`, `Lote_Animal`, `Movimiento_Lote`, `Animal`, `Historial_Animal`, `Control_Peso`, `Empadre`, `Parto` | Días de gestación por especie; tipo de corral; sexo, etapa y estado del lote; movimientos de lote; padre y madre con llaves compuestas recursivas; baja del animal con fecha y causa; pesaje por muestra en lotes; parto con lote de destino. |
| **5. Sanidad y Alimentación** | `Enfermedad`, `Diagnostico`, `Tratamiento_Sanitario`, `Racion_Dieta`, `Consumo_Alimentacion` | Diagnóstico y tratamiento a un animal o a un lote (con cantidad afectada o tratada); tipos de tratamiento; consumo vinculado a la salida del almacén. |
| **6. Inventario e Insumos** | `Categoria_Insumo`, `Insumo`, `Kardex_Inventario`, `Aplicacion_Insumo` | Movimientos `ENTRADA`, `SALIDA` y `MERMA`; aplicación en un ciclo o en un tratamiento (exclusivos). |
| **7. Comercialización y Ventas** | `Cliente`, `Venta`, `Detalle_Venta` | Cliente y usuario de la misma empresa que la venta; `subtotal` como columna calculada; un animal se vende con cantidad 1 y un lote en cantidades enteras. |
| **8. Siniestros** | `Tipo_Siniestro`, `Evento_Siniestro`, `Afectacion_Siniestro` | Catálogo por categoría (climático, geológico/hídrico, biológico, otro); severidad y estado; cada afectación corresponde a una sola parcela, ciclo, corral, lote o animal. |
| **9. Incidencias** | `Tipo_Incidencia`, `Incidencia` | Prioridad y estado; una incidencia cerrada exige fecha de cierre y solución. |
| **10. Alertas y Reportes** | `Alerta`, `Reporte_Diario` | Tipos y niveles de alerta; una alerta atendida exige fecha de atención; un reporte por empresa y día. |

**Seguridad a nivel de fila (RLS).** El script crea el esquema `seguridad` con:

- `seguridad.fn_Filtro_Empresa(@id_empresa)`: función de predicado que permite ver una fila si el usuario es `db_owner` o si su sesión pertenece a esa empresa.
- `seguridad.sp_Establecer_Empresa @id_empresa`: guarda la empresa de la sesión con `sp_set_session_context`.
- `seguridad.Politica_Multiempresa`: política que filtra las tablas con `id_empresa` y bloquea insertar filas de otra empresa.

```sql
-- Ejemplo: un usuario de la aplicación solo ve los datos de su empresa
EXEC seguridad.sp_Establecer_Empresa @id_empresa = 2;
SELECT * FROM dbo.Animal;   -- solo devuelve animales de la empresa 2
```

##### Evidencia de Compilación del Script DDL

![Evidencia de compilación DDL](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_sql_01_esquema.jpg)

---

#### B. Script de Triggers y Procedimientos Almacenados

- **Archivo fuente:** [`scripts/sqlserver/02_triggers_procedimientos.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/02_triggers_procedimientos.sql)
- **Prerrequisito:** `01_creacion_esquema_agritech.sql`

Las reglas de negocio que involucran varias tablas (sección 2.2.3) no pueden validarse con un `CHECK`, por eso se implementan con triggers. Todos son `AFTER`, trabajan por conjuntos (`inserted` / `deleted`), y cuando una regla no se cumple lanzan un error con `THROW` (códigos 50001 a 50110), lo que revierte la operación completa.

##### Funciones de apoyo

| Función | Devuelve |
| :--- | :--- |
| `dbo.fn_Stock_Insumo(@id_insumo)` | Stock actual: entradas menos salidas y mermas del Kardex |
| `dbo.fn_Cantidad_Usada_Kardex(@id_kardex)` | Cantidad ya usada de una salida de almacén (aplicaciones más consumos, convertidos a kg) |
| `dbo.fn_Ocupacion_Corral(@id_corral)` | Animales vivos del corral más los animales de sus lotes activos |

##### Triggers

| Trigger | Tabla y evento | Tipo | Qué hace |
| :--- | :--- | :--- | :--- |
| `trg_RegistroLabor_Validar` | `Registro_Labor` (INSERT, UPDATE) | Control | Trabajador y labor de la misma empresa; fecha no anterior al ingreso del trabajador |
| `trg_CicloSiembra_Validar` | `Ciclo_Siembra` (INSERT, UPDATE) | Control y procesamiento | Área sembrada y suma de ciclos en curso dentro del tamaño de la parcela; actualiza el estado de la parcela (En uso / Disponible) |
| `trg_Animal_Validar` | `Animal` (INSERT, UPDATE) | Control y procesamiento | Padre macho, madre hembra, misma especie y nacidos antes; lote de origen de la misma especie; alerta si el corral supera su capacidad |
| `trg_Animal_Historial` | `Animal` (UPDATE) | **Histórico** | Registra en `Historial_Animal` cada cambio de corral o de estado vital con el valor anterior, el nuevo, la fecha y el usuario |
| `trg_LoteAnimal_Validar` | `Lote_Animal` (INSERT, UPDATE) | Control y procesamiento | Al crear, cantidad actual igual a la inicial; impide modificar la cantidad actual directamente; alerta de capacidad del corral |
| `trg_MovimientoLote_Aplicar` | `Movimiento_Lote` (INSERT) | Control y procesamiento | Lote activo, fecha válida y misma empresa; resta los animales, impide cantidades negativas, cierra el lote en cero y cambia el corral en los traslados |
| `trg_MovimientoLote_Inmutable` | `Movimiento_Lote` (UPDATE, DELETE) | Control | Los movimientos no se modifican ni se eliminan |
| `trg_Empadre_Procesar` | `Empadre` (INSERT, UPDATE) | Control y procesamiento | Macho y hembra vivos, de la misma especie y empresa; calcula la fecha esperada de parto; detecta consanguinidad hasta 3 generaciones con una CTE recursiva y genera una alerta crítica |
| `trg_Parto_Procesar` | `Parto` (INSERT, UPDATE) | Control y procesamiento | Parto posterior al empadre y no fallido; lote de destino activo, de la misma especie y empresa; confirma la gestación |
| `trg_Diagnostico_Procesar` | `Diagnostico` (INSERT, UPDATE) | Control y procesamiento | Enfermedad de la especie, veterinario de la empresa, afectados no mayores al lote; alerta sanitaria en positivos graves o brotes |
| `trg_Tratamiento_Validar` | `Tratamiento_Sanitario` (INSERT, UPDATE) | Control | Coincidencia con su diagnóstico, especie, empresa y tamaño del lote |
| `trg_Consumo_Validar` | `Consumo_Alimentacion` (INSERT, UPDATE) | Control | Ración de la especie; salida de almacén de la misma empresa y suficiente |
| `trg_Kardex_ControlStock` | `Kardex_Inventario` (INSERT, UPDATE, DELETE) | Control y procesamiento | Impide stock negativo; trabajador de la empresa del insumo; alerta de reposición al llegar al stock mínimo |
| `trg_AplicacionInsumo_Validar` | `Aplicacion_Insumo` (INSERT, UPDATE) | Control | Proviene de una salida, de la misma empresa, sin exceder lo que salió |
| `trg_DetalleVenta_Procesar` | `Detalle_Venta` (INSERT) | Control y procesamiento | Producto de la empresa de la venta; animal vivo → "Vendido"; lote → movimiento de venta; cosecha sin exceder lo obtenido |
| `trg_DetalleVenta_Bloquear` | `Detalle_Venta` (UPDATE, DELETE) | Control | Las líneas de animales o lotes no se modifican ni eliminan; control de cosecha al editar |
| `trg_DetalleVenta_RecalcularMonto` | `Detalle_Venta` (INSERT, UPDATE, DELETE) | Procesamiento | Recalcula `Venta.monto_total` |
| `trg_EventoSiniestro_Alerta` | `Evento_Siniestro` (INSERT) | Procesamiento | Alerta según la severidad del siniestro |
| `trg_AfectacionSiniestro_Procesar` | `Afectacion_Siniestro` (INSERT) | Control y procesamiento | Misma empresa; ciclo al 100 % → "Siniestrado"; animal al 100 % → "Muerto"; pérdida en lote → movimiento de muerte |
| `trg_Incidencia_Alerta` | `Incidencia` (INSERT, UPDATE) | Procesamiento | Alerta cuando una incidencia es o pasa a ser crítica |

Algunos triggers se encadenan: una venta de lote (`trg_DetalleVenta_Procesar`) o un siniestro que afecta un lote (`trg_AfectacionSiniestro_Procesar`) insertan un movimiento de lote, que a su vez descuenta los animales mediante `trg_MovimientoLote_Aplicar`.

##### Procedimientos almacenados

| Procedimiento | Técnicas | Qué hace |
| :--- | :--- | :--- |
| `dbo.sp_Generar_Alertas_Programadas @fecha` | Transacción, `TRY...CATCH`, `THROW`, `OUTPUT` | Revisa lo que depende del paso del tiempo: partos esperados en los próximos 7 días, actividades planificadas vencidas (las marca como "Vencida") y ciclos que superaron su fecha de fin esperada |
| `dbo.sp_Generar_Reporte_Diario @fecha` | **Cursor**, **IF-ELSE**, transacción, `TRY...CATCH`, `THROW` | Recorre las empresas activas y guarda en `Reporte_Diario` sus indicadores del día (alertas, stock, animales, bajas, partos próximos, ventas, incidencias, siniestros y pérdidas del mes); clasifica el nivel de riesgo en Alto, Medio o Bajo y devuelve el reporte |

##### Evidencia de Compilación del Script de Triggers y Procedimientos

![Evidencia de triggers y procedimientos](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_sql_02_triggers.jpg)

---

#### C. Script de Carga de Datos de Prueba (DML)

- **Archivo fuente:** [`scripts/sqlserver/03_carga_datos_agritech.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/03_carga_datos_agritech.sql)
- **Prerrequisito:** scripts 01 y 02

Los datos se insertan en el orden en que ocurren en el negocio, de modo que los triggers los procesan: el script **no** escribe los totales de venta, la cantidad actual de los lotes, las fechas esperadas de parto, los estados de parcelas y ciclos ni las alertas; todo ello lo calculan los triggers.

1. **Tres empresas:** `Fundo AgroProyectados S.A.C.` (Lurín), `Granja San Isidro E.I.R.L.` (Huarochirí) y `Asociación Agropecuaria Valle del Mantaro` (Huancayo), con 8 trabajadores, 5 usuarios y 3 roles.
2. **Agrícola:** 6 parcelas, 4 cultivos (maíz chala, alfalfa, avena forrajera y papa), 7 ciclos y 4 cosechas; un ciclo atrasado genera una alerta agrícola.
3. **Ganadería:** 3 especies (vacuno, cuy y ovino), 13 animales individuales con un linaje de 3 generaciones (`VAC-001` y `VAC-002` → `VAC-003` → `VAC-005`), 6 lotes, pesajes individuales y por muestra, 8 empadres (uno consanguíneo, `VAC-001` x `VAC-005`, que genera alerta crítica) y 3 partos.
4. **Sanidad y alimentación:** diagnósticos individuales y brotes en lotes (salmonelosis y sarna), tratamientos con insumos del almacén y consumos de alimento vinculados a sus salidas del Kardex.
5. **Inventario:** 10 insumos y 22 movimientos de Kardex; tres insumos quedan en su stock mínimo y generan alertas de reposición.
6. **Siniestros:** catálogo de 9 tipos y 4 eventos (sequía, dos heladas y una plaga); la helada del Mantaro destruye un ciclo de papa (queda "Siniestrado") y mata 2 ovinos del lote.
7. **Ventas:** 6 clientes, 7 ventas y 10 líneas de detalle (animales, lotes y cosechas); el toro `VAC-007` pasa a "Vendido" y los lotes se descuentan automáticamente.
8. **Incidencias:** 6 tipos y 5 incidencias; una incidencia crítica (ingreso de ratas) genera alerta.
9. **Proceso diario:** al final se ejecutan `sp_Generar_Alertas_Programadas` y `sp_Generar_Reporte_Diario`.

##### Evidencia de Ejecución del Script DML

![Evidencia de ejecución DML](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_sql_03_carga.jpg)

---

#### D. Carga Masiva (opcional)

- **Archivo fuente:** [`scripts/sqlserver/05_carga_masiva.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/05_carga_masiva.sql)

Copia 1000 veces los datos de prueba en otra base, `AgriTechDB_Masiva` (unas 335 000 filas), sin modificar `AgriTechDB`. Cada copia representa otras 3 empresas, por lo que los identificadores no se repiten y las empresas 1, 2 y 3 conservan sus datos originales. Se usa para medir el efecto de los índices (sección 4.4.1 E) y para comparar SQL Server con MongoDB (sección 4.4.3), que tiene una carga equivalente en `mongodb/04_carga_masiva.js`.

##### Evidencia de Ejecución de la Carga Masiva

![Evidencia de carga masiva en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_sql_05_carga_masiva.jpg)

---

#### E. Programación del Reporte Diario

SQL Server Express no incluye SQL Server Agent, por lo que el proceso diario se programa con el **Programador de tareas de Windows**. El archivo [`sqlserver/06_programar_reporte_diario.bat`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/06_programar_reporte_diario.bat) ejecuta ambos procedimientos con `sqlcmd` y guarda un registro en `scripts/sqlserver/logs/`. La tarea se crea una sola vez con:

```bat
schtasks /Create /SC DAILY /ST 06:00 /TN "AgriTech_ReporteDiario" /TR "\"<ruta>\06_programar_reporte_diario.bat\""
```

Así, cada mañana el productor dispone de las alertas actualizadas y del reporte del día para tomar decisiones.

---

### 4.3.2. Scripts de creación y carga de datos de la base de datos no relacional

#### Orden de ejecución

| Orden | Archivo | Contenido |
| :---: | :--- | :--- |
| 1 | [`mongodb/01_creacion_colecciones.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/01_creacion_colecciones.js) | Crea la base `AgriTechNoSQL`, las 4 colecciones con su validador `$jsonSchema` y 16 índices |
| 2 | [`mongodb/02_carga_datos.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/02_carga_datos.js) | Datos de prueba de las 3 empresas, tomados de los datos de `03_carga_datos_agritech.sql` |
| 3 | [`mongodb/03_prueba_validadores.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/03_prueba_validadores.js) | 19 pruebas de los validadores (sección 3.4.2); no modifica los datos |
| 4 (opcional) | [`mongodb/04_carga_masiva.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/04_carga_masiva.js) | Crea la base `AgriTechNoSQL_Masiva` con los documentos multiplicados por 1000, equivalente a `05_carga_masiva.sql` |

Los scripts usan la sintaxis de **mongosh** y se probaron en MongoDB 8.2 (`localhost:27017`). Se pueden ejecutar de dos formas:

- **MongoDB Compass:** conectarse a `mongodb://localhost:27017`, abrir la pestaña **MONGOSH** de la parte inferior, pegar el contenido del script y presionar Enter.
- **Consola:** `mongosh "mongodb://localhost:27017" --file 01_creacion_colecciones.js` (y luego los scripts 02 y 03).

El script 01 elimina y vuelve a crear la base `AgriTechNoSQL`, por lo que la secuencia puede repetirse desde cero. Ninguno de los scripts modifica otras bases del servidor.

---

#### A. Script de Creación de Colecciones

- **Archivo fuente:** [`scripts/mongodb/01_creacion_colecciones.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/01_creacion_colecciones.js)
- **Base de datos creada:** `AgriTechNoSQL`

Cada colección se crea con `db.createCollection(nombre, { validator, validationLevel: "strict", validationAction: "error" })`. Las reglas de validación se describen en la sección 3.4.2. Los fragmentos que se repiten (referencia a la empresa, referencia a una persona y número no negativo) se definen una sola vez como constantes de JavaScript y se reutilizan en los cuatro validadores.

| Colección | Reglas destacadas del validador | Índices |
| :--- | :--- | :--- |
| `historial_animal` | `oneOf` para `Animal` y `Lote`; patrón del código; `enum` de especie, propósito y estado; pesos mayores que 0 | Único `(id_empresa, codigo)`; enfermedad y fecha de los eventos sanitarios; especie y raza; ancestros |
| `bitacora_campo` | `anyOf` según `tipo_registro`; rangos del clima; daño de 0 a 100 %; patrón de la ruta de las fotos | Parcela y fecha; tipo de siniestro y fecha (parcial); temperatura mínima; lecturas |
| `incidencias` | `anyOf` para el estado `Cerrada`; `$expr` para la fecha de cierre; patrón del código; `enum` de prioridad y estado | Único `(id_empresa, codigo)`; estado y prioridad; tipo; índice de texto en español |
| `reportes_diarios` | 10 indicadores obligatorios no negativos; patrón del número de comprobante; máximo 10 alertas | Único `(id_empresa, fecha)`; fecha; alertas críticas; productos vendidos |

Al terminar, el script lista cada colección con su validador y sus índices.

##### Evidencia de Ejecución del Script de Creación

![Evidencia de creación de colecciones](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_mongodb_creacion.png)

---

#### B. Script de Carga de Datos de Prueba

- **Archivo fuente:** [`scripts/mongodb/02_carga_datos.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/02_carga_datos.js)
- **Prerrequisito:** `01_creacion_colecciones.js`

Los datos corresponden a las mismas empresas, trabajadores, animales, parcelas, ventas, siniestros e incidencias de la base relacional. El script construye los documentos con funciones de JavaScript, de modo que los campos calculados no se escriben a mano:

- El árbol de ancestros se arma a partir del padre y la madre de cada animal.
- `resumen_peso` se calcula con el primer y el último pesaje.
- `horas_resolucion` se obtiene de las fechas de reporte y de cierre.
- `lote.cantidad_actual` resulta de restar los movimientos a la cantidad inicial.
- Los subtotales, montos y totales de venta se calculan a partir de cantidades y precios.

| Colección | Documentos | Contenido |
| :--- | :---: | :--- |
| `historial_animal` | 19 | Los 13 animales y 6 lotes de SQL Server, con el linaje `VAC-001`/`VAC-002` → `VAC-003` → `VAC-005`, el empadre consanguíneo `VAC-001` x `VAC-005`, los brotes de salmonelosis y sarna, 3 partos y los movimientos de lote |
| `bitacora_campo` | 24 | Registros de las 6 parcelas entre agosto y diciembre de 2026: siembras, riegos, 4 cosechas, 6 evaluaciones de siniestros (sequía, heladas, plaga y granizada), muestreos de suelo y 25 fotos |
| `incidencias` | 11 | Las 5 incidencias de SQL Server y 6 incidencias anteriores ya cerradas, con 34 comentarios en total |
| `reportes_diarios` | 225 | Un reporte por empresa y día del 01/10/2026 al 14/12/2026, con las 7 ventas de SQL Server (S/ 15 390) en sus fechas |

Los indicadores de `reportes_diarios` siguen la línea de tiempo de los datos de SQL Server: altas y bajas de animales, alertas, incidencias, siniestros y ventas. El nivel de riesgo se calcula con la misma regla que `sp_Generar_Reporte_Diario`. Los reportes del 14/12/2026 coinciden con los que genera ese procedimiento en `Reporte_Diario`; las tres empresas tienen riesgo Alto.

##### Evidencia de Ejecución del Script de Carga

![Evidencia de carga de datos en MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_mongodb_carga.png)

---

#### C. Prueba de los Validadores

- **Archivo fuente:** [`scripts/mongodb/03_prueba_validadores.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/03_prueba_validadores.js)
- **Prerrequisito:** scripts 01 y 02

El script copia documentos válidos, les cambia un campo e intenta insertarlos. Muestra si cada documento fue aceptado o rechazado y el motivo: no cumple el validador (código 121) o llave duplicada (código 11000). Las 19 pruebas dieron el resultado esperado; el detalle está en la sección 3.4.2.

##### Evidencia de la Prueba de Validadores

![Evidencia de prueba de validadores](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_mongodb_validadores.png)

## 4.4. Consultas

En esta sección se documentan las consultas desarrolladas sobre las dos bases de datos del proyecto: las consultas en **T-SQL** sobre **`AgriTechDB`** (Microsoft SQL Server) y las consultas en **mongosh** sobre **`AgriTechNoSQL`** (MongoDB). Cada consulta responde a los requisitos funcionales (**RF-01** a **RF-14**) o a una necesidad de información del área de cada integrante.

---

### 4.4.1. Consultas para la base de datos relacional

- **Carpeta fuente:** [`scripts/04_consultas/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/), con un archivo por integrante (`alvaro.sql`, `mauricio.sql`, `renzo.sql` y `jose.sql`).
- **Prerrequisito:** haber ejecutado los scripts 01, 02 y 03 descritos en la sección 4.3.1.

Cada integrante implementa cinco consultas sobre los módulos de su área. Entre ellas hay un procedimiento de reporte con `HAVING`, subconsultas y manejo de errores, y un procedimiento con cursor, `IF-ELSE` y manejo de errores. Cada integrante usa su propio rango de códigos de error para `THROW` (Alvaro 51000, Mauricio 52000, Renzo 53000 y José 54000). Los triggers y los procedimientos del proceso diario se describen en la sección 4.3.1.

#### A. Alvaro – Ganadería y genética

- **Archivo:** [`alvaro.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/alvaro.sql)

| N.º | Consulta | Requisitos | Tablas involucradas | Técnica T-SQL y lógica desarrollada |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Árbol Genealógico Recursivo y Detección de Consanguinidad** | RF-04, RF-05 | `Animal` | **CTE recursiva** (`WITH Ancestros`) que recorre `id_padre` e `id_madre` para detectar si el macho candidato (`VAC-001`) es ancestro de la hembra (`VAC-005`). Es la misma lógica que usa `trg_Empadre_Procesar`. |
| **2** | **Evolución de Ganancia de Peso (GDP)** | RF-03 | `Control_Peso`, `Animal`, `Raza` | **Funciones de ventana** (`LAG() OVER (PARTITION BY id_animal ORDER BY fecha_pesaje)`) y `DATEDIFF` para calcular la ganancia total y la ganancia diaria de peso. |
| **3** | **Eficiencia Reproductiva y Natalidad** | RF-04 | `Empadre`, `Animal` (doble alias), `Parto` | `LEFT JOIN` entre empadres y partos; muestra la fecha esperada de parto calculada por trigger y el porcentaje de supervivencia neonatal. |
| **4** | **Mortalidad por Lote y Etapa** | RF-03 | `Movimiento_Lote`, `Lote_Animal`, `Raza` | Procedimiento `dbo.sp_Reporte_Mortalidad_Lote`: suma las muertes por lote en un rango de fechas; el `HAVING` con subconsulta deja los lotes cuya tasa es igual o mayor que la tasa general de la empresa; `TRY…CATCH` y `THROW 51000–51002`. |
| **5** | **Ranking de Reproductores por Natalidad** | RF-04 | `Empadre`, `Parto`, `Animal`, `Raza`, `Especie_Animal` | Procedimiento `dbo.sp_Ranking_Reproductores`: cursor sobre los machos con empadres; calcula natalidad (partos / empadres concluidos) y supervivencia de crías; `IF…ELSE` los clasifica en Alto, Medio, Bajo o Sin resultados aún; `RANK()` por especie; `TRY…CATCH` y `THROW 51010–51011`. |

##### Evidencia de ejecución

**Consulta 1. Árbol genealógico y detección de consanguinidad**

![Resultado de la consulta 1](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta1.png)

`VAC-001` aparece en la generación 2 de los ancestros de `VAC-005`: es su abuelo, por lo que el cruce se marca con riesgo de consanguinidad.

**Consulta 2. Evolución de ganancia de peso**

![Resultado de la consulta 2](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta2.png)

`VAC-005` tiene la mayor ganancia diaria (0.903 kg/día en el primer intervalo), aunque baja hasta 0.700 kg/día en el último. El primer pesaje de cada animal muestra `NULL` porque no hay uno anterior con qué comparar.

**Consulta 3. Eficiencia reproductiva y natalidad**

![Resultado de la consulta 3](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta3.png)

De los cuatro empadres, uno ya tiene parto: una cría viva, nacida dos días antes de la fecha esperada. Los otros tres siguen en gestación.

**Consulta 4. Mortalidad por lote y etapa**

![Resultado de la consulta 4](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta4.png)

La tasa general de la empresa 1 es 6.67 % (9 muertes de 135 animales). La superan el lote de recría `LOTE-CUY-2026-03` (11.43 %, todas las muertes por un siniestro) y el lote de engorde `LOTE-CUY-2026-01` (8.33 %, sin muertes por siniestro).

**Consulta 5. Ranking de reproductores por natalidad**

![Resultado de la consulta 5](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta5.png)

En la empresa 1, `VAC-004` obtiene la clasificación Alto y `VAC-001` no tiene puesto porque su único empadre sigue en gestación. En la empresa 2, `CUY-001` queda en Medio por su supervivencia de 87.50 % (7 crías vivas y 1 muerta).

#### B. Mauricio – Agrícola, inventario, labores y siniestros

- **Archivo:** [`mauricio.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/mauricio.sql)

| N.º | Consulta | Requisitos | Tablas involucradas | Técnica T-SQL y lógica desarrollada |
| :---: | :--- | :--- | :--- | :--- |
| **6** | **Control de Stock Actual y Alertas de Reposición** | RF-02 | `Insumo`, `Empresa`, `Categoria_Insumo`, `Kardex_Inventario` | Agregación condicional (`SUM(CASE ...)`) con `COALESCE(..., 0)`, de modo que un insumo sin movimientos aparece con stock 0 y en estado `REPONER STOCK`. |
| **7** | **Trazabilidad y Costo de Insumos por Parcela y Ciclo** | RF-01, RF-02 | `Aplicacion_Insumo`, `Kardex_Inventario`, `Insumo`, `Ciclo_Siembra`, `Parcela`, `Especie_Cultivo` | Unión de varias tablas que calcula dosis aplicadas, costo total (`dosis_aplicada * costo_unitario`) y costo por hectárea sembrada. |
| **8** | **Productividad Laboral y Cumplimiento de Planificación** | RF-08 | `Trabajador`, `Registro_Labor`, `Planificacion_Actividad` | Subconsultas agregadas unidas por `LEFT JOIN` para cruzar horas trabajadas con tareas programadas, completadas y vencidas. |
| **9** | **Pérdidas por Siniestro por Cultivo y Temporada** | RF-12 | `Evento_Siniestro`, `Tipo_Siniestro`, `Afectacion_Siniestro`, `Ciclo_Siembra`, `Especie_Cultivo` | Procedimiento `dbo.sp_Reporte_Perdidas_Siniestro`: agrupa por temporada (`YEAR(fecha_inicio)`), cultivo y tipo de siniestro; `HAVING SUM(perdida_estimada) > (subconsulta AVG)`; `TRY…CATCH` y `THROW 52000–52002`. |
| **10** | **Costo por Hectárea Recorriendo Parcelas** | RF-01, RF-02 | `Parcela`, `Ciclo_Siembra`, `Aplicacion_Insumo`, `Kardex_Inventario` | Procedimiento `dbo.sp_Costo_Hectarea_Parcelas`: cursor sobre `Parcela`, costo total y costo por hectárea por parcela; `IF…ELSE` con el umbral `@umbral_ha`; `TRY…CATCH` y `THROW 52010–52012`. |

##### Evidencia de ejecución

**Consulta 6. Control de stock actual y alertas de reposición**

![Resultado de la consulta 6](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta6.png)

Dos de los seis insumos de la empresa 1 deben reponerse: la urea, con 7 sacos frente a un mínimo de 10, y el concentrado para cuyes, que está justo en su mínimo de 50 kg.

**Consulta 7. Trazabilidad y costo de insumos por parcela y ciclo**

![Resultado de la consulta 7](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta7.png)

El ciclo de maíz chala de Hectárea 1 acumula S/ 2295 en insumos: S/ 1740 de urea y S/ 555 de semilla. El costo por hectárea es igual al costo total porque se sembró 1 hectárea.

**Consulta 8. Productividad laboral y cumplimiento de la planificación**

![Resultado de la consulta 8](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta8.png)

Luis Ramos registra más horas (15.50) y tiene una de sus dos tareas completada y la otra vencida. Rosa Paucar tiene dos tareas programadas, todavía sin vencer. El administrador y la veterinaria no tienen labores ni tareas asignadas.

**Consulta 9. Pérdidas por siniestro por cultivo y temporada**

![Resultado de la consulta 9](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta9.png)

En 2026, la plaga de insectos en el maíz chala causó una pérdida de S/ 1500, por encima del promedio por afectación de la empresa 1. Los demás siniestros no superan ese promedio, por lo que el `HAVING` los excluye.

**Consulta 10. Costo por hectárea recorriendo parcelas**

![Resultado de la consulta 10](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta10.png)

Hectárea 1 cuesta S/ 2295 por hectárea, por debajo del umbral de S/ 2500, y se clasifica como costo normal. Hectárea 2 y Hectárea 3 no tienen insumos aplicados.

#### C. Renzo – Sanidad, alimentación e incidencias

- **Archivo:** [`renzo.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/renzo.sql)

| N.º | Consulta | Requisitos | Tablas involucradas | Técnica T-SQL y lógica desarrollada |
| :---: | :--- | :--- | :--- | :--- |
| **11** | **Historial Clínico y Tratamientos Sanitarios** | RF-06 | `Diagnostico`, `Animal`, `Lote_Animal`, `Enfermedad`, `Especie_Animal`, `Tratamiento_Sanitario`, `Aplicacion_Insumo`, `Kardex_Inventario`, `Insumo`, `Trabajador` | Diagnósticos individuales y brotes en lote; el medicamento y la dosis se obtienen del inventario (`Aplicacion_Insumo` → `Kardex_Inventario` → `Insumo`). |
| **12** | **Desviación del Consumo frente a la Ración Recomendada** | RF-07 | `Consumo_Alimentacion`, `Racion_Dieta`, `Animal`, `Lote_Animal`, `Corral`, `Movimiento_Lote` | CTE que convierte gramos a kilogramos y multiplica la ración por animal por los animales que tenía el lote ese día (cantidad actual más salidas posteriores) para medir la variación. |
| **13** | **Brotes por Poza o Lote** | RF-06 | `Diagnostico`, `Lote_Animal`, `Corral`, `Enfermedad` | Procedimiento `sp_Reporte_Brotes` con validación de fechas/empresa (`TRY…CATCH` y `THROW` 53000–53002), `GROUP BY` por poza/lote/enfermedad y `HAVING` con subconsulta para filtrar los lotes cuyo total de afectados supera o iguala el promedio de la empresa. |
| **14** | **Costo Sanitario por Especie** | RF-06 | `Especie_Animal`, `Raza`, `Animal`, `Lote_Animal`, `Tratamiento_Sanitario`, `Aplicacion_Insumo`, `Kardex_Inventario` | Procedimiento `sp_Costo_Sanitario_Especie` con `CURSOR` sobre especies activas, `TRY…CATCH` (error 53003) e `IF-ELSE` para clasificar el gasto sanitario (`Sin tratamientos`, `Costo sanitario normal`, `Costo sanitario alto`). |
| **15** | **Incidencias Abiertas por Responsable** | RF-10 | `Incidencia`, `Tipo_Incidencia`, `Trabajador` | Agrupación de incidencias no cerradas (`estado <> 'Cerrada'`) por trabajador responsable, tipo y prioridad, diferenciando `Abierta` y `En atención` con la fecha del reporte más antiguo. |

##### Evidencia de ejecución

**Consulta 11. Historial clínico y tratamientos sanitarios**

![Resultado de la consulta 11](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta11.png)

Muestra los tres diagnósticos de la empresa 1: dos positivos con tratamiento e insumo asociado (`LOTE-CUY-2026-01` por salmonelosis con 30 ml de enrofloxacina y `VAC-003` por mastitis con 6 jeringas de cefalexina) y uno negativo en `VAC-005` sin tratamiento.

**Consulta 12. Desviación del consumo frente a la ración recomendada**

![Resultado de la consulta 12](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta12.png)

Convierte las raciones y los consumos a kilogramos: en diciembre `VAC-003` recibe 1 kg por encima de los 35 kg recomendados, `VAC-005` recibe 1 kg menos y `LOTE-CUY-2026-03` (31 animales) presenta una variación de +0.080 kg frente a los 3.720 kg recomendados.

**Consulta 13. Brotes por poza o lote**

![Resultado de la consulta 13](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta13.png)

Devuelve el único brote positivo en lote de la empresa 1: `LOTE-CUY-2026-01` (ubicado en `Galpón Cuyes B`), con 6 cuyes afectados por salmonelosis grave el 05/11/2026.

**Consulta 14. Costo sanitario por especie**

![Resultado de la consulta 14](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta14.png)

En la empresa 1, `Vacuno` registra 2 tratamientos con 6 dosis y S/ 132.00, y `Cuy` registra 2 tratamientos con 120 dosis y S/ 42.00 (ambos en costo sanitario normal, menor a S/ 500), mientras `Ovino` figura sin tratamientos.

**Consulta 15. Incidencias abiertas por responsable**

![Resultado de la consulta 15](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta15.png)

La empresa 1 tiene una sola incidencia pendiente: `Daño de infraestructura` de prioridad `Media` asignada a Carlos Mendoza Quispe, en estado `En atención` desde el 09/12/2026.

#### D. José – Ventas y gerencial

- **Archivo:** [`jose.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/jose.sql)

| N.º | Consulta | Requisitos | Tablas involucradas | Técnica T-SQL y lógica desarrollada |
| :---: | :--- | :--- | :--- | :--- |
| **16** | **Ingresos Comerciales por Línea de Producto** | RF-08, RF-09 | `Venta`, `Detalle_Venta` | Clasificación con `CASE` sobre las columnas exclusivas (`id_animal`, `id_lote_animal`, `id_cosecha`) para totalizar comprobantes, volúmenes e ingresos de ventas pagadas. |
| **17** | **Resumen Ejecutivo Multiempresa** | RF-08, RF-11 | `Empresa`, `Parcela`, `Animal`, `Lote_Animal`, `Venta`, `Alerta` | Subconsultas correlacionadas por empresa: parcelas, animales vivos, lotes activos, animales en lotes, ventas acumuladas y alertas pendientes. |
| **18** | **Clientes Más Rentables** | RF-08, RF-09 | `Cliente`, `Venta`, `Detalle_Venta` | Procedimiento `dbo.sp_Reporte_Clientes_Rentables`: agrupa ventas pagadas por cliente en un rango de fechas (`cantidad_comprobantes`, `unidades_vendidas`, `monto_total_gastado`, `ticket_promedio`); `HAVING` con subconsulta para filtrar quienes igualan o superan el promedio de la empresa; `TRY…CATCH` y `THROW 54000–54002`. |
| **19** | **Reporte Mensual por Empresa** | RF-08, RF-11, RF-14 | `Empresa`, `Venta`, `Reporte_Diario`, `Alerta` | Procedimiento `dbo.sp_Reporte_Mensual_Empresa`: `CURSOR` sobre empresas activas (`estado = 1`) para consolidar ventas pagadas, comprobantes, alertas pendientes/críticas del mes y días con `nivel_riesgo = 'Alto'`; `IF-ELSE` clasifica la situación (`Crítica`, `En observación`, `Estable`); `TRY…CATCH` y `THROW 54010–54011`. |
| **20** | **Participación y Rendimiento Comercial por Línea de Producto** | RF-08, RF-09 | `Venta`, `Detalle_Venta` | Clasificación con `CASE` (`Animal`, `Lote`, `Cosecha`) sobre ventas pagadas para calcular líneas vendidas, cantidad, ingreso total, precio unitario promedio y % de participación con `SUM(...) OVER ()` (aclarando ausencia de costo directo). |

##### Evidencia de ejecución

**Consulta 16. Ingresos comerciales por línea de producto**

![Resultado de la consulta 16](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta16.png)

En la empresa 1 (`Fundo AgroProyectados S.A.C.`), la línea `Animal individual` aporta S/ 3 800.00 (1 comprobante por la venta del toro `VAC-007`), `Lote de animales` suma S/ 1 850.00 (2 comprobantes y 45 cuyes del lote `LOTE-CUY-2026-01`) y `Cosecha agrícola` registra S/ 1 200.00 (1 comprobante por 3 000 kg de alfalfa). La factura pendiente `F001-000121` (S/ 3 000.00) queda excluida por el filtro `estado = 'Pagado'`.

**Consulta 17. Resumen ejecutivo multiempresa**

![Resultado de la consulta 17](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta17.png)

Consolida el estado operativo y comercial de las tres empresas activas ordenadas por ingresos pagados: `Fundo AgroProyectados S.A.C.` encabeza con S/ 6 850.00 (3 parcelas, 6 animales vivos, 3 lotes activos y 80 animales en lotes), seguida de `Asociación Agropecuaria Valle del Mantaro` con S/ 4 000.00 (2 parcelas, 2 animales vivos, 1 lote activo y 18 animales en lotes) y `Granja San Isidro E.I.R.L.` con S/ 1 540.00 (1 parcela, 4 animales vivos, 2 lotes activos y 44 animales en lotes).

**Consulta 18. Clientes más rentables**

![Compilación exitosa de la consulta 18](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta18.png)

Al ejecutar el procedimiento para la empresa 1 entre `'2026-06-01'` y `'2026-12-31'`, el promedio de compra pagada por cliente en el periodo es S/ 3 425.00 (entre `Distribuidora Carnes del Sur S.A.C.` con S/ 5 650.00 y `María Elena Quispe Vargas` con S/ 1 200.00). La cláusula `HAVING` filtra únicamente a `Distribuidora Carnes del Sur S.A.C.` (2 comprobantes, 46 unidades y ticket promedio de S/ 2 825.00).

**Consulta 19. Reporte mensual por empresa**

![Compilación exitosa de la consulta 19](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta19.png)

Recorre con un `CURSOR` las tres empresas activas para noviembre de 2026 (`@anio = 2026, @mes = 11`), obteniendo las ventas pagadas del mes en cada fundo (S/ 4 850.00 en la empresa 1, S/ 4 000.00 en la empresa 3 y S/ 1 140.00 en la empresa 2, con 1 comprobante cada una) junto con sus indicadores de alertas y días de riesgo alto, y asignando la clasificación mensual mediante `IF-ELSE`.

**Consulta 20. Participación y rendimiento comercial por línea de producto**

![Resultado de la consulta 20](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta20.png)

Dado que `dbo.Detalle_Venta` no almacena costo directo unitario, la consulta evalúa el rendimiento comercial y el peso porcentual de cada línea sobre el total de ventas pagadas de la plataforma (S/ 12 390.00): `Lote` concentra el 42.70 % (S/ 5 290.00 en 5 líneas y 90 unidades), `Animal` el 30.67 % (S/ 3 800.00 en 1 línea) y `Cosecha` el 26.63 % (S/ 3 300.00 en 2 líneas y 9 000 kg).

#### E. Medición y optimización del rendimiento

Esta sección es la evidencia del análisis de los planes de ejecución y de la optimización de consultas. Se realiza en la base `AgriTechDB_Masiva`, que no altera los datos de prueba.

Cada integrante mide al menos una de sus consultas con el volumen de datos de `05_carga_masiva.sql`:

1. Activar el plan de ejecución real en SSMS (Ctrl + M) y ejecutar `SET STATISTICS IO, TIME ON`.
2. Ejecutar la consulta y anotar las lecturas lógicas, el tiempo de CPU y el tiempo transcurrido, y si el plan usa *Index Scan* o *Index Seek*.
3. Proponer un índice no agrupado según el plan (columnas del `WHERE` y del `JOIN` como clave, y columnas del `SELECT` en `INCLUDE`).
4. Volver a ejecutar y comparar el antes y el después.

Anotar siempre lo que realmente muestre el plan: si después de crear el índice el optimizador sigue eligiendo un *Index Scan* (por el volumen real de la tabla, la selectividad o porque el índice no cubre la consulta), se registra tal cual y se explica el motivo.

| Integrante | Consulta medida | Índice propuesto | Lecturas lógicas (antes → después) | Tiempo de CPU (antes → después) | Operador del plan (antes → después) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Alvaro | Consulta 2 – Evolución de ganancia de peso | Índice no agrupado `IX_ControlPeso_Animal_Fecha` sobre `dbo.Control_Peso (id_animal, fecha_pesaje) INCLUDE (peso_registrado)` | 36 → 14 (en `Control_Peso`) | 0 ms → 16 ms | Index Seek + Key Lookup → Index Seek |
| Mauricio | Consulta 6 – Control de stock actual y alertas de reposición | Índice no agrupado `IX_Kardex_Insumo_Tipo` sobre `dbo.Kardex_Inventario (id_insumo, tipo_movimiento) INCLUDE (cantidad)` | 227 → 12 (en `Kardex_Inventario`) | 15 ms → 0 ms | Clustered Index Scan → Index Seek |
| Renzo | Consulta 15 – Incidencias abiertas por responsable | Índice no agrupado `IX_Incidencia_Empresa_Estado` sobre `dbo.Incidencia (id_empresa, estado) INCLUDE (id_tipo_incidencia, id_trabajador_responsable, prioridad, fecha_reporte)` | 78 → 4 (en `Incidencia`) | 16 ms → 0 ms | Clustered Index Scan → Index Seek |
| José | Consulta 16 (variante filtrada por periodo) – Ingresos comerciales por línea de producto | Índices no agrupados cobertores `IX_Venta_Empresa_Estado_Fecha` sobre `dbo.Venta (id_empresa, estado, fecha_venta) INCLUDE (id_cliente, monto_total)` e `IX_DetalleVenta_IdVenta_Linea` sobre `dbo.Detalle_Venta (id_venta) INCLUDE (id_animal, id_lote_animal, id_cosecha, cantidad, precio_unitario)` | 72 → 14 (en `Detalle_Venta`) y 10 → 2 (en `Venta`) | 0 ms → 0 ms (transcurrido: 51 ms → 42 ms) | Clustered Index Scan (en `Detalle_Venta`) + Key Lookup (en `Venta`) → Index Seek en ambos índices |

##### Evidencia de la medición

Cada integrante adjunta cuatro capturas de SSMS, dos antes y dos después de crear el índice: el plan de ejecución real y la pestaña **Mensajes**, con las lecturas lógicas y los tiempos de `SET STATISTICS IO, TIME`.

**Alvaro – Consulta 2. Evolución de ganancia de peso** (20 000 pesajes en `Control_Peso`)

Plan de ejecución antes del índice:

![Plan de ejecución de la consulta 2 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion2_plan_antes.png)

Lecturas y tiempos antes del índice:

![Estadísticas de la consulta 2 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion2_mensajes_antes.png)

Creación de los índices `IX_Venta_Empresa_Estado_Fecha` e `IX_DetalleVenta_IdVenta_Linea`:

![Creación exitosa de los índices de la consulta 16](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_indices_creacion.png)

Plan de ejecución después del índice:

![Plan de ejecución de la consulta 2 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion2_plan_despues.png)

Lecturas y tiempos después del índice:

![Estadísticas de la consulta 2 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion2_mensajes_despues.png)

Antes, el índice `UX_ControlPeso_Animal_Fecha` encontraba los 11 pesajes, pero no contenía el peso. SQL Server tenía que ir a la tabla una vez por cada pesaje (*Key Lookup*, "Búsqueda de claves"), que representaba el 54 % del costo del plan. El nuevo índice incluye `peso_registrado`, por lo que ese paso desaparece y las lecturas lógicas en `Control_Peso` bajan de 36 a 14 (61 % menos).

El tiempo transcurrido pasa de 119 ms a 92 ms y el de CPU, de 0 ms a 16 ms. Son valores muy pequeños, que cambian de una ejecución a otra, por lo que la mejora se evalúa con las lecturas lógicas.

**Mauricio – Consulta 6. Control de stock actual y alertas de reposición** (22 000 movimientos en `Kardex_Inventario`)

Plan de ejecución antes del índice:

![Plan de ejecución de la consulta 6 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion6_plan_antes.png)

Lecturas y tiempos antes del índice:

![Estadísticas de la consulta 6 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion6_mensajes_antes.png)

Creación de los índices `IX_Venta_Empresa_Estado_Fecha` e `IX_DetalleVenta_IdVenta_Linea`:

![Creación exitosa de los índices de la consulta 16](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_indices_creacion.png)

Plan de ejecución después del índice:

![Plan de ejecución de la consulta 6 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion6_plan_despues.png)

Lecturas y tiempos después del índice:

![Estadísticas de la consulta 6 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion6_mensajes_despues.png)

Antes del índice, SQL Server leía los 22 000 movimientos del Kardex (*Clustered Index Scan*, 55 % del costo del plan) para calcular el stock de 6 insumos. Con el índice va directo a los 14 movimientos de esos insumos (*Index Seek*). Las lecturas lógicas en `Kardex_Inventario` bajan de 227 a 12 (95 % menos), el tiempo de CPU, de 15 ms a 0 ms, y el tiempo transcurrido, de 147 ms a 72 ms.

**Renzo – Consulta 15. Incidencias abiertas por responsable** (5 000 incidencias en `Incidencia`)

Plan de ejecución antes del índice:

![Plan de ejecución de la consulta 15 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion15_plan_antes.jpg)

Lecturas y tiempos antes del índice:

![Estadísticas de la consulta 15 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion15_mensajes_antes.jpg)

Creación de los índices `IX_Venta_Empresa_Estado_Fecha` e `IX_DetalleVenta_IdVenta_Linea`:

![Creación exitosa de los índices de la consulta 16](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_indices_creacion.png)

Plan de ejecución después del índice:

![Plan de ejecución de la consulta 15 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion15_plan_despues.jpg)

Lecturas y tiempos después del índice:

![Estadísticas de la consulta 15 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion15_mensajes_despues.jpg)

Antes del índice, SQL Server recorría toda la tabla `Incidencia` (*Clustered Index Scan*, 78 lecturas lógicas y 16 ms de CPU) para filtrar las incidencias no cerradas de la empresa 1. Al crear el índice cubriente `IX_Incidencia_Empresa_Estado` (que incluye `id_tipo_incidencia`, `id_trabajador_responsable`, `prioridad` y `fecha_reporte`), pasa a usar *Index Seek* sin necesidad de *Key Lookup*: las lecturas lógicas en `Incidencia` bajan de 78 a 4 (95 % menos) y el tiempo de CPU baja de 16 ms a 0 ms.

**José – Consulta 16 (variante filtrada por periodo). Ingresos comerciales por línea de producto** (en `AgriTechDB_Masiva`, con 10 000 líneas en `Detalle_Venta`)

Plan de ejecución antes del índice:

![Plan de ejecución de la consulta 16 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_plan_antes.png)

Lecturas y tiempos antes del índice:

![Estadísticas de la consulta 16 antes del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_mensajes_antes.png)

Creación de los índices `IX_Venta_Empresa_Estado_Fecha` e `IX_DetalleVenta_IdVenta_Linea`:

![Creación exitosa de los índices de la consulta 16](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_indices_creacion.png)

Plan de ejecución después del índice:

![Plan de ejecución de la consulta 16 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_plan_despues.png)

Lecturas y tiempos después del índice:

![Estadísticas de la consulta 16 después del índice](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_medicion16_mensajes_despues.png)

Antes de crear los índices, SQL Server recorría las 10 000 filas completas de `Detalle_Venta` mediante un *Clustered Index Scan* (39 % del costo del plan, 72 lecturas lógicas), además de efectuar un *Key Lookup* sobre `Venta` (10 lecturas lógicas) y sugerir explícitamente un índice faltante sobre `Detalle_Venta (id_venta)` con un impacto estimado de 76,01 %. Al crear `IX_Venta_Empresa_Estado_Fecha` e `IX_DetalleVenta_IdVenta_Linea`, ambas tablas pasan a usar *Index Seek*: las lecturas lógicas en `Detalle_Venta` bajan de **72 a 14** (80,6 % menos) y en `Venta` bajan de **10 a 2** (80,0 % menos), reduciendo el total de **82 a 16 lecturas lógicas** y el tiempo transcurrido de **51 ms a 42 ms**. Como detalle del plan posterior, al ser `subtotal` una columna calculada `PERSISTED`, SQL Server realiza un *Key Lookup* puntual sobre las 4 filas filtradas para leer el valor persistido en `Detalle_Venta` en lugar de leer todo el clúster.

---

### 4.4.2. Consultas para la base de datos no relacional

- **Base de datos:** `AgriTechNoSQL`, con las colecciones descritas en la sección 3.4.
- **Carpeta fuente:** [`scripts/04_consultas/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/), con un archivo `.js` por integrante (`alvaro.js`, `mauricio.js`, `renzo.js` y `jose.js`).
- **Prerrequisito:** haber ejecutado `01_creacion_colecciones.js` y `02_carga_datos.js` descritos en la sección 4.3.2.
- **Ejecución:** las consultas usan la sintaxis de **mongosh** y se ejecutan en la pestaña MONGOSH de MongoDB Compass.

Cada integrante implementa tres consultas sobre la colección de su área.

#### A. Alvaro – `historial_animal`

- **Archivo:** [`alvaro.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/alvaro.js)

| N.º | Consulta | Técnica y lógica desarrollada |
| :---: | :--- | :--- |
| **1** | **Animales tratados por una enfermedad en los últimos meses** | `$match` con `$elemMatch` (tratamientos con enfermedad entre el 14/09/2026 y el 14/12/2026) → `$unwind` de `eventos_sanitarios` → segundo `$match` para dejar solo esos eventos → `$project` con la fecha en hora de Lima, los animales tratados y los medicamentos. Excluye desparasitaciones y vitaminas sin enfermedad asociada. |
| **2** | **Ganancia de peso promedio por raza** | `$match` de los documentos con `resumen_peso` → `$group` por especie y raza con `$avg` y `$max` de la ganancia diaria ya calculada (patrón de campos calculados) → `$sort` descendente → conversión a gramos por día. |
| **3** | **Ancestros de un animal hasta varias generaciones** | `$match` del animal → `$unwind` de `genealogia.ancestros` (patrón de árbol con ancestros) hasta la generación 3 → `$lookup` sobre la misma colección, por empresa y código, para traer el estado actual de cada ancestro → `$sort` por generación. |

##### Evidencia de ejecución

**Consulta 1. Animales y lotes tratados por una enfermedad**

![Resultado de la consulta NoSQL 1](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql1.png)

Entre el 14/09/2026 y el 14/12/2026 hubo cuatro tratamientos por tres enfermedades. La Salmonelosis del lote `LOTE-CUY-2026-01` requirió dos: uno curativo a los 6 cuyes afectados y, al día siguiente, uno preventivo a 32.

**Consulta 2. Ganancia de peso promedio por raza**

![Resultado de la consulta NoSQL 2](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql2.png)

Holstein promedia 596.7 g/día en tres registros; Corriedale, 87.1 g/día en uno; y Perú, 7.2 g/día en dos. Como cada raza es de una especie distinta, los valores sirven para seguir a cada una y no para compararlas entre sí.

**Consulta 3. Ancestros de un animal**

![Resultado de la consulta NoSQL 3](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql3.png)

`VAC-005` tiene cuatro ancestros registrados en dos generaciones, todos vivos. `VAC-001` es su abuelo materno, lo que coincide con el riesgo de consanguinidad detectado en la consulta 1 de SQL Server.

#### B. Mauricio – `bitacora_campo`

- **Archivo:** [`mauricio.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/mauricio.js)

| N.º | Consulta | Técnica y lógica desarrollada |
| :---: | :--- | :--- |
| **4** | **Siniestros por tipo y mes con la pérdida total** | `$match` de los documentos con `siniestro` → `$group` por `siniestro.tipo` y mes (`$dateToString` con zona horaria `America/Lima`) → `$sum` de `siniestro.perdida_estimada` → `$sort` por mes y pérdida. |
| **5** | **Registros de bitácora con helada (temperatura bajo 0 °C) y fotos adjuntas** | `find` con `clima.temp_min_c < 0` y `fotos.0` existente; proyecta parcela, tipo de registro, temperatura mínima, fotos y observaciones, ordenado por fecha. |
| **6** | **Las 5 parcelas más afectadas por siniestros** | `$match` de los documentos con `siniestro` → `$group` por `{id_empresa, parcela.nombre}` (el nombre de parcela se repite entre empresas) → conteo, `$sum` de la pérdida, `$avg` del daño y hectáreas → `$addFields` de la pérdida por hectárea → `$sort` descendente → `$limit 5`. |

##### Evidencia de ejecución

**Consulta 4. Siniestros por tipo y mes con la pérdida total**

![Resultado de la consulta NoSQL 4](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql4.png)

Los cinco grupos muestran que la mayor pérdida corresponde a la helada de diciembre de 2026 (18450 soles en dos afectaciones), seguida por la plaga de insectos de noviembre (1500), la helada de noviembre (800), la sequía de octubre (300) y la granizada de diciembre (150).

**Consulta 5. Registros de bitácora con helada (temperatura bajo 0 °C) y fotos adjuntas**

![Resultado de la consulta NoSQL 5](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql5.png)

Siete registros cumplen la condición: van del 01/08/2026 al 09/12/2026, todos con fotografías adjuntas (de 1 a 4) y temperaturas mínimas entre -1.5 °C y -5 °C; la helada de mayor impacto (Parcela Mantaro A, -5 °C) tiene 4 fotos.

**Consulta 6. Las 5 parcelas más afectadas por siniestros**

![Resultado de la consulta NoSQL 6](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql6.png)

La Parcela Mantaro A (empresa 3) encabeza la lista con 18000 soles de pérdida (9000 por hectárea) y un daño promedio del 100 %; luego aparecen la Hectárea 1 y la Hectárea 2 de la empresa 1, y dos parcelas con 450 soles: Parcela Mantaro B (375 por hectárea) y Hectárea 1 de la empresa 2 (300 por hectárea).

#### C. Renzo – `incidencias`

- **Archivo:** [`renzo.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/renzo.js)

| N.º | Consulta | Técnica y lógica desarrollada |
| :---: | :--- | :--- |
| **7** | **Incidencias abiertas agrupadas por prioridad** | Pipeline `$match` (`estado != "Cerrada"`), `$group` por `prioridad` con conteo condicional (`$cond`) de `Abierta` y `En atención`, `$push` de códigos y `$sort` descendente. |
| **8** | **Tiempo promedio de resolución por tipo de incidencia** | Pipeline `$match` (`estado == "Cerrada"`), `$group` por `tipo.nombre` calculando promedio, mínimo y máximo de `horas_resolucion`, y `$project` con `$round`. |
| **9** | **Incidencias con más comentarios o que contienen una palabra clave** | `$addFields` con `$size` sobre `comentarios`, `$match` con `$or` (4 o más comentarios o coincidencia por `$regex` de `"malla"`/`"agua"` en descripción o comentarios) y `$sort`. |

##### Evidencia de ejecución

**Consulta 7. Incidencias abiertas agrupadas por prioridad**

![Resultado de la consulta NoSQL 7](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql7.png)

Hay tres incidencias sin cerrar, una por cada prioridad: dos en estado `Abierta` (`INC-E3-0002` de prioridad `Alta` e `INC-E2-0004` de prioridad `Crítica`) y una `En atención` (`INC-E1-0005` de prioridad `Media`).

**Consulta 8. Tiempo promedio de resolución por tipo de incidencia**

![Resultado de la consulta NoSQL 8](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql8.png)

Los tiempos promedio de resolución de las 8 incidencias cerradas van desde 72 h en `Daño de infraestructura` hasta 5.25 h en `Falla de bebederos`. Solo `Falla del sistema de riego` (30 a 33 h) y `Falla de bebederos` (4.5 a 6 h) agrupan más de un caso.

**Consulta 9. Incidencias con más comentarios o que contienen una palabra clave**

![Resultado de la consulta NoSQL 9](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql9.jpg)

Siete incidencias cumplen al menos una condición: dos tienen 4 o más comentarios (`INC-E1-0002` con 5 e `INC-E2-0004` con 4) y las cinco restantes aparecen por mencionar "malla" o "agua" en su descripción o comentarios.

#### D. José – `reportes_diarios`

- **Archivo:** [`jose.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/jose.js)

| N.º | Consulta | Técnica y lógica desarrollada |
| :---: | :--- | :--- |
| **10** | **Evolución diaria de ventas por empresa en un rango de fechas** | Pipeline `$match` por `id_empresa` y rango UTC (`2026-10-01` a `2026-12-14` en hora de Lima) → `$project` formateando `fecha` con `$dateToString` (`timezone: "America/Lima"`) y exponiendo `ventas.total_dia`, `ventas.cantidad_comprobantes` y `nivel_riesgo` → `$sort` cronológico ascendente. |
| **11** | **Productos más vendidos en los reportes** | Doble `$match` + `$unwind` sobre `ventas.comprobantes` (filtrando `estado: "Pagado"`) → `$unwind` de `ventas.comprobantes.productos` → `$group` por `{producto, tipo}` sumando `cantidad`, `subtotal` y apariciones → `$project` con `$round` → `$sort` descendente por subtotal. |
| **12** | **Días con alertas críticas por encima de un umbral** | `$match` sobre `indicadores.alertas_criticas >= 1` (aprovechando `IX_reportes_alertas_criticas`) → `$project` con empresa, fecha en Lima, `nivel_riesgo`, `alertas_criticas` y `alertas_pendientes` → `$sort` descendente por alertas críticas y fecha. |

##### Evidencia de ejecución

**Consulta 10. Evolución diaria de ventas por empresa en un rango de fechas**

![Resultado de la consulta NoSQL 10](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql10.png)

Devuelve los 75 snapshots diarios de la empresa 1 del 01/10/2026 al 14/12/2026 con fecha convertida a `America/Lima`, mostrando la evolución diaria junto con el nivel de riesgo y resaltando los días con facturación registrada: 16/10/2026 (S/ 800), 17/10/2026 (S/ 1 200), 28/11/2026 (S/ 4 850) y 06/12/2026 (S/ 3 000 pendiente).

**Consulta 11. Productos más vendidos en los reportes**

![Resultado de la consulta NoSQL 11](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql11.png)

Agrupa únicamente los comprobantes con estado `"Pagado"` (excluyendo la factura pendiente `F001-000121`) y ordena los cinco productos comercializados por ingreso: `Vacuno Holstein` (`Animal`, S/ 3 800, 1 unidad), `Cuy de engorde` (`Lote`, S/ 3 390, 85 unidades en 4 apariciones), `Avena Forrajera` (`Cosecha`, S/ 2 100, 6 000 kg), `Ovino Corriedale` (`Lote`, S/ 1 900, 5 unidades) y `Alfalfa` (`Cosecha`, S/ 1 200, 3 000 kg), totalizando S/ 12 390 al igual que SQL Server.

**Consulta 12. Días con alertas críticas por encima de un umbral**

![Resultado de la consulta NoSQL 12 (inicio)](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql12.png)

![Resultado de la consulta NoSQL 12 (cierre)](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_consulta_nosql12_cierre.png)

Lista todos los reportes diarios con al menos una alerta crítica (`indicadores.alertas_criticas >= 1`), encabezados por la empresa 1 entre el 01/12/2026 y el 14/12/2026 con 2 alertas críticas simultáneas (brote sanitario y consanguinidad) y `nivel_riesgo: "Alto"`, además de los días con 1 alerta crítica en las tres empresas.

---

### 4.4.3. Comparativa entre SQL Server y MongoDB

Cada integrante ejecuta una misma consulta en ambos motores, sobre los mismos datos, y compara el resultado y el tiempo de respuesta.

- **Datos:** los datos de prueba multiplicados por 1000, en bases separadas que no modifican las originales.
- **SQL Server:** base `AgriTechDB_Masiva`, creada con [`sqlserver/05_carga_masiva.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/sqlserver/05_carga_masiva.sql).
- **MongoDB:** base `AgriTechNoSQL_Masiva`, creada con [`mongodb/04_carga_masiva.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/mongodb/04_carga_masiva.js). Se excluyen las incidencias y los siniestros que solo existen en MongoDB, para que ambos motores partan de los mismos datos.
- **Archivos:** la comparativa está al final del `.sql` y del `.js` de cada integrante, en [`scripts/04_consultas/`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/).
- **Medición:** cada consulta se ejecuta 6 veces, se descarta la primera y se anota la mediana del tiempo transcurrido. En SQL Server lo mide el propio servidor (`SET STATISTICS TIME`); en MongoDB se mide desde mongosh e incluye la entrega del resultado. Ambos motores se midieron en la misma computadora, con poca memoria libre, por lo que los tiempos son referenciales.

#### Consulta que compara cada integrante

| Integrante | Consulta | Tablas en SQL Server | Colección en MongoDB | Operación en SQL Server | Operación en MongoDB |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Alvaro | **Ganancia de peso promedio por raza** | `Control_Peso`, `Animal`, `Lote_Animal`, `Raza`, `Especie_Animal` | `historial_animal` | Funciones de ventana para hallar el primer y el último pesaje, y `GROUP BY` por raza | `$first` y `$last` del arreglo `pesajes`, y `$group` por raza |
| Mauricio | **Pérdida total por tipo de siniestro en parcelas** | `Afectacion_Siniestro`, `Evento_Siniestro`, `Tipo_Siniestro` | `bitacora_campo` | `SUM(perdida_estimada)` por tipo, solo con afectaciones que tienen `id_parcela` o `id_ciclo_siembra` | `$match` de los documentos con `siniestro` y `$group` por `siniestro.tipo` |
| Renzo | **Incidencias no cerradas por prioridad** | `Incidencia` | `incidencias` | `COUNT(*)` por prioridad con `estado <> 'Cerrada'` | `$match` con `estado` distinto de `Cerrada` y `$group` por `prioridad` |
| José | **Ventas pagadas por tipo de producto** | `Venta`, `Detalle_Venta` | `reportes_diarios` | `SUM(subtotal)` por tipo (`CASE` según animal, lote o cosecha) de las ventas pagadas | `$unwind` de `ventas.comprobantes` y de sus `productos`, y `$group` por `tipo` |

#### Resultados

| Integrante | ¿Mismo resultado? | Tiempo en SQL Server | Tiempo en MongoDB | Motor más rápido |
| :--- | :---: | :---: | :---: | :--- |
| Alvaro | Sí | 320 ms | 81 ms | MongoDB (unas 4 veces) |
| Mauricio | Sí | 28 ms | 45 ms | SQL Server (unas 1.6 veces) |
| Renzo | Sí | 3 ms | 2 ms | MongoDB (1 ms de diferencia; empate técnico) |
| José | Sí | 73 ms | 296 ms | SQL Server (unas 4 veces) |

#### A. Alvaro – Ganancia de peso promedio por raza

- **Archivos:** [`alvaro.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/alvaro.sql) y [`alvaro.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/alvaro.js)

La consulta calcula cuántos gramos gana por día cada animal o lote entre su primer y su último pesaje, y obtiene el promedio por raza.

En MongoDB se mide además una segunda versión que usa `resumen_peso`, el campo con la ganancia ya calculada en cada documento. Sirve de referencia para mostrar la ventaja de ese diseño.

##### Evidencia de ejecución

Resultado y tiempo en SQL Server:

![Resultado de la ganancia de peso por raza en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ganancia_sql_resultado.png)

![Tiempo de la ganancia de peso por raza en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ganancia_sql_tiempo.png)

Resultado y tiempos en MongoDB:

![Ganancia de peso por raza en MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ganancia_mongodb.png)

| Motor | Tiempos de las 6 ejecuciones (ms) | Mediana sin la primera |
| :--- | :--- | :---: |
| SQL Server | 37 578, 578, 340, 269, 320, 232 | **320 ms** |
| MongoDB, desde los pesajes | 247, 101, 121, 79, 81, 77 | **81 ms** |
| MongoDB, con `resumen_peso` | 38, 28, 37, 41, 28, 28 | **28 ms** |

**Conclusión.** Ambos motores dan el mismo resultado, y MongoDB es unas 4 veces más rápido. Cada documento ya contiene los pesajes ordenados de su animal o lote, por lo que basta leer el primero y el último. SQL Server ordena los 20 000 pesajes de la tabla, los agrupa por animal o lote y une cuatro tablas más. Con `resumen_peso`, la respuesta de MongoDB baja a 28 ms, a cambio de mantener actualizado ese campo con cada pesaje nuevo. Para consultar el historial de un animal conviene MongoDB. La primera ejecución en SQL Server tardó 37 segundos; se descarta, como la primera de todas las series.

#### B. Mauricio – Pérdida total por tipo de siniestro en parcelas

- **Archivos:** [`mauricio.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/mauricio.sql) y [`mauricio.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/mauricio.js)

La consulta suma la pérdida estimada y promedia el daño por tipo de siniestro. Solo considera las afectaciones de parcelas o ciclos de siembra, porque la bitácora de campo no registra las de lotes de animales.

##### Evidencia de ejecución

Resultado y tiempo en SQL Server:

![Pérdida por tipo de siniestro en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_siniestros_sql_resultado.png)

![Tiempo de la pérdida por tipo de siniestro en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_siniestros_sql_tiempo.png)

Resultado y tiempos en MongoDB:

![Pérdida por tipo de siniestro en MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_siniestros_mongodb.png)

| Motor | Tiempos de las 6 ejecuciones (ms) | Mediana sin la primera |
| :--- | :--- | :---: |
| SQL Server | 35, 27, 34, 28, 22, 28 | **28 ms** |
| MongoDB | 372, 45, 48, 41, 45, 55 | **45 ms** |

**Conclusión.** Ambos motores dan el mismo resultado, y SQL Server es unas 1.6 veces más rápido. Los siniestros están en tablas propias y pequeñas: SQL Server lee 6 000 afectaciones y 4 000 eventos, con filas cortas. MongoDB recorre los 22 000 documentos completos de la bitácora (clima, labores, fotos) para usar los 4 000 que tienen un siniestro. Para sumar valores numéricos de datos ya estructurados conviene SQL Server.

#### C. Renzo – Incidencias no cerradas por prioridad

- **Archivos:** [`renzo.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/renzo.sql) y [`renzo.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/renzo.js)

##### Evidencia de ejecución

Resultado y tiempo en SQL Server:

![Incidencias no cerradas por prioridad en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_incidencias_sql_resultado.jpg)

![Tiempos de incidencias no cerradas por prioridad en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_incidencias_sql_mensajes.jpg)

| Motor | Tiempos de las 6 ejecuciones (ms) | Mediana sin la primera |
| :--- | :--- | :---: |
| SQL Server | 1, 0, 3, 3, 5, 1 | **3 ms** |
| MongoDB | 7, 2, 2, 3, 4, 2 | **2 ms** |

Resultado y tiempos en MongoDB:

![Incidencias no cerradas por prioridad en MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_incidencias_mongodb.jpg)

**Conclusión.** Ambos motores devuelven exactamente el mismo resultado (1 000 incidencias abiertas o en atención para cada prioridad: `Alta`, `Crítica` y `Media`). En rendimiento hay prácticamente un empate técnico (**2 ms** en MongoDB frente a **3 ms** en SQL Server) sobre los 5 000 registros/documentos: MongoDB cuenta con el índice `IX_incidencias_estado_prioridad` sobre `(estado, prioridad)`, mientras que en SQL Server el índice creado es `IX_Incidencia_Empresa_Estado` sobre `(id_empresa, estado)` (con `prioridad` en `INCLUDE`), por lo que la consulta sin filtro de empresa no usa un *Index Seek* por `estado`. MongoDB resulta más práctico cuando se requiere consultar además el hilo de comentarios o adjuntos en un solo documento, mientras que SQL Server garantiza integridad referencial estricta por empresa.

#### D. José – Ventas pagadas por tipo de producto

- **Archivos:** [`jose.sql`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/jose.sql) y [`jose.js`](Capitulo_4_Implementacion_de_base_de_datos/scripts/04_consultas/jose.js)

La consulta agrupa todas las ventas con estado `Pagado` por tipo de producto (`Lote`, `Animal` y `Cosecha`), devolviendo líneas vendidas, cantidad total e ingreso acumulado sobre las copias multiplicadas por 1000 (`AgriTechDB_Masiva` y `AgriTechNoSQL_Masiva`).

##### Evidencia de ejecución

Resultado y tiempo en SQL Server:

![Ventas pagadas por tipo de producto en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ventas_sql_resultado.png)

![Tiempo de ventas pagadas por tipo de producto en SQL Server](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ventas_sql_tiempo.png)

Resultado y tiempos en MongoDB:

![Ventas pagadas por tipo de producto en MongoDB](Capitulo_4_Implementacion_de_base_de_datos/imagenes/evidencia_comparativa_ventas_mongodb.png)

| Motor | Tiempos registrados (ms) | Tiempo representativo |
| :--- | :--- | :---: |
| SQL Server | 73 (medición `SET STATISTICS TIME ON`) | **73 ms** |
| MongoDB | 316, 296, 303, 284, 294, 334 (mediana sin la 1.ª) | **296 ms** |

**Conclusión.** Ambos motores devuelven exactamente el mismo resultado (`Lote`: 5 000 líneas y S/ 5 290 000.00; `Animal`: 1 000 líneas y S/ 3 800 000.00; `Cosecha`: 2 000 líneas y S/ 3 300 000.00; total S/ 12 390 000.00). SQL Server es unas **4 veces más rápido** (**73 ms** frente a la mediana de **296 ms** en MongoDB): las tablas transaccionales `Venta` y `Detalle_Venta` permiten agregar directamente las ventas pagadas con filas compactas, mientras que MongoDB debe recorrer los 225 000 documentos diarios de `reportes_diarios` y aplicar doble `$unwind` sobre `ventas.comprobantes` y `productos`. Para agregaciones analíticas sobre transacciones normalizadas conviene SQL Server.

# Conclusiones

## Conclusiones y recomendaciones

### Conclusiones

1. **Las entrevistas definieron el diseño de la base de datos.** La entrevista al segmento principal mostró que los productores registran nacimientos, pesos, tratamientos y uso de insumos en cuadernos, y que esto retrasa decisiones como evitar cruces consanguíneos o ajustar la alimentación. A partir de ello se definieron 14 requisitos funcionales, 8 no funcionales y 33 reglas de negocio, que son la base de las 41 entidades del modelo.

2. **El modelo relacional asegura la integridad de las transacciones.** La base `AgriTechDB` en SQL Server implementa las 41 tablas con llaves primarias y foráneas, restricciones `CHECK` y `UNIQUE`, seguridad a nivel de fila para separar los datos de cada empresa, 20 triggers y procedimientos almacenados. Las reglas que involucran varias tablas, como impedir un empadre entre parientes, evitar el stock negativo o registrar cada cambio de un animal en `Historial_Animal`, se validan en la propia base de datos y no dependen de la aplicación.

3. **El modelo de documentos complementa al relacional.** Las cuatro colecciones de MongoDB (`historial_animal`, `bitacora_campo`, `incidencias` y `reportes_diarios`) guardan la información de estructura variable: historiales que crecen con el tiempo, mediciones que cambian en cada visita, hilos de comentarios y reportes que no deben cambiar después de generarse. Los patrones aplicados (documentos embebidos, polimórfico, árbol con arreglo de ancestros, bucket por día, instantánea y campos calculados) permiten responder en una sola lectura lo que en SQL Server requiere unir varias tablas. Los validadores `$jsonSchema` mantienen la calidad de los datos aunque el esquema sea flexible.

4. **Medir antes de optimizar mejora las consultas.** El análisis de los planes de ejecución en la base con datos masivos permitió proponer índices no agrupados según lo que mostraba cada plan. En las consultas medidas, las lecturas lógicas bajaron de 227 a 12 y de 78 a 4, y el plan pasó de *Clustered Index Scan* a *Index Seek*. En la consulta de ganancia de peso, las lecturas bajaron de 36 a 14 al eliminar el *Key Lookup*.

5. **Ningún motor es superior en todos los casos.** En la comparación con los mismos datos, MongoDB fue unas 4 veces más rápido en la ganancia de peso por raza (81 ms frente a 320 ms), porque el documento ya guarda los pesajes y el resumen calculado. SQL Server fue más rápido en la pérdida por tipo de siniestro (28 ms frente a 45 ms) y unas 4 veces más rápido en las ventas pagadas por tipo de producto (73 ms frente a 296 ms en MongoDB, al agregar tablas compactas frente al doble `$unwind` sobre 225 000 documentos diarios), mientras que en las incidencias abiertas por prioridad ambos tuvieron prácticamente el mismo tiempo (2 ms frente a 3 ms). El rendimiento depende de cómo se modelan los datos para cada consulta, más que del motor.

6. **La arquitectura híbrida es adecuada para AgriTech.** SQL Server se mantiene como fuente principal de las transacciones (ventas, inventario, reproducción y sanidad), y MongoDB, como apoyo para historiales, bitácoras, incidencias y reportes. Así, el productor puede pasar de los cuadernos a un sistema que controla la consanguinidad, la trazabilidad de insumos y las alertas diarias.

### Recomendaciones

1. **Validar el modelo con más productores.** Realizar más entrevistas a cada segmento, en especial a veterinarios, técnicos y cooperativas, para confirmar los requisitos con mayor sustento estadístico antes de desarrollar la aplicación.

2. **Sincronizar automáticamente ambas bases.** Hoy los documentos de MongoDB se cargan con un script, a partir de los mismos datos de prueba de SQL Server. Se recomienda un proceso automático que actualice el documento cuando cambie su fila de origen (`id_sql`), ya sea desde la aplicación o con *Change Data Capture* en una edición de SQL Server que incluya SQL Server Agent.

3. **Revisar los índices con datos reales.** Los índices se propusieron con datos de prueba multiplicados por 1000. Cuando el sistema esté en uso, conviene volver a revisar los planes de ejecución y las estadísticas de uso de los índices, y eliminar los que no se usen, porque cada índice hace más lentas las inserciones.

4. **Pasar a una edición con SQL Server Agent.** El proceso diario de alertas y reportes se programa con el Programador de tareas de Windows porque SQL Server Express no incluye SQL Server Agent. En producción, conviene usar una edición que lo incluya o un servicio en la nube, junto con copias de seguridad automáticas.

5. **Preparar el crecimiento de MongoDB.** Si aumentan las empresas y los registros, se recomienda configurar un conjunto de réplicas para alta disponibilidad y evaluar el *sharding* por `id_empresa`.

6. **Desarrollar la aplicación móvil sobre este modelo.** El siguiente paso es construir el MVP descrito en la sección 1.2.2 (registro diario de insumos y ficha zootécnica con verificación de parentesco) sobre ambas bases, con una interfaz sencilla para el personal de campo y funcionamiento con baja conectividad.

# Bibliografía

- Carvalho, I., Sá, F., & Bernardino, J. (2023). Performance evaluation of NoSQL document databases: Couchbase, CouchDB, and MongoDB. *Algorithms, 16*(2), 78. https://doi.org/10.3390/a16020078
- Coronel, C., & Morris, S. (2023). *Database systems: Design, implementation, & management* (14.ª ed.). Cengage Learning.
- Instituto Nacional de Estadística e Informática [INEI]. (2013). *Resultados definitivos: IV Censo Nacional Agropecuario 2012*. https://www.gob.pe/institucion/inei/informes-publicaciones/188806-resultados-definitivos-censo-nacional-agropecuario-2012
- Instituto Nacional de Estadística e Informática [INEI]. (2025). *Productores agropecuarios: Principales resultados de la Encuesta Nacional Agropecuaria (ENA) 2018–2019 y 2022–2024*. https://www.gob.pe/institucion/inei/informes-publicaciones/6879473-productores-agropecuarios-principales-resultados-de-la-encuesta-nacional-agropecuaria-ena-2018-2019-y-2022-2024
- Kausar, M. A., Nasar, M., & Soosaimanickam, A. (2022). A study of performance and comparison of NoSQL databases: MongoDB, Cassandra, and Redis using YCSB. *Indian Journal of Science and Technology, 15*(31), 1532–1540. https://doi.org/10.17485/ijst/v15i31.1352
- Ministerio de Desarrollo Agrario y Riego [MIDAGRI]. (s. f.). *Estadísticas de producción agropecuaria y Sistema Integrado de Estadística Agraria (SIEA)*. Gobierno del Perú. https://www.gob.pe/midagri
- MongoDB. (s. f.). *Schema validation*. Recuperado el 14 de diciembre de 2026, de https://www.mongodb.com/docs/manual/core/schema-validation/

# Anexos

## Anexo A. Videos de exposiciones

- **URL del video:** https://youtu.be/W5RKqY2xTDg

## Anexo B. Video About-the-Team

- **URL del video:** https://youtu.be/mhriIc72RzA

