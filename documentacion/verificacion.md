# Verificación del análisis y del informe

**Evidencia revisada al 29 de noviembre de 2026.** Todos los datos y resultados corresponden a una simulación didáctica; no son resultados experimentales de la tesis.

El **[informe público](https://kcsillik.github.io/visualizacion-levaduras-afidos/)** está disponible en GitHub Pages. Este registro documenta la ejecución realizada por Karolina en su Mac, los archivos publicados y la verificación del despliegue correspondiente al [commit 07b849f](https://github.com/kcsillik/visualizacion-levaduras-afidos/commit/07b849feb682f415204ba387eb85aabbb606be47).

## Ejecución y entorno

Las capturas de RStudio muestran la ejecución del [flujo completo de R](../scripts/00-ejecutar-final.R) y la generación del informe con Quarto. El comando `quarto render index.qmd` terminó con el mensaje `Output created: docs/index.html`.

El [registro de la sesión de R](../resultados/final/session-info.txt) de esa generación se publicó en el [commit 32b2171](https://github.com/kcsillik/visualizacion-levaduras-afidos/commit/32b2171798c883babd3f906d5c3b4d180e840a00). Las versiones registradas son:

| Componente | Versión o entorno observado |
|:--|:--|
| R | 4.6.1 |
| Plataforma | aarch64-apple-darwin23 |
| Sistema | macOS Tahoe 26.5.2 |
| readxl, dplyr, tidyr, ggplot2 | 1.6.0; 1.2.1; 1.3.2; 4.0.3, respectivamente |
| knitr y rmarkdown | 1.51 y 2.31 |
| Quarto | 1.9.38, confirmado con `quarto --version` y con los metadatos del HTML generado |

El proyecto conserva las versiones efectivamente utilizadas. No incluye `renv.lock`, por lo que no automatiza la restauración exacta del entorno. El [instalador](../scripts/00-instalar-paquetes.R) descarga de CRAN los paquetes que falten; una ejecución posterior debe revisarse junto con su nuevo registro de sesión.

## Datos y controles

La [tabla de validación publicada](../resultados/final/validacion-simulado.csv) contiene **49 comprobaciones y 49 resultados `TRUE`**. Los archivos procesados conservan los siguientes tamaños e identificadores:

| Componente | Registros comprobados | Unidades del diseño |
|:--|--:|:--|
| [E1, recuentos](../datos/procesados/e1-largo-simulado.csv) | 540 | 180 plantas; tres evaluaciones por planta |
| [E2, seguimiento diario](../datos/procesados/e2-diario-simulado.csv) | 1.294 | Los mismos 60 individuos focales del [resumen individual](../datos/procesados/e2-individuos-simulado.csv), uno por planta |
| [Morfología](../datos/procesados/morfologia-simulado.csv) | 90 | 90 plantas nuevas |

Son **330 unidades experimentales distribuidas entre tres ensayos separados**. Las filas repetidas no aumentan ese número. Se mantiene P1 = *Brevicoryne brassicae*, P2 = *Myzus persicae* y L0 = agua de la llave.

Las comprobaciones registradas incluyen coherencia de los recuentos y del seguimiento individual, así como comparaciones de las tablas de vida y las estimaciones demográficas puntuales recalculadas con sus valores en el Excel. El resultado de los controles acredita esas revisiones concretas; no valida biológicamente los patrones de la simulación.

## Informe HTML y figuras

El [HTML generado en el Mac](../docs/index.html) se publicó en el [commit e3b8e52](https://github.com/kcsillik/visualizacion-levaduras-afidos/commit/e3b8e52cc542ebb277cd0f97cec363bfe3382316). La auditoría de su estructura confirmó:

- Tres secciones de hallazgos, concordantes con la [fuente Quarto](../index.qmd).
- Cuatro tablas y cinco figuras PNG, con textos alternativos y leyendas.
- Las cinco imágenes incrustadas como recursos `data:`; los scripts y estilos también están incorporados al HTML.
- Ningún destino faltante entre los enlaces internos a secciones y elementos del documento.

Las [cinco figuras PNG exportadas en el Mac](../figuras/final/) se revisaron visualmente: los títulos y las etiquetas son legibles y no se observaron recortes relevantes. La captura enviada por Karolina muestra la portada del HTML abierta en Safari. Esa captura confirma su apertura local; **no constituye una inspección visual completa de todas las secciones del HTML**.

## Publicación en GitHub Pages

El 29 de noviembre de 2026 se comprobó la [URL pública del informe](https://kcsillik.github.io/visualizacion-levaduras-afidos/) mediante una petición GET. La respuesta fue **HTTP 200**, con el título **«Levaduras, pulgones y repollos»** y un tamaño de **3.283.500 bytes**.

El archivo servido por el sitio coincide byte por byte con `docs/index.html` del commit revisado. Ambos presentan este SHA-256:

```text
d4b9d6fa4d8780ea38b1e5d7874b7d74cabfa44fe1ea0f64a8dc98fd5bdc9d80
```

La [ejecución de despliegue 46318344034](https://github.com/kcsillik/visualizacion-levaduras-afidos/actions/runs/46318344034) terminó en estado **`completed` / `success`**, con el commit `07b849feb682f415204ba387eb85aabbb606be47`. Se inició a las **19:32:24** y finalizó a las **19:32:51** del 29 de noviembre de 2026, en horario de Chile continental (UTC−3).

Estas comprobaciones acreditan el acceso público y la coincidencia del archivo servido con el HTML auditado. La inspección visual de las cinco figuras y la captura de la portada en Safari tienen el alcance descrito arriba; la lectura personal de todas las secciones del informe sigue siendo parte de la preparación de la entrega.

## Alcance del análisis

El flujo reproduce el análisis del [Excel conservado](../datos/originales/datos-completos-simulados-2026.xlsx). No reconstruye el generador original ni vuelve a ejecutar el bootstrap de la fuente. Los [intervalos demográficos importados](../resultados/final/demografia-ic-importados-simulado.csv) se distinguen de las [estimaciones puntuales recalculadas](../resultados/final/demografia-recalculada-simulado.csv). Los resultados continúan siendo descriptivos y didácticos.
