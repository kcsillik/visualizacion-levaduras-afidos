# Levaduras, pulgones y repollos

Proyecto de **Karolina Csillik Concha** para el curso **Visualización de Datos Medioambientales**.

**Todos los datos y resultados son simulados y tienen fines didácticos. No son resultados experimentales de la tesis ni evidencia de eficacia de las levaduras.**

## Qué contiene el proyecto final

Una página narrativa reproducible con tres hallazgos sobre abundancia de pulgones, reproducción y supervivencia, y tamaño final de las plantas de repollo (*Brassica oleracea* var. *capitata*).

- [Fuente del informe en Quarto](index.qmd).
- [Informe HTML generado](docs/index.html): descargar y abrir en un navegador, o publicar la carpeta `docs/` con GitHub Pages.
- [Guía para ejecutar y subir la actualización](documentacion/guia-actualizacion.md).
- [Revisión de la rúbrica y pendientes personales](documentacion/revision-rubrica.md).
- [Guía breve para entender el código](documentacion/entender-el-codigo.md).

## Preguntas exploratorias

1. ¿Qué tratamientos tienen menos pulgones que el control al día 28 y cómo cambia el patrón entre especies?
2. ¿Se obtiene la misma conclusión al comparar la reproducción y la duración de la vida de los pulgones?
3. ¿Cómo cambia el tamaño final de las plantas entre tratamientos, con y sin pulgones?

Los tres hallazgos, sus tablas y su interpretación están integrados en `index.qmd`. La página calcula sus cifras desde el Excel al renderizarse, sin copiar manualmente resultados.

![Datos simulados: comparación con el control al día 28](figuras/final/e1-reduccion-dia28-simulado.png)

## Datos y unidades de observación

**P1 = *Brevicoryne brassicae*. P2 = *Myzus persicae*. L0 = agua de la llave.** En el ensayo de morfología, P0 significa sin áfidos.

| Componente | Unidades independientes | Registros | Tratamientos |
|:--|--:|--:|:--|
| Primer ensayo de antibiosis | 180 plantas | 540 recuentos | L0, L1, L2, L3, L5, L6, L7, L8 y L9 |
| Segundo ensayo de antibiosis | 60 plantas con un individuo focal | 1.294 filas diarias | L0, L7 y L8 |
| Morfología | 90 plantas independientes de los otros ensayos | 90 filas | L0, L7 y L8 × P0, P1 y P2 |

El primer ensayo tiene cinco bloques temporales y diez plantas por especie y tratamiento en total, no diez por bloque. Los días 14, 21 y 28 son posteriores a la inoculación; la ninfa inicial se establece al día 1. Los 540 recuentos son medidas repetidas sobre 180 plantas.

El segundo ensayo contiene diez individuos por cohorte. Sus filas diarias terminan con la muerte de cada individuo; la supervivencia conserva siempre el denominador inicial de diez. Los ceros de reproducción son datos válidos; los `NA` de una etapa que no se completó se conservan.

La selección L8/L7 se toma de la hoja `Seleccion` de la fuente. Su regla usa comparaciones por especie, bloque y fecha. No se confunde con el orden de medias de una sola fecha. La morfología se mide una sola vez al final y no representa una tasa de crecimiento.

## Fuente actual y versiones anteriores

La entrega final utiliza exclusivamente:

`datos/originales/datos-completos-simulados-2026.xlsx`

Es una copia exacta del adjunto `DATOS_COMPLETOS_SIMULADOS_LEVADURAS_AFIDOS(1).xlsx`, con 26 hojas. No se alteraron celdas, fórmulas ni observaciones. El [diccionario exportado](datos/procesados/diccionario-fuente-simulada.csv), los supuestos y las decisiones del Excel documentan el escenario. Más detalles en [datos/README.md](datos/README.md).

El archivo `datos/datos-simulados-levaduras-afidos.xlsx` y los cinco scripts previos permanecen para conservar las actividades del curso. **Es otra versión de la simulación. No debe reemplazarse por el Excel nuevo**, porque cambian los nombres de hojas, los códigos y la estructura del seguimiento diario. Los scripts anteriores no forman parte del flujo final.

## Organización y flujo

| Ruta | Función |
|:--|:--|
| `datos/originales/` | Excel de entrada del proyecto final, sin modificar |
| `datos/procesados/` | CSV exportados por el análisis, con sus identificadores |
| `scripts/00-instalar-paquetes.R` | Preparación de paquetes, solo si hace falta |
| `scripts/00-ejecutar-final.R` | Ejecuta el flujo final completo |
| `scripts/final/01-importar-validar.R` | Importa y comprueba estructura, códigos y coherencia |
| `scripts/final/02-resumir.R` | Calcula resúmenes, tabla de vida y demografía puntual |
| `scripts/final/03-graficar.R` | Genera cinco gráficos con colores consistentes |
| `resultados/final/` | Tablas, validaciones y registro del entorno utilizado |
| `figuras/final/` | Cinco gráficos PNG a 300 dpi |
| `index.qmd` | Relato, tablas y gráficos de una sola página |
| `_quarto.yml` y `estilos.css` | Configuración y aspecto del informe |
| `docs/index.html` | Página generada, lista para publicarse |
| `documentacion/` | Guías, revisión de la rúbrica y límites del análisis |

Los scripts usan rutas relativas al proyecto. Las salidas pueden regenerarse; los originales no se sobrescriben. Las actividades anteriores permanecen fuera de `scripts/final/`.

## Cómo reproducirlo

1. Descarga o clona el repositorio y abre `visualizacion-levaduras-afidos.Rproj` en RStudio.
2. Instala los paquetes necesarios una sola vez:

```r
source("scripts/00-instalar-paquetes.R")
```

3. Ejecuta el análisis completo desde la consola de R:

```r
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

4. Abre `index.qmd` y pulsa **Render**. Se necesita la aplicación Quarto. La página se guarda en `docs/index.html`.

Alternativa para el paso 4, en la pestaña **Terminal** de RStudio:

```bash
quarto render
```

No hay que instalar paquetes dentro del análisis. Si falta alguno, el flujo se detiene con un mensaje. Las versiones efectivamente utilizadas quedan en `resultados/final/session-info.txt`. El flujo reproduce el análisis del Excel conservado; no promete recrear todos los sorteos de la simulación original a partir de sus semillas.

## Alcance de los resultados

El trabajo es exploratorio: describe patrones y dispersión, conserva las unidades experimentales e incluye las limitaciones de la simulación. Los resúmenes agrupan los bloques temporales sin ajustar un modelo. No se presentan p-valores ni conclusiones de eficacia biológica.

La tabla de vida y los parámetros puntuales se recalculan desde las historias diarias y se contrastan con el Excel. Los intervalos y el bootstrap de la fuente se conservan como material complementario; este flujo no vuelve a ejecutarlos. Las variables latentes del generador no se utilizan como mediciones observadas.

## Uso de inteligencia artificial

Se utilizó ChatGPT como apoyo para revisar la rúbrica, organizar esta actualización, adaptar y revisar el código de R, preparar gráficos y redactar una versión inicial del relato. La base fue simulada previamente con apoyo de IA y no contiene resultados experimentales de la tesis. La revisión y ejecución personal del proyecto forman parte de la preparación de la entrega; el código debe poder explicarse con palabras propias.

## Documentación de las herramientas

- [Quarto con R](https://quarto.org/docs/computations/r.html).
- [Publicación de Quarto en GitHub Pages](https://quarto.org/docs/publishing/github-pages.html).
- [Configuración de la fuente de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).
- [readxl](https://readxl.tidyverse.org/), [dplyr](https://dplyr.tidyverse.org/), [tidyr](https://tidyr.tidyverse.org/) y [ggplot2](https://ggplot2.tidyverse.org/).
