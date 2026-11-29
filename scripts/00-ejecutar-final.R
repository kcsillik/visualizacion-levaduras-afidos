# PREPARACIÓN DEL ANÁLISIS CON DATOS SIMULADOS
# Abre primero visualizacion-levaduras-afidos.Rproj en RStudio.
# Esta primera versión prepara paquetes, rutas y carpetas de salida.

# 1. Comprobar los paquetes necesarios.
paquetes_final <- c("readxl", "dplyr", "tidyr", "ggplot2")
faltan_final <- paquetes_final[
  !vapply(paquetes_final, requireNamespace, logical(1), quietly = TRUE)
]
if (length(faltan_final) > 0) {
  stop(
    "Faltan paquetes: ", paste(faltan_final, collapse = ", "),
    ". Ejecuta primero scripts/00-instalar-paquetes.R.", call. = FALSE
  )
}

# 2. Localizar el Excel original.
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

# 3. Preparar las carpetas donde se guardarán los resultados.
carpeta_procesados_final <- file.path("datos", "procesados")
carpeta_resultados_final <- file.path("resultados", "final")
carpeta_figuras_final <- file.path("figuras", "final")
for (carpeta in c(carpeta_procesados_final,
                  carpeta_resultados_final, carpeta_figuras_final)) {
  dir.create(carpeta, recursive = TRUE, showWarnings = FALSE)
}

# 4. Definir cómo guardaremos las tablas en CSV.
# NA significa ausente o no aplicable; se conserva al guardar.
guardar_csv_final <- function(tabla, archivo, carpeta = carpeta_resultados_final) {
  write.csv(tabla, file.path(carpeta, archivo), row.names = FALSE,
            na = "NA", fileEncoding = "UTF-8")
}

message("Preparación lista: Excel encontrado y carpetas disponibles.")
