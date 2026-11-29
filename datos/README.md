# Datos simulados

Esta carpeta conserva las fuentes y los datos procesados del proyecto. **Las observaciones y las fechas son simuladas**, con fines de aprendizaje de análisis y visualización en R. No corresponden a resultados experimentales de tesis.

## Dos fuentes distintas

| Archivo de entrada | Uso |
|:--|:--|
| [originales/datos-completos-simulados-2026.xlsx](originales/datos-completos-simulados-2026.xlsx) | Base del informe final: 26 hojas que incluyen E1, E2, morfología, diccionario y documentación de la simulación. |
| [datos-simulados-levaduras-afidos.xlsx](datos-simulados-levaduras-afidos.xlsx) | Base anterior de las actividades semanales: 17 hojas, utilizada por los scripts anteriores. |

Los scripts conservan ambos Excel como fuentes de lectura y guardan los derivados en otras carpetas. Sus estructuras son diferentes: cada base se utiliza con sus scripts correspondientes y ambos E2 se mantienen separados. El análisis final lee la base completa; no vuelve a simular sus observaciones.

En la base final, **P1 = *Brevicoryne brassicae*** y **P2 = *Myzus persicae***. L0 corresponde a agua de la llave. L8 y L7 son las cepas seleccionadas en la hoja `Seleccion` del Excel; esa selección se importa y conserva. En morfología, P0 identifica las plantas sin áfidos.

## Unidades experimentales y observaciones repetidas

| Componente | Diseño | Qué representa cada registro |
|:--|:--|:--|
| E1 | 180 plantas: 9 tratamientos × 2 especies × 10 plantas. | 540 registros: las mismas plantas evaluadas en los días 14, 21 y 28 después de la inoculación. |
| E2 | 60 plantas, con un individuo inicial por planta: 3 tratamientos × 2 especies × 10 individuos. | 1.294 registros diarios, incluidas las filas terminales que registran la muerte. La tabla individual tiene 60 filas. |
| Morfología | 90 plantas: 3 tratamientos × 3 condiciones de herbivoría × 10 plantas. | Una fila por planta con cuatro mediciones; el formato largo tiene 360 filas, una por planta y variable. |

En total hay **330 unidades experimentales**. Los tres ensayos usan plantas distintas. Dentro de E1 y E2, los registros sucesivos se vinculan por sus identificadores y no se cuentan como nuevas réplicas.

## Diez hojas utilizadas por el análisis final

| Hoja del Excel completo | Función en el flujo |
|:--|:--|
| `E1_largo` y `E1_ancho` | Importar recuentos y comprobar la concordancia entre ambos formatos. |
| `E2_plantas` | Identificar plantas e individuos y obtener el tamaño inicial de cada cohorte. |
| `E2_diario` | Leer la historia diaria de desarrollo, supervivencia y reproducción. |
| `E2_individuos` | Leer fecundidad total, longevidad y desarrollo por individuo. |
| `Vida_edad` | Contrastar la tabla de vida recalculada en R. |
| `Demografia_IC` | Contrastar estimaciones puntuales y conservar los intervalos de confianza del Excel. |
| `Morfologia` | Importar las cuatro mediciones de las 90 plantas del ensayo independiente. |
| `Seleccion` | Conservar la selección de L8 y L7 registrada en la fuente. |
| `Diccionario` | Exportar definiciones, tipos, unidades, códigos y significado de los valores ausentes. |

Las otras 16 hojas permanecen en el Excel como documentación y material complementario. Las variables latentes describen la simulación y no se analizan como observaciones biológicas.

## Inventario de CSV

### Datos procesados

Las cantidades de filas excluyen el encabezado.

| Archivo en `procesados/` | Filas | Contenido |
|:--|--:|:--|
| [diccionario-fuente-simulada.csv](procesados/diccionario-fuente-simulada.csv) | 293 | Una definición por variable y archivo de origen. |
| [e1-largo-simulado.csv](procesados/e1-largo-simulado.csv) | 540 | Recuentos por planta y fecha de E1. |
| [e2-plantas-simulado.csv](procesados/e2-plantas-simulado.csv) | 60 | Asignación experimental de cada planta e individuo de E2. |
| [e2-diario-simulado.csv](procesados/e2-diario-simulado.csv) | 1.294 | Seguimiento por individuo y edad, incluidas las filas de muerte. |
| [e2-individuos-simulado.csv](procesados/e2-individuos-simulado.csv) | 60 | Desarrollo, longevidad y fecundidad total por individuo. |
| [morfologia-simulado.csv](procesados/morfologia-simulado.csv) | 90 | Altura, número de hojas, área foliar y biomasa fresca aérea por planta. |
| [morfologia-larga-simulado.csv](procesados/morfologia-larga-simulado.csv) | 360 | Las mismas cuatro mediciones en las columnas `variable` y `valor`. |

La columna `archivo` del diccionario conserva los nombres de la fuente original. Son metadatos de procedencia, no rutas que el análisis necesite abrir.

### Resúmenes y comprobaciones

Estos archivos se guardan en [`resultados/final/`](../resultados/final/).

| Archivo | Contenido |
|:--|:--|
| [resumen-e1-simulado.csv](../resultados/final/resumen-e1-simulado.csv) | Estadísticos descriptivos por especie, tratamiento y fecha. |
| [e1-reduccion-dia28-simulado.csv](../resultados/final/e1-reduccion-dia28-simulado.csv) | Comparación de la abundancia media de cada tratamiento con L0 al día 28. |
| [resumen-e2-simulado.csv](../resultados/final/resumen-e2-simulado.csv) | Fecundidad, longevidad y desarrollo resumidos por especie y tratamiento. |
| [vida-recalculada-simulado.csv](../resultados/final/vida-recalculada-simulado.csv) | Supervivencia y fecundidad por edad, recalculadas desde las historias diarias. |
| [demografia-recalculada-simulado.csv](../resultados/final/demografia-recalculada-simulado.csv) | Estimaciones puntuales de R0, rm, lambda y T recalculadas en R. |
| [demografia-ic-importados-simulado.csv](../resultados/final/demografia-ic-importados-simulado.csv) | Estimaciones e intervalos de confianza importados de `Demografia_IC`. |
| [resumen-morfologia-simulado.csv](../resultados/final/resumen-morfologia-simulado.csv) | Estadísticos por tratamiento, herbivoría y variable morfológica. |
| [seleccion-importada-simulado.csv](../resultados/final/seleccion-importada-simulado.csv) | Clasificación y selección de cepas importadas del Excel. |
| [validacion-simulado.csv](../resultados/final/validacion-simulado.csv) | Registro de 49 comprobaciones de estructura, identidades y coherencia. |

La reducción de E1 se calcula como `100 × (1 − media del tratamiento / media de L0)`: describe abundancia relativa, no mortalidad. Los intervalos de confianza demográficos se importan; el flujo no vuelve a ejecutar el bootstrap del Excel.

## Formato y valores ausentes

Los CSV usan UTF-8, coma como separador, punto decimal y `NA` para valores ausentes o no aplicables. Las fechas se exportan sin componente horario. La importación reconoce las celdas vacías y el texto `NA`.

Los 13 individuos que mueren antes de adultos conservan fecundidad cero y `NA` en el desarrollo preadulto no completado y la longevidad adulta. Se incluyen en la fecundidad media; el desarrollo preadulto se resume entre quienes alcanzan el estado adulto. No se imputan esos valores ni se reemplazan por cero.

## Regenerar los derivados

Abre [`visualizacion-levaduras-afidos.Rproj`](../visualizacion-levaduras-afidos.Rproj) en RStudio. Desde la **Console**, ejecuta el instalador si faltan paquetes y después el flujo completo:

```r
source("scripts/00-instalar-paquetes.R", encoding = "UTF-8")
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

El [script principal](../scripts/00-ejecutar-final.R) ejecuta la importación, las comprobaciones, los resúmenes y las figuras. También registra el entorno utilizado en [session-info.txt](../resultados/final/session-info.txt).

## Huellas de las fuentes

SHA-256 calculados sobre los archivos Excel versionados en este repositorio:

`originales/datos-completos-simulados-2026.xlsx`

```text
135d6bf93bfa601daf7f4fde0bd129d825dccf0770d23393268fe60cd9e7ef90
```

`datos-simulados-levaduras-afidos.xlsx`

```text
6d9925372492b838d6daa19352bb6d9beeff61c712251280f77474767e9dd2bb
```
