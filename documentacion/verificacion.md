# Verificación de la actualización

Preparación del 28 de noviembre de 2026. Todos los datos y resultados corresponden a una simulación didáctica.

## Comprobaciones realizadas

El flujo `scripts/00-ejecutar-final.R` se ejecutó desde la raíz del proyecto en una sesión nueva de R y terminó correctamente. Los 49 controles de `resultados/final/validacion-simulado.csv` quedaron en TRUE. Los resúmenes y parámetros demográficos puntuales coincidieron con una revisión independiente de la fuente.

Se verificaron las 180 plantas y 540 registros del primer ensayo, los 60 individuos del segundo ensayo y las 90 plantas de morfología, conservando la correspondencia P1/P2 y la identidad de las unidades. La supervivencia recalculada y los parámetros demográficos puntuales coinciden con el Excel.

Quarto ejecutó el código de `index.qmd` y generó `docs/index.html`. Se comprobaron las tres secciones de hallazgos, las cuatro tablas y las cinco imágenes incrustadas con sus textos alternativos. Las cinco figuras PNG se revisaron visualmente y no se observaron recortes de títulos o etiquetas. El HTML no requiere archivos de imagen externos para mostrar los gráficos.

Se comprobó que los dos Excel conservaran sus hashes SHA-256. Sus valores están documentados en `datos/README.md`. El flujo final no sobrescribe los datos de entrada.

## Entorno de preparación

R 4.5.0 y Quarto 1.11.9. Los paquetes principales fueron readxl 1.4.5, dplyr 1.1.4, tidyr 1.3.1, ggplot2 3.5.1, knitr 1.50 y rmarkdown 2.29. El registro completo de R queda en `resultados/final/session-info.txt`.

No se incluye un `renv.lock`: el proyecto registra las versiones utilizadas, pero no automatiza la restauración exacta de todo el entorno. El instalador comprueba los paquetes disponibles y obtiene de CRAN los que falten. Al ejecutarse en otro equipo, debe revisarse el nuevo registro de sesión.

## Alcance de esta verificación

La ejecución técnica no acredita que la autora ya haya ejecutado el proyecto en su Mac ni sustituye su comprensión del análisis. La generación del HTML tampoco acredita que la actualización esté subida o que GitHub Pages esté publicado. Esos pasos se comprueban en la cuenta de GitHub al completar la actualización.

El flujo reproduce el análisis a partir del Excel. No reconstruye el generador original completo ni vuelve a ejecutar el bootstrap incluido en la fuente.
