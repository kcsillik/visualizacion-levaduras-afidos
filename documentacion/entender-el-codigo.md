# Cómo entender y explicar el código

Esta guía recorre el análisis final del proyecto **Levaduras, pulgones y repollos**. Todos los datos son simulados. El objetivo es poder explicar qué entra al análisis, cómo se transforma y qué representa cada resultado.

Puedes leer los tres hallazgos en el **[informe público](https://kcsillik.github.io/visualizacion-levaduras-afidos/)** y utilizar esta guía para seguir el código que los produce.

## Qué archivo se ejecuta y qué hace cada script

La entrada es el [Excel de datos completos simulados](../datos/originales/datos-completos-simulados-2026.xlsx). El archivo principal es [00-ejecutar-final.R](../scripts/00-ejecutar-final.R): prepara las rutas y ejecuta los tres módulos en orden. Los módulos utilizan objetos creados en los pasos anteriores, por lo que el archivo principal es la forma de reproducir el análisis completo.

| Archivo | Función en el proyecto |
|:--|:--|
| [00-instalar-paquetes.R](../scripts/00-instalar-paquetes.R) | Comprueba los paquetes de R e instala los que faltan. Se utiliza antes del análisis. |
| [00-ejecutar-final.R](../scripts/00-ejecutar-final.R) | Encuentra el Excel, carga los paquetes, prepara las carpetas, llama a los módulos y registra las versiones utilizadas. |
| [01-importar-validar.R](../scripts/final/01-importar-validar.R) | Lee las hojas, revisa columnas, códigos, identificadores y coherencia del diseño; exporta tablas de trabajo. |
| [02-resumir.R](../scripts/final/02-resumir.R) | Resume abundancia, reproducción y morfología; reconstruye la tabla de vida y contrasta estimaciones demográficas con el Excel. |
| [03-graficar.R](../scripts/final/03-graficar.R) | Construye y guarda cinco figuras con títulos, unidades, colores consistentes y aviso de simulación. |

Los scripts antiguos, como `01-importar-datos.R` y las actividades de las semanas 9 y 10, utilizan [otra versión del Excel](../datos/datos-simulados-levaduras-afidos.xlsx). Esas actividades conservan su propio recorrido y no forman parte de la ejecución final.

## Ejecutar: Console y Terminal tienen funciones distintas

Primero abre [visualizacion-levaduras-afidos.Rproj](../visualizacion-levaduras-afidos.Rproj) en RStudio. Los comandos siguientes suponen que la carpeta principal del repositorio es el directorio de trabajo.

En **Console**, donde se ejecuta R:

```r
# Preparar paquetes; solo instala los que falten.
source("scripts/00-instalar-paquetes.R", encoding = "UTF-8")

# Ejecutar el análisis completo.
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")

# Revisar el resultado de los controles.
table(validacion_final$cumple)
```

La [validación publicada](../resultados/final/validacion-simulado.csv) tiene **49 controles y 49 resultados `TRUE`**. Un control es una condición concreta que el código comprueba, por ejemplo que existan 180 plantas en E1 o que la fecundidad acumulada coincida con el resumen individual. Si falla una condición, el código detiene el flujo e indica qué revisar; no corrige los datos automáticamente.

Para generar la página, abre [index.qmd](../index.qmd) y pulsa **Render**. La alternativa es escribir en **Terminal**, desde la carpeta del proyecto:

```bash
quarto render index.qmd
```

El archivo resultante es [docs/index.html](../docs/index.html). Esta ejecución ya se realizó en el Mac, el HTML está incorporado al repositorio y el [sitio público de GitHub Pages](https://kcsillik.github.io/visualizacion-levaduras-afidos/) se verificó el 29 de noviembre de 2026. El [registro de verificación](verificacion.md) documenta la ejecución, el despliegue correcto y la coincidencia entre el HTML publicado y el conservado en el repositorio. La lectura personal completa del informe sigue siendo parte de la preparación de la entrega.

## Qué significa agrupar y resumir

En R, un objeto como `e1` guarda una tabla con un nombre. El símbolo `|>` pasa el resultado de una instrucción a la siguiente. Este ejemplo reducido se puede ejecutar en Console después del análisis:

```r
e1 |>
  group_by(codigo_especie, tratamiento, dia_evaluacion) |>
  summarise(
    plantas = n_distinct(id_planta),
    media = mean(total_afidos),
    .groups = "drop"
  )
```

`group_by()` separa la tabla en grupos de la misma especie, tratamiento y fecha. `n_distinct()` cuenta plantas distintas dentro de cada grupo; `mean()` calcula su promedio. `summarise()` produce una fila por grupo. El script completo también calcula desviación estándar con `sd()`, mediana, mínimo y máximo.

Los resúmenes reúnen los bloques temporales. Esto permite una descripción general, pero no equivale a ajustar un modelo que estime un efecto del bloque.

## Por qué una fila no siempre equivale a una réplica nueva

En [E1](../datos/procesados/e1-largo-simulado.csv) hay **180 plantas y 540 filas**: cada planta se cuenta tres veces. Su identificador se repite porque sigue siendo la misma planta. El número de plantas se calcula dentro de cada fecha; sumar las tres fechas como réplicas independientes produciría pseudorreplicación.

En [E2 diario](../datos/procesados/e2-diario-simulado.csv), las **1.294 filas pertenecen a 60 individuos**, cada uno en su planta. Una fila representa el seguimiento de un individuo en una edad, incluido su registro terminal de muerte. El [resumen individual](../datos/procesados/e2-individuos-simulado.csv) reúne una fila por individuo.

Las **90 plantas de morfología** pertenecen a otro ensayo. `pivot_longer()` transforma sus cuatro medidas en una columna `variable` y otra `valor`: aparecen 360 filas, pero siguen siendo 90 plantas. Compartir el código L8 entre ensayos no permite asociar una planta a un pulgón concreto de otro ensayo.

## Cómo se calcula la comparación con el control

En la fuente final, **P1 es *Brevicoryne brassicae***, **P2 es *Myzus persicae*** y **L0 es agua de la llave**. El código usa `left_join()` para añadir a cada tratamiento la media del control de su misma especie y fecha.

Para P1 y L8 al día 28, el [resumen publicado](../resultados/final/e1-reduccion-dia28-simulado.csv) contiene 74,8 pulgones por planta en L8 y 243,6 en L0:

```r
100 * (1 - 74.8 / 243.6)
```

El resultado es aproximadamente **69,3% menos pulgones respecto del control**. Es una comparación de medias, no una probabilidad, una medida de mortalidad ni una prueba de significancia. Si la media del tratamiento supera a L0, el porcentaje es negativo y se conserva.

La selección de L8 y L7 proviene de la hoja `Seleccion` del Excel. Se utiliza en el segundo ensayo y en morfología; no se sustituye por el orden de medias de una sola fecha.

## Ceros, valores ausentes y supervivencia

Un pulgón que murió sin producir crías tiene fecundidad total **cero** y permanece en el promedio. Si murió antes de llegar a adulto, no completó el desarrollo preadulto: esa duración queda como **`NA`**, no como cero días. El resumen de esa duración usa solo los valores observados; fecundidad y longevidad se resumen sobre los diez individuos iniciales de cada grupo.

La supervivencia `lx` se calcula con un denominador fijo: los **diez individuos iniciales** de la cohorte. Si quedan seis vivos, `lx = 6/10 = 0,6`. Los individuos muertos dejan de tener nuevas filas, pero continúan formando parte del grupo inicial.

`mx` describe la reproducción media por individuo vivo a esa edad. Cuando ya no queda ninguno vivo, el código guarda `mx = 0` para el cálculo junto con `mx_definido = FALSE`; ese cero no se interpreta como una fecundidad individual observada. La [tabla de vida recalculada](../resultados/final/vida-recalculada-simulado.csv) conserva esa distinción.

## Cómo leer las cinco figuras

| Figura | Qué representa |
|:--|:--|
| [Reducción al día 28](../figuras/final/e1-reduccion-dia28-simulado.png) | Diferencia porcentual de medias respecto de L0, por especie. Los valores negativos indican mayor abundancia que el control. |
| [Evolución de abundancia](../figuras/final/e1-evolucion-simulado.png) | Medias de las tres fechas para L0, L7 y L8. Las barras muestran **una desviación estándar**, no intervalos de confianza. |
| [Fecundidad](../figuras/final/e2-fecundidad-simulado.png) | Crías totales por individuo. Cada punto es un individuo; la caja muestra mediana y rango intercuartílico. Incluye fecundidad cero. |
| [Supervivencia](../figuras/final/e2-supervivencia-simulado.png) | Fracción de la cohorte inicial que sigue viva al inicio de cada edad. |
| [Morfología](../figuras/final/morfologia-simulado.png) | Área foliar y biomasa fresca aérea finales. Cada punto es una planta; se comparan tratamientos con y sin pulgones. |

La mediana divide los valores ordenados en dos mitades y el rango intercuartílico comprende el 50% central. La desviación estándar describe la dispersión de las observaciones del grupo; los intervalos de confianza expresan incertidumbre sobre una estimación.

L0 se muestra en gris, L7 en azul y L8 en naranja. Los pequeños desplazamientos horizontales de los puntos evitan superposiciones. La semilla de `position_jitter()` fija ese desplazamiento visual; no vuelve a generar los datos del Excel.

La morfología se midió una sola vez al final: describe tamaño final, no velocidad de crecimiento. Las diferencias entre distribuciones simuladas no demuestran resistencia inducida ni eficacia biológica.

## Qué se recalcula y qué se importa

El código reconstruye la tabla de vida y calcula R0, rm, lambda y T para cada cohorte completa. Usa la edad al final de cada intervalo diario (`edad_dias + 1`) para resolver la ecuación de Euler–Lotka. Las [estimaciones puntuales](../resultados/final/demografia-recalculada-simulado.csv) se contrastan con el Excel; los diez individuos de una cohorte no son diez estimaciones independientes de rm.

Los [intervalos demográficos](../resultados/final/demografia-ic-importados-simulado.csv) se importan del Excel. **El flujo no vuelve a ejecutar el bootstrap de la fuente** ni utiliza esos intervalos para declarar diferencias significativas. Tampoco reconstruye el generador original de la simulación.

## Qué queda guardado y qué hace Quarto

El flujo escribe las tablas de trabajo en [datos/procesados/](../datos/procesados/), los resúmenes y controles en [resultados/final/](../resultados/final/) y cinco PNG en [figuras/final/](../figuras/final/). La función `guardar_csv_final()` usa `write.csv()`; `guardar_figura_final()` usa `ggsave()`. Las versiones de R y sus paquetes quedan en [session-info.txt](../resultados/final/session-info.txt).

Al renderizar, [index.qmd](../index.qmd) vuelve a ejecutar el análisis, calcula las cifras insertadas en el texto y construye las tablas. Quarto reúne todo en el HTML según [_quarto.yml](../_quarto.yml). La interpretación escrita debe revisarse si cambia la fuente: no se reescribe automáticamente. La página organiza tres hallazgos sobre abundancia, reproducción y longevidad, y tamaño final de las plantas.

## Preguntas para preparar la explicación

1. ¿Qué representa una fila en E1, en E2 diario y en morfología larga?
2. ¿Por qué se compara cada tratamiento con el control de la misma especie y fecha?
3. ¿Qué diferencias hay entre media, mediana, desviación estándar e intervalo de confianza?
4. ¿Por qué se mantienen los ceros de fecundidad y los `NA` del desarrollo incompleto?
5. ¿Por qué la supervivencia conserva diez individuos como denominador?
6. ¿Qué resultados se recalculan y cuáles se importan de la fuente?
7. ¿Qué permite concluir cada uno de los tres hallazgos y qué no permite afirmar sobre un experimento real?

La finalidad de esta guía es ayudar a explicar las decisiones con palabras propias. La [revisión de la rúbrica](revision-rubrica.md) relaciona esas decisiones con las evidencias de la entrega.
