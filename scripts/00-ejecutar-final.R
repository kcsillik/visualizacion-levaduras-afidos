# PROYECTO FINAL: LEVADURAS Y AFIDOS — DATOS SIMULADOS
# Abre primero visualizacion-levaduras-afidos.Rproj en RStudio.
# Ejecuta desde la consola:
# source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
# Este archivo analiza el Excel adjunto. No vuelve a simular sus observaciones.

paquetes_final <- c("readxl", "dplyr", "tidyr", "ggplot2")
faltan_final <- paquetes_final[
  !vapply(paquetes_final, requireNamespace, logical(1), quietly = TRUE)
]
if (length(faltan_final) > 0) {
  stop(
    "Faltan paquetes: ", paste(faltan_final, collapse = ", "),
    ". Instálalos una vez antes de ejecutar este script.", call. = FALSE
  )
}

archivo_excel_final <- file.path(
  "datos", "originales", "datos-completos-simulados-2026.xlsx"
)
if (!file.exists(archivo_excel_final)) {
  stop(
    "No encuentro el Excel. Abre el archivo .Rproj de este repositorio y ",
    "comprueba datos/originales/datos-completos-simulados-2026.xlsx.",
    call. = FALSE
  )
}

suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
})

carpeta_procesados_final <- file.path("datos", "procesados")
carpeta_resultados_final <- file.path("resultados", "final")
carpeta_figuras_final <- file.path("figuras", "final")
for (carpeta in c(carpeta_procesados_final,
                  carpeta_resultados_final, carpeta_figuras_final)) {
  dir.create(carpeta, recursive = TRUE, showWarnings = FALSE)
}

# CSV con coma como separador, punto decimal y codificación UTF-8.
# NA significa ausente o no aplicable; no se reemplaza por cero.
guardar_csv_final <- function(tabla, archivo, carpeta = carpeta_resultados_final) {
  write.csv(tabla, file.path(carpeta, archivo), row.names = FALSE,
            na = "NA", fileEncoding = "UTF-8")
}

for (script_final in c("01-importar-validar.R", "02-resumir.R", "03-graficar.R")) {
  message("Ejecutando ", script_final)
  source(file.path("scripts", "final", script_final),
         local = TRUE, encoding = "UTF-8")
}

# Registra el entorno que realmente se usó, sin inventar versiones.
versiones_final <- vapply(
  paquetes_final, function(p) as.character(packageVersion(p)), character(1)
)
writeLines(
  c("Análisis de DATOS SIMULADOS",
    paste("Archivo de entrada:", archivo_excel_final),
    paste(names(versiones_final), versiones_final, sep = " = "),
    "", capture.output(sessionInfo())),
  file.path(carpeta_resultados_final, "session-info.txt"), useBytes = TRUE
)
message("Listo: datos/procesados, resultados/final y figuras/final.")

