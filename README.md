# Levaduras, pulgones y repollos

**Karolina Csillik Concha · Visualización de Datos Medioambientales**

> **Todos los datos de este proyecto son simulados y tienen fines didácticos. No corresponden a resultados experimentales de la tesis ni demuestran eficacia de las levaduras o resistencia inducida en las plantas.**

Este proyecto explora la abundancia, la reproducción y la supervivencia de pulgones en plantas de repollo (*Brassica oleracea* var. *capitata*), junto con el tamaño final de las plantas. La pregunta que organiza el trabajo es: **¿cómo cambian los patrones entre tratamientos, especies y variables de respuesta dentro de este escenario simulado?**

El objetivo es construir y explicar un flujo reproducible en R: conservar la fuente, revisar los datos, calcular resúmenes, visualizar su variación y comunicar tres hallazgos con sus límites.

## Leer el informe

El trabajo se presenta en una página narrativa con preguntas, tablas, cinco figuras e interpretación:

- **[Leer el informe en línea](https://kcsillik.github.io/visualizacion-levaduras-afidos/)**: página pública en GitHub Pages.
- [Archivo HTML del informe](docs/index.html): versión guardada en el repositorio para descargar y abrir en un navegador.
- [Fuente reproducible del informe](index.qmd): texto, cálculos y referencias a las figuras en Quarto.
- [Guía del código](documentacion/entender-el-codigo.md) y [registro de verificación](documentacion/verificacion.md).

El HTML se genera en `docs/index.html` y se publica mediante GitHub Pages. El 29 de noviembre de 2026 se comprobó que la URL pública responde correctamente y entrega el mismo archivo HTML conservado en el repositorio. La evidencia se detalla en el [registro de verificación](documentacion/verificacion.md).

## Tres hallazgos de la simulación

Las cifras siguientes provienen de los CSV generados por los scripts. En el informe Quarto, las cifras del relato y las tablas se calculan al ejecutar el análisis.

| Pregunta | Patrón observado | Evidencia |
|:--|:--|:--|
| ¿Qué tratamiento presenta menor abundancia al día 28? | Para *B. brassicae*, L8 presenta **74,8 pulgones por planta**, frente a 243,6 en L0: **69,3% menos**. Para *M. persicae*, el menor valor corresponde a L7: **65,9**, frente a 180,9 en L0: **63,6% menos**. | [Comparación del día 28](resultados/final/e1-reduccion-dia28-simulado.csv). |
| ¿Menor reproducción significa una vida más corta? | No siempre. En *M. persicae*, L8 presenta una fecundidad media de **29,0 ninfas por individuo**, frente a 36,3 en L0, mientras que la longevidad media es **24,8 días**, frente a 23,3 en L0. | [Resumen del segundo ensayo](resultados/final/resumen-e2-simulado.csv). |
| ¿Cómo cambia el tamaño final de las plantas? | L8 presenta la mayor biomasa fresca aérea media en las tres condiciones de herbivoría. Sin pulgones, alcanza **40,4 g**, frente a 35,4 g en L0. Las distribuciones se superponen entre tratamientos. | [Resumen morfológico](resultados/final/resumen-morfologia-simulado.csv) y [figura con observaciones individuales](figuras/final/morfologia-simulado.png). |

Estos patrones describen la simulación. Las diferencias entre medias no se presentan como pruebas de significancia estadística.

![Datos simulados: reducción de la abundancia de pulgones respecto del control L0 al día 28, separada por especie. L8 presenta la mayor reducción en Brevicoryne brassicae y L7 en Myzus persicae.](figuras/final/e1-reduccion-dia28-simulado.png)

La reducción se calcula como **100 × (1 − media del tratamiento / media de L0)**, dentro de la misma especie y fecha. Un valor negativo indica una abundancia media mayor que la del control. Esta medida compara recuentos; no mide el porcentaje de mortalidad.

## Datos, códigos y diseño

La fuente del análisis final es [datos-completos-simulados-2026.xlsx](datos/originales/datos-completos-simulados-2026.xlsx), una copia del archivo proporcionado para esta actualización, conservada sin modificar su contenido. El Excel contiene 26 hojas con observaciones simuladas, diccionario, supuestos y material complementario. El flujo final utiliza las hojas `E1_largo`, `E1_ancho`, `E2_plantas`, `E2_diario`, `E2_individuos`, `Vida_edad`, `Demografia_IC`, `Morfologia`, `Seleccion` y `Diccionario`.

La base fue elaborada previamente como simulación didáctica con apoyo de inteligencia artificial, a partir del contexto metodológico de la investigación. Su procedencia y organización se describen en [datos/README.md](datos/README.md); las variables están documentadas en el [diccionario exportado de la fuente](datos/procesados/diccionario-fuente-simulada.csv).

| Código | Significado en la fuente final |
|:--|:--|
| P1 | *Brevicoryne brassicae*. |
| P2 | *Myzus persicae*. |
| P0 | Sin áfidos; se utiliza en el ensayo de morfología. |
| L0 | Control con agua de la llave. |
| L7 y L8 | Cepas incluidas en el segundo ensayo y en morfología según la selección de esta simulación. |

| Componente | Unidades del diseño | Registros y comparaciones |
|:--|:--|:--|
| Primer ensayo, E1 | **180 plantas**: 9 tratamientos × 2 especies × 10 plantas. | **540 recuentos**, en los días 14, 21 y 28 posteriores a la inoculación. Tratamientos: L0, L1, L2, L3, L5, L6, L7, L8 y L9. |
| Segundo ensayo, E2 | **60 plantas con un individuo focal por planta**: 3 tratamientos × 2 especies × 10 individuos. | **1.294 filas diarias** de seguimiento. Tratamientos: L0, L7 y L8. |
| Morfología | **90 plantas nuevas**, independientes de los otros ensayos: 3 tratamientos × 3 condiciones de herbivoría × 10 plantas. | Una evaluación final de altura, número de hojas, área foliar y biomasa fresca aérea. |

E1 contiene cinco bloques temporales, con dos plantas por combinación de especie y tratamiento en cada bloque: diez plantas en total por combinación. Los 540 recuentos son medidas repetidas sobre las mismas 180 plantas. La ninfa inicial se establece el día 1; por eso los días de evaluación 14, 21 y 28 corresponden a edades de 13, 20 y 27 días.

La selección de L8 y L7 se conserva desde la hoja `Seleccion` del Excel. Su regla considera fechas, especies y bloques; el orden de las medias del día 28 no reemplaza esa selección. Los tres ensayos conservan sus propios identificadores: compartir un tratamiento no permite unir sus plantas o individuos como si fueran la misma unidad.

## Cómo reproducir el análisis y el informe

Se necesitan **R**, **RStudio** y la aplicación **Quarto**. El proyecto final utiliza `readxl`, `dplyr`, `tidyr` y `ggplot2` para el análisis, además de `knitr` y `rmarkdown` para el informe.

### 1. Abrir el proyecto

Descarga o clona este repositorio y abre [visualizacion-levaduras-afidos.Rproj](visualizacion-levaduras-afidos.Rproj) en RStudio. La carpeta principal del proyecto debe ser el directorio de trabajo; allí se encuentran `README.md` e `index.qmd`. Los scripts usan rutas relativas a esa carpeta.

### 2. Preparar los paquetes en Console

En la pestaña **Console** de RStudio, ejecuta:

```r
source("scripts/00-instalar-paquetes.R", encoding = "UTF-8")
```

El instalador comprueba los paquetes y descarga únicamente los que faltan. Quarto es una aplicación independiente; su instalación se describe en la [guía oficial de Quarto](https://quarto.org/docs/get-started/).

### 3. Ejecutar el análisis en Console

En la misma pestaña **Console**, ejecuta:

```r
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

El script importa y valida el Excel, calcula los resúmenes, exporta los CSV, genera cinco gráficos PNG y registra el entorno de R. Las salidas se guardan en `datos/procesados/`, `resultados/final/` y `figuras/final/`. Al repetir la ejecución se actualizan esas salidas; el Excel original se conserva.

La [tabla de validación guardada](resultados/final/validacion-simulado.csv) contiene **49 comprobaciones y 49 resultados `TRUE`**. Incluye revisiones de estructura, identificadores, recuentos y coherencia del seguimiento. Para revisar el resultado de una nueva ejecución en Console:

```r
table(validacion_final$cumple)
```

### 4. Generar el informe en Terminal o con Render

Abre [index.qmd](index.qmd) en RStudio y pulsa **Render**. También puedes usar la pestaña **Terminal**, situada junto a Console, desde la carpeta principal del proyecto:

```bash
quarto render index.qmd
```

Este comando se escribe en **Terminal**. Los comandos `source(...)` de los pasos anteriores se escriben en **Console**.

El resultado se guarda en `docs/index.html`, que se puede abrir con un navegador. La configuración [_quarto.yml](_quarto.yml) incorpora los recursos al HTML. Al renderizar, Quarto vuelve a ejecutar el análisis desde el Excel y reconstruye las cifras y tablas del relato.

Las versiones de R, los paquetes y el sistema utilizado quedan en [session-info.txt](resultados/final/session-info.txt). El registro de la ejecución conservada corresponde a R 4.6.1 en macOS. Es una referencia del entorno utilizado, no un requisito de versión exacta. El proyecto reproduce el análisis a partir del Excel conservado; no recrea todos los sorteos de la simulación original desde una semilla.

## Dónde encontrar cada parte

| Carpeta o archivo | Contenido |
|:--|:--|
| [Datos originales](datos/originales/) y [datos procesados](datos/procesados/) | Fuente del proyecto final y tablas exportadas con sus identificadores. |
| [Preparación de paquetes](scripts/00-instalar-paquetes.R) y [ejecución completa](scripts/00-ejecutar-final.R) | Entrada al flujo reproducible. |
| [Importación y validación](scripts/final/01-importar-validar.R), [resúmenes](scripts/final/02-resumir.R) y [gráficos](scripts/final/03-graficar.R) | Tres etapas del análisis final, ejecutadas en ese orden. |
| [Resultados finales](resultados/final/) | Resúmenes, tablas de vida, demografía, selección importada, validaciones y registro de R. |
| [Figuras finales](figuras/final/) y [documentación de figuras](figuras/README.md) | Evolución y reducción de abundancia, fecundidad, supervivencia y morfología; PNG a 300 dpi. |
| [Fuente del informe](index.qmd), [configuración](_quarto.yml) y [estilos](estilos.css) | Contenido, ejecución y presentación del informe HTML. |

## Decisiones y límites de interpretación

- **Medidas repetidas:** las fechas de una planta y los días de un individuo conservan su identificador. Contarlos como nuevas réplicas produciría pseudorreplicación. Los resúmenes de E1 reúnen los bloques temporales sin ajustar un efecto de bloque.
- **Ceros y ausencias:** un cero de fecundidad es un resultado válido. Se incluyen los 13 individuos que mueren antes de llegar a adultos; su fecundidad es cero y la duración completa del desarrollo queda como `NA`, porque no se completó. La supervivencia conserva el denominador inicial de diez individuos por cohorte.
- **Dispersión e incertidumbre:** las barras del gráfico de evolución muestran una desviación estándar entre plantas, **no intervalos de confianza**. Las cajas muestran mediana y rango intercuartílico, junto con observaciones individuales.
- **Demografía:** la tabla de vida y las estimaciones puntuales de R0, rm, lambda y T se recalculan desde los registros diarios y se contrastan con el Excel. Los [intervalos demográficos importados](resultados/final/demografia-ic-importados-simulado.csv) y el bootstrap de la fuente se conservan como material complementario. **El flujo no vuelve a ejecutar ese bootstrap**. Un parámetro de cohorte no equivale a diez estimaciones independientes.
- **Alcance biológico:** el análisis es descriptivo. La morfología se mide una sola vez al final, por lo que describe tamaño, no tasa de crecimiento. No permite separar por sí sola promoción del crecimiento, tolerancia al daño y resistencia a los pulgones. Los efectos incorporados al generar la simulación no validan una hipótesis experimental.

## Actividades anteriores del curso

Se conserva [datos-simulados-levaduras-afidos.xlsx](datos/datos-simulados-levaduras-afidos.xlsx) como fuente de las actividades anteriores. Es una versión distinta de la simulación: cambian hojas, códigos y estructura del seguimiento. Los scripts de esta sección usan esa fuente y se ejecutan por separado del análisis final.

| Actividad disponible | Archivo |
|:--|:--|
| Importación y primeras visualizaciones | [01-importar-datos.R](scripts/01-importar-datos.R) y [02-visualizar-datos.R](scripts/02-visualizar-datos.R). |
| Exploración inicial de recuentos | [03-eda-simple.R](scripts/03-eda-simple.R) y [figura exploratoria](figuras/eda-crecimiento-poblacional.png). |
| Semana 9: agrupación, `nest()` y `map()` | [03-actividad-semana9.R](scripts/03-actividad-semana9.R). |
| Semana 10: validación y diccionario | [04-actividad-semana10.R](scripts/04-actividad-semana10.R). |

Cada script incluye instrucciones y dependencias propias. Por ejemplo, la actividad de la semana 9 utiliza `purrr` y la de la semana 10 utiliza `tibble`. Esta lista identifica los archivos disponibles; la comprobación de las entregas semanales del curso se realiza por separado.

## Documentación e historial de cambios

La [guía de actualización](documentacion/guia-actualizacion.md) explica cómo incorporar el trabajo por etapas. Se registra **un archivo por commit**, con mensajes que describen el cambio, como `Importa y valida los datos simulados`, `Genera gráficos de los datos simulados` o `Actualiza la guía del proyecto`. Así se puede revisar qué se incorporó en cada paso.

La [revisión de la rúbrica](documentacion/revision-rubrica.md) relaciona los criterios con las evidencias disponibles y los pendientes personales. La [guía del código](documentacion/entender-el-codigo.md) y el [registro de verificación](documentacion/verificacion.md) complementan la explicación de cómo se obtienen las salidas.

## Uso de inteligencia artificial

Se utilizó ChatGPT como apoyo para revisar la rúbrica, organizar la actualización, adaptar y revisar el código de R, proponer visualizaciones y preparar una versión inicial de la redacción. La base de trabajo fue simulada previamente con apoyo de IA. Los resultados numéricos se obtienen del Excel mediante los scripts incluidos en este repositorio. La revisión personal de las salidas y la capacidad de explicar las decisiones del análisis forman parte del trabajo de la autora.

## Referencias de las herramientas

- [Quarto con R](https://quarto.org/docs/computations/r.html) y [publicación con GitHub Pages](https://quarto.org/docs/publishing/github-pages.html).
- [readxl](https://readxl.tidyverse.org/), [dplyr](https://dplyr.tidyverse.org/), [tidyr](https://tidyr.tidyverse.org/) y [ggplot2](https://ggplot2.tidyverse.org/).
- [knitr](https://yihui.org/knitr/) y [rmarkdown](https://rmarkdown.rstudio.com/).
