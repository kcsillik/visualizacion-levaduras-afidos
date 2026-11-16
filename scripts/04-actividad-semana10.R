# ACTIVIDAD SEMANAL 10: VALIDACIÓN Y DICCIONARIOS
# Proyecto: visualizacion-levaduras-afidos
# Autora del proyecto: Karolina Csillik Concha
# Datos simulados del curso. Hoja E1_recuentos.
# Repositorio: https://github.com/kcsillik/visualizacion-levaduras-afidos
#
# CÓMO EJECUTAR
# 1. Guardar este archivo dentro de la carpeta scripts/ del proyecto.
# 2. Abrir visualizacion-levaduras-afidos.Rproj en RStudio.
# 3. Abrir este archivo y pulsar Source para ejecutar todo el script.
# 4. Revisar el diccionario y los resultados impresos en Console.

# 1. PREPARAR LOS PAQUETES ----------------------------------------------
# Se instalan únicamente si todavía no están disponibles.
if (!requireNamespace("readxl", quietly = TRUE)) {
  install.packages("readxl", repos = "https://cloud.r-project.org")
}
if (!requireNamespace("tibble", quietly = TRUE)) {
  install.packages("tibble", repos = "https://cloud.r-project.org")
}

library(readxl)
library(tibble)

# 2. IMPORTAR LOS DATOS -------------------------------------------------
ruta_s10 <- file.path("datos", "datos-simulados-levaduras-afidos.xlsx")

if (!file.exists(ruta_s10)) {
  stop(
    "No encuentro el Excel. Abre visualizacion-levaduras-afidos.Rproj ",
    "y comprueba que el archivo está dentro de la carpeta datos/.",
    call. = FALSE
  )
}

datos_s10 <- read_excel(ruta_s10, sheet = "E1_recuentos", na = "")

# 3. CREAR EL MINI DICCIONARIO CON TRIBBLE -------------------------------
# Son exactamente tres variables, con sus nombres originales del Excel.
# Para aprobar esta validación, las tres deben estar completas (sin NA).
diccionario_s10 <- tribble(
  ~variable, ~tipo, ~valores_esperados,
  "especie", "categórica",
  "Brevicoryne brassicae o Myzus persicae; sin NA",
  "dias_post_inoculacion", "numérica discreta",
  "14, 21 o 28 días; sin NA",
  "total_afidos", "numérica de conteo",
  "Números enteros finitos >= 0; sin NA"
)

# especie: nombre científico de la especie de áfido.
# dias_post_inoculacion: días transcurridos desde la inoculación.
# total_afidos: número total de áfidos por planta y fecha de evaluación.
# No se fija un máximo arbitrario para el número de áfidos.
# Cero significa ausencia observada de áfidos; NA significa dato faltante.

# 4. DEFINIR LA FUNCIÓN DE VALIDACIÓN -----------------------------------
validar_datos_s10 <- function(datos) {
  requeridas <- c("especie", "dias_post_inoculacion", "total_afidos")

  # Estos controles evitan aprobar por error una tabla vacía o incompleta.
  if (!is.data.frame(datos)) {
    stop("La función necesita una tabla de datos.", call. = FALSE)
  }
  if (!all(requeridas %in% names(datos))) {
    stop("Faltan columnas del mini diccionario en la tabla.", call. = FALSE)
  }
  if (nrow(datos) == 0L) {
    stop("La tabla no contiene filas para validar.", call. = FALSE)
  }

  especie_ok <-
    (is.character(datos$especie) || is.factor(datos$especie)) &&
    !anyNA(datos$especie) &&
    all(datos$especie %in% c("Brevicoryne brassicae", "Myzus persicae"))

  dias_ok <-
    is.numeric(datos$dias_post_inoculacion) &&
    !anyNA(datos$dias_post_inoculacion) &&
    all(datos$dias_post_inoculacion %in% c(14, 21, 28))

  total_ok <-
    is.numeric(datos$total_afidos) &&
    !anyNA(datos$total_afidos) &&
    all(
      is.finite(datos$total_afidos) &
        datos$total_afidos >= 0 &
        datos$total_afidos == floor(datos$total_afidos)
    )

  tibble(
    variable = requeridas,
    valida = c(especie_ok, dias_ok, total_ok)
  )
}

# is.numeric() admite conteos almacenados como integer o double.
# is.finite() excluye valores infinitos.
# x == floor(x) comprueba que el conteo no tenga parte decimal.
# La función informa el cumplimiento; no corrige ni reemplaza datos.

# 5. APLICAR LA FUNCIÓN Y MOSTRAR LA EVIDENCIA ---------------------------
resultado_s10 <- validar_datos_s10(datos_s10)
validacion_global_s10 <- all(resultado_s10$valida)

cat("\nACTIVIDAD SEMANAL 10: VALIDACIÓN Y DICCIONARIOS\n")
cat("Datos simulados del curso. Hoja E1_recuentos.\n")
cat("Registros revisados:", nrow(datos_s10), "\n")

cat("\nMINI DICCIONARIO\n")
print(diccionario_s10, n = Inf, width = Inf)

cat("\nRESULTADO POR VARIABLE\n")
print(resultado_s10, n = Inf, width = Inf)

cat("\n¿LAS TRES VARIABLES CUMPLEN LAS REGLAS?\n")
print(validacion_global_s10)

if (validacion_global_s10) {
  cat("Las tres variables cumplen las reglas del mini diccionario.\n")
} else {
  cat("Revisa las variables con FALSE antes de continuar.\n")
}

# ALCANCE
# Se comprueban los valores registrados en estas tres variables.
# Esta validación no comprueba que estén presentes todas las fechas o
# combinaciones del diseño experimental, ni valida las demás columnas.
# Los 540 registros de la versión revisada corresponden a mediciones
# repetidas sobre 180 plantas, no a 540 plantas independientes.
#
# Documentación de tribble():
# https://tibble.tidyverse.org/reference/tribble.html
