# Figuras con datos simulados

La carpeta `final/` contiene los cinco gráficos del [informe publicado](https://kcsillik.github.io/visualizacion-levaduras-afidos/). Cada imagen identifica **DATOS SIMULADOS** y presenta comparaciones descriptivas para el curso. Sus patrones no demuestran efectos reales de las levaduras.

## Gráficos finales

| Archivo | Qué muestra | Tamaño en píxeles |
|:--|:--|:--|
| [e1-reduccion-dia28-simulado.png](final/e1-reduccion-dia28-simulado.png) | Abundancia media respecto de L0 al día 28, por tratamiento y especie. | 3.300 × 1.800 |
| [e1-evolucion-simulado.png](final/e1-evolucion-simulado.png) | Media y desviación estándar de la abundancia en L0, L7 y L8, en tres evaluaciones de las mismas plantas. | 3.300 × 1.800 |
| [e2-fecundidad-simulado.png](final/e2-fecundidad-simulado.png) | Fecundidad total por individuo: cajas y puntos que conservan los ceros. | 3.000 × 1.800 |
| [e2-supervivencia-simulado.png](final/e2-supervivencia-simulado.png) | Proporción de la cohorte inicial que permanece viva a cada edad desde N1. | 3.300 × 1.800 |
| [morfologia-simulado.png](final/morfologia-simulado.png) | Área foliar total (cm²) y biomasa fresca aérea (g) por tratamiento y condición de herbivoría. | 3.600 × 2.100 |

Los cinco archivos se exportan como **PNG a 300 dpi**, con fondo blanco. Las dimensiones de la tabla corresponden a las imágenes guardadas en el repositorio.

## Cómo interpretar las figuras

- **Reducción de abundancia:** `100 × (1 − media del tratamiento / media de L0)`. Un valor negativo indica más áfidos que en el control. La comparación es descriptiva, sin ajuste por bloque; no representa mortalidad.
- **Evolución de E1:** cada punto resume diez plantas por tratamiento y especie. Las barras muestran **media ± desviación estándar (DE)**, que describe dispersión entre plantas; no son intervalos de confianza (IC). Se observan las mismas plantas en los días 14, 21 y 28 después de la inoculación.
- **Fecundidad de E2:** cada punto representa un individuo inicial en una planta. Las muertes juveniles conservan fecundidad cero. Las cajas muestran la mediana y el rango intercuartílico.
- **Supervivencia de E2:** `lx = número de individuos vivos / 10`. El denominador se mantiene en los **diez individuos iniciales** de cada combinación de especie y tratamiento. Las cohortes están completas, sin censura; la fila terminal registra la muerte y no añade un día de vida.
- **Morfología:** cada punto es una planta de un ensayo independiente, con diez plantas por combinación de tratamiento y herbivoría. Las filas del gráfico usan escalas diferentes para área foliar y biomasa. Las cajas muestran la mediana y el rango intercuartílico.

Los colores se mantienen entre gráficos: **L0 gris**, **L7 azul** y **L8 naranja**. En E1, las demás cepas se muestran en gris claro. P1 corresponde a *Brevicoryne brassicae*, P2 a *Myzus persicae* y P0 a plantas sin áfidos. L0 es el control con agua de la llave; L8 y L7 proceden de la selección registrada en el Excel.

## Regenerar las figuras

El código está en [`scripts/final/03-graficar.R`](../scripts/final/03-graficar.R). Usa los datos y resúmenes preparados por los módulos anteriores, por lo que se ejecuta mediante el [flujo completo](../scripts/00-ejecutar-final.R).

Abre [`visualizacion-levaduras-afidos.Rproj`](../visualizacion-levaduras-afidos.Rproj) en RStudio. Desde la **Console**, ejecuta el instalador si faltan paquetes y después el análisis:

```r
source("scripts/00-instalar-paquetes.R", encoding = "UTF-8")
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

Las fuentes y el significado de las tablas se describen en el [README de datos](../datos/README.md).

## Imágenes del informe HTML

El [HTML generado](../docs/index.html) incorpora las cinco imágenes dentro del propio archivo. Los PNG de `figuras/final/` se conservan como originales exportados para consulta y reutilización. Las copias que Quarto pueda dejar en `docs/figuras/` están excluidas del versionado y no son necesarias para abrir ese HTML.

## Figura de una actividad anterior

[`eda-crecimiento-poblacional.png`](eda-crecimiento-poblacional.png), de 3.000 × 1.500 píxeles a 300 dpi, corresponde a una actividad previa. Se genera con [`scripts/03-eda-simple.R`](../scripts/03-eda-simple.R) a partir de la [base simulada anterior](../datos/datos-simulados-levaduras-afidos.xlsx). El flujo final conserva esta figura sin sobrescribirla.
