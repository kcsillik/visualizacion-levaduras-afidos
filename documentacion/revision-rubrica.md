# Revisión del proyecto según la rúbrica

**Revisión del 29 de noviembre de 2026.** La evidencia del despliegue del informe corresponde al [commit 07b849f](https://github.com/kcsillik/visualizacion-levaduras-afidos/commit/07b849feb682f415204ba387eb85aabbb606be47).

Esta guía relaciona la **Rúbrica general de evaluación final** del curso con los archivos del proyecto. Las ponderaciones corresponden a su sección **Rúbrica detallada**. Sirve para localizar evidencias y reconocer pendientes; la calificación corresponde al equipo docente.

**[Leer el informe público: Levaduras, pulgones y repollos](https://kcsillik.github.io/visualizacion-levaduras-afidos/).** El sitio de GitHub Pages ya está disponible y fue verificado en esa fecha.

## Evidencias para los cuatro criterios

| Criterio | Peso | Evidencia disponible | Qué revisar antes de entregar |
|:--|--:|:--|:--|
| Orden de los datos | **20%** | [Excel original del análisis final](../datos/originales/datos-completos-simulados-2026.xlsx), [CSV procesados](../datos/procesados/), [diccionario](../datos/procesados/diccionario-fuente-simulada.csv), [documentación de las fuentes](../datos/README.md) y carpetas separadas para código, resultados y figuras. Se conserva el Excel anterior de las actividades. | Poder localizar la fuente de cada análisis y explicar variables, unidades y valores ausentes según su documentación. |
| Reproducibilidad | **20%** | [Instalador de paquetes](../scripts/00-instalar-paquetes.R), [script principal](../scripts/00-ejecutar-final.R), tres módulos de análisis, [49 controles aprobados](../resultados/final/validacion-simulado.csv), [registro de R](../resultados/final/session-info.txt), [fuente Quarto](../index.qmd) y [HTML generado](../docs/index.html). | Que las instrucciones permitan ejecutar el flujo desde el proyecto de RStudio y que el README final incluya el orden de ejecución, las dependencias y los enlaces correctos. |
| Análisis exploratorio | **30%** | Tres preguntas desarrolladas con resúmenes de abundancia, fecundidad, supervivencia y morfología; [tablas de resultados](../resultados/final/) y observaciones individuales en las figuras. | Poder explicar cómo se calculó cada resumen, qué variación muestran los datos y por qué los resultados se limitan a la simulación. |
| Audiencia y visualización | **30%** | Una [página narrativa pública](https://kcsillik.github.io/visualizacion-levaduras-afidos/) con tres hallazgos, cuatro tablas y [cinco figuras](../figuras/final/), con títulos, unidades, leyendas y textos alternativos. | Leer personalmente todas las secciones del informe y comprobar que su explicación resulte clara para la audiencia del curso. |

La exploración y la comunicación reúnen el **60%** de la ponderación. Tener los archivos organizados ayuda a reproducir el trabajo; explicar lo que muestran y sus límites sigue siendo parte central de la entrega.

## Los tres hallazgos del informe

1. **La menor abundancia depende de la especie y del tratamiento.** Al día 28, la mayor reducción descriptiva respecto de L0 corresponde a L8 en *Brevicoryne brassicae* y a L7 en *Myzus persicae*. La [comparación del día 28](../resultados/final/e1-reduccion-dia28-simulado.csv) permite revisar las medias y los porcentajes.
2. **La menor reproducción no siempre coincide con una vida más corta.** El [resumen del segundo ensayo](../resultados/final/resumen-e2-simulado.csv) compara ambas variables conservando los diez individuos iniciales de cada grupo, incluidos quienes no llegaron a adultos.
3. **L8 presenta mayor biomasa media, con variación entre plantas.** El [resumen morfológico](../resultados/final/resumen-morfologia-simulado.csv) y la [figura con observaciones individuales](../figuras/final/morfologia-simulado.png) muestran que las distribuciones se superponen. La medición final describe tamaño, no una tasa de crecimiento.

Para explicar estos hallazgos, conviene poder justificar por qué los **540 recuentos de E1 corresponden a 180 plantas**, cómo se mantiene el denominador de supervivencia en E2 y por qué una desviación estándar no es un intervalo de confianza. La [guía del código](entender-el-codigo.md) desarrolla estas decisiones.

## Qué ya está comprobado

Karolina ejecutó el análisis en su Mac y generó el informe con **R 4.6.1 y Quarto 1.9.38**. La [sesión registrada](../resultados/final/session-info.txt) identifica macOS Tahoe 26.5.2 y las versiones de los paquetes. La [validación publicada](../resultados/final/validacion-simulado.csv) contiene **49 resultados `TRUE` de 49 comprobaciones**.

El HTML está incorporado al repositorio y se mostró abierto localmente en Safari. Su auditoría estructural confirmó los tres hallazgos, cuatro tablas y cinco imágenes incrustadas. El [registro de verificación](verificacion.md) precisa el alcance de estas revisiones.

El [sitio público](https://kcsillik.github.io/visualizacion-levaduras-afidos/) respondió **HTTP 200** y mostró el título **«Levaduras, pulgones y repollos»**. El [despliegue de GitHub Pages](https://github.com/kcsillik/visualizacion-levaduras-afidos/actions/runs/46318344034) finalizó correctamente el 29 de noviembre de 2026 a las **19:32:51, hora de Chile continental** (22:32:51 UTC), para el commit `07b849f`. El HTML servido tiene la misma huella SHA-256 que el archivo publicado: `d4b9d6fa4d8780ea38b1e5d7874b7d74cabfa44fe1ea0f64a8dc98fd5bdc9d80`. Estas comprobaciones acreditan la publicación y la coincidencia del archivo; no equivalen a una inspección visual completa de todas las secciones.

## Revisión final y pendientes personales

### README y enlaces del repositorio

El README principal se actualiza al final de la secuencia e incluye el enlace público, las instrucciones de ejecución y los enlaces a las guías. Antes de entregar, comprobar que todos abran los archivos correspondientes y que la descripción coincida con el contenido publicado. Cada actualización se registra en su propio commit; la [guía de actualización](guia-actualizacion.md) explica el procedimiento.

### Revisión personal del trabajo

- **Leer el informe completo.** La URL pública ya se comprobó. La portada abierta en Safari y la auditoría estructural no reemplazan la lectura de todas las secciones ni la revisión de su claridad y presentación.
- **Revisar la explicación y la declaración de IA.** La sección correspondiente de [index.qmd](../index.qmd) identifica el apoyo de ChatGPT y el origen simulado de la base. Debe reflejar el trabajo efectivamente realizado y acompañarse de comprensión de los datos y del código.

### Entregas semanales

Comprobar el registro de entregas en la plataforma del curso. La rúbrica establece un mínimo de **diez entregas exitosas**. Los archivos de [semana 9](../scripts/03-actividad-semana9.R) y [semana 10](../scripts/04-actividad-semana10.R), o el número de commits, no certifican por sí solos ese requisito.

## Alcance de los requisitos y del análisis

La rúbrica pide una página o notebook único con **tres hallazgos**. En este proyecto se construye con Quarto y se publica con GitHub Pages. La rúbrica no exige ANOVA, GLMM, video ni presentación de diapositivas.

En este proyecto, **todos los datos son simulados**. Las fechas de una planta y los días de un individuo son medidas repetidas, no nuevas réplicas. Los resúmenes agrupan los bloques sin ajustar un modelo; las barras de evolución muestran dispersión mediante desviación estándar. Los intervalos demográficos se importan de la fuente y el flujo no vuelve a ejecutar su bootstrap. Estas decisiones deben acompañar la interpretación y no permiten atribuir eficacia biológica a las cepas.

La comprobación del mínimo de entregas y la comprensión del uso de IA proceden de las indicaciones del curso sobre exigencia de entregas y **Uso de IA generativa**. Esta revisión no asigna una nota ni acredita requisitos que no pueden verificarse desde el repositorio.
