# Cómo explicar el análisis con tus palabras

Esta guía conecta las decisiones del proyecto con lo trabajado en el curso. No reemplaza ejecutar y revisar los códigos en RStudio.

## Qué hace cada paso

| Paso | En palabras simples | Funciones principales |
|:--|:--|:--|
| Importar | Abrir las hojas correctas del Excel | `read_excel()` |
| Validar | Comprobar que las columnas, códigos, IDs y valores correspondan al diseño | `all()`, `anyDuplicated()`, `count()`, `stop()` |
| Agrupar | Reunir las observaciones que sí se pueden comparar | `group_by()` |
| Resumir | Obtener el número de plantas, promedio y variación de cada grupo | `summarise()`, `mean()`, `sd()` |
| Unir | Añadir a cada tratamiento su control de la misma especie y fecha | `left_join()` |
| Pasar a formato largo | Guardar el nombre de la medida en una columna y su valor en otra | `pivot_longer()` |
| Graficar | Mostrar tendencias y diferencias sin esconder la variación | `ggplot()`, `geom_point()`, `geom_boxplot()`, `geom_step()` |
| Guardar | Exportar los resultados para revisarlos y publicarlos | `write.csv()`, `ggsave()` |

## Por qué 540 filas no son 540 plantas

Hay 180 plantas en el primer ensayo. Cada una se cuenta en los días 14, 21 y 28. Su identificador se repite, porque sigue siendo la misma planta. El análisis calcula el número de plantas dentro de cada fecha; no suma esas tres mediciones como si fueran réplicas nuevas.

## Por qué se comparan especies por separado

El control de P1 corresponde a Brevicoryne brassicae y el de P2 a Myzus persicae. Para calcular la reducción de un tratamiento, se busca el control de la misma especie y del mismo día. Si se mezclaran, el porcentaje respondería a una comparación distinta.

Ejemplo con los datos simulados de P1 y L8 al día 28:

```r
100 * (1 - 74.8 / 243.6)
```

El resultado es aproximadamente 69,3% menos pulgones que en L0. Es una comparación de medias simuladas, no una probabilidad ni una prueba de significancia.

## Qué significa cada visualización

Las barras de reducción comparan cada tratamiento con L0. Una barra negativa significa que ese tratamiento tiene más pulgones, en promedio, que el control.

Las curvas de abundancia conectan las medias de tres evaluaciones. Las barras muestran una desviación estándar: cuánto varían las plantas del grupo. No equivalen a intervalos de confianza.

En las figuras de fecundidad y morfología, cada punto representa un individuo o una planta. La caja resume la mitad central de los valores y marca la mediana. Los puntos permiten ver el tamaño de la muestra y la variación que la caja resume.

Las curvas de supervivencia muestran qué fracción de los diez individuos iniciales sigue viva. Si quedan seis, la supervivencia es 6/10 = 60%. El denominador no cambia a seis, aunque las filas de los individuos muertos hayan terminado.

## Cero y NA tienen significados distintos

Un pulgón que murió sin producir crías tiene fecundidad total cero. Ese valor se conserva al calcular el promedio de la cohorte. Si murió antes de adulto, no se observó una duración completa del desarrollo: esa variable queda como NA. El análisis no convierte ese dato ausente en un desarrollo de cero días.

## Por qué el análisis de morfología es independiente

Las 90 plantas de morfología no son las del primer o segundo ensayo. Que una planta tenga tratamiento L8 no permite asociarla a un pulgón específico del otro experimento. Además, se mide una sola vez al final: se puede comparar tamaño final, pero no una velocidad individual de crecimiento.

## Qué hace Quarto

`index.qmd` contiene el texto y las instrucciones que llaman al análisis. Al pulsar Render, R vuelve a leer el Excel, calcula resultados y Quarto arma el HTML. Los números insertados con código se actualizan junto con las tablas. La interpretación escrita debe revisarse si cambia la fuente; no se reescribe automáticamente.

## Qué es complementario

El cálculo de R0, rm, lambda y T comprueba que la tabla de vida coincide con el Excel. No es necesario convertirlos en el centro de la entrega de visualización. Son estimaciones de la cohorte completa; las diez plantas de una cohorte no son diez valores independientes de rm.

El código resuelve la ecuación de Euler–Lotka usando el final de cada intervalo diario, edad + 1. Los intervalos bootstrap del Excel se conservan como información importada y no se vuelven a generar en este flujo.

## Preguntas para preparar la revisión

1. ¿Qué representa una fila en E1, en E2 y en morfología?
2. ¿Por qué el control usado en cada porcentaje debe ser de la misma especie y fecha?
3. ¿Qué diferencia hay entre promedio, mediana y desviación estándar?
4. ¿Qué muestra un valor negativo en la comparación con L0?
5. ¿Por qué la supervivencia se divide siempre por diez?
6. ¿Por qué conservamos fecundidad cero y desarrollo incompleto como NA?
7. ¿Qué partes puedo volver a ejecutar desde el Excel y qué parte de la simulación original no puedo regenerar?
8. ¿Por qué los resultados de esta página no demuestran eficacia real de las levaduras?

