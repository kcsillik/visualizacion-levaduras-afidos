# PREPARACIÓN DEL PROYECTO FINAL CON DATOS SIMULADOS
# Ejecutar una vez en RStudio, antes del análisis.
# Este archivo instala solo los paquetes que falten. No lee ni cambia datos.
# Quarto es una aplicación aparte: https://quarto.org/docs/get-started/

paquetes <- c("readxl", "dplyr", "tidyr", "ggplot2", "knitr", "rmarkdown")
faltantes <- paquetes[!vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)]
if (length(faltantes) > 0L) {
  install.packages(faltantes, repos = "https://cloud.r-project.org")
}
stopifnot(all(vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)))
message("Paquetes disponibles. Ahora puedes ejecutar scripts/00-ejecutar-final.R.")

