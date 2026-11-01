# ACTIVIDAD SEMANAL 9: GROUP BY, NEST Y MAP
# Proyecto: levaduras y afidos en repollo
# Autora del proyecto: Karolina Csillik Concha
# DATOS SIMULADOS DEL CURSO. No son resultados experimentales de tesis.
#
# COMO USAR ESTE ARCHIVO
# 1. Guardarlo en scripts/ dentro de la carpeta del proyecto.
# 2. Abrir primero visualizacion-levaduras-afidos.Rproj.
# 3. Abrir este script y ejecutarlo por secciones, de arriba hacia abajo.
#    En Mac: seleccionar el bloque y pulsar Command + Return, o Run.
# 4. La seccion 10 guarda una tabla y una figura nuevas de esta actividad.
#    No modifica el Excel de entrada ni los scripts anteriores.
#
# PREPARACION: ejecutar una vez en la consola si faltan estos paquetes:
# install.packages(c("readxl", "dplyr", "tidyr", "purrr", "ggplot2"))
#
# Objetivo: resumir los recuentos por fecha para cada combinacion de
# especie y tratamiento, reutilizando una sola funcion con map().
# Es un ejercicio descriptivo. No ajusta modelos ni prueba hipotesis.

# 2. CARGAR LOS PAQUETES --------------------------------------------------
library(readxl)
library(dplyr)
library(tidyr)
library(purrr)
library(ggplot2)

# 3. LEER Y REVISAR LOS DATOS ---------------------------------------------
ruta <- file.path("datos", "datos-simulados-levaduras-afidos.xlsx")

if (!file.exists(ruta)) {
  stop("No se encuentra el Excel. Abre el .Rproj de tu proyecto y comprueba la carpeta datos/.")
}

datos_s9 <- read_excel(ruta, sheet = "E1_recuentos", na = "")

columnas <- c(
  "id_planta", "especie", "tratamiento",
  "dias_post_inoculacion", "total_afidos"
)

if (!all(columnas %in% names(datos_s9))) {
  stop("Faltan columnas necesarias. Comprueba que elegiste la hoja E1_recuentos del Excel del curso.")
}

if (anyNA(datos_s9[columnas])) {
  stop("Hay valores ausentes en las columnas necesarias. Revisalos antes de continuar; no los cambies por cero.")
}

if (!is.numeric(datos_s9$total_afidos) ||
    !is.numeric(datos_s9$dias_post_inoculacion)) {
  stop("total_afidos y dias_post_inoculacion deben contener numeros, no texto.")
}

if (any(!is.finite(datos_s9$total_afidos)) ||
    any(datos_s9$total_afidos < 0) ||
    any(!is.finite(datos_s9$dias_post_inoculacion))) {
  stop("Hay valores numericos no validos en los recuentos o en los dias de evaluacion.")
}

if (anyDuplicated(datos_s9[c("id_planta", "dias_post_inoculacion")]) > 0L) {
  stop("Hay mas de un registro de una misma planta en una misma fecha. Revisa los duplicados antes de resumir.")
}

# Estos nombres ya identifican las especies: no se recodifica P1/P2.
glimpse(datos_s9)

# 4. DEFINIR LOS GRUPOS ---------------------------------------------------
# No mezclamos las especies ni los tratamientos.
grupos_s9 <- datos_s9 |>
  group_by(especie, tratamiento)

print(n_groups(grupos_s9))

# 5. GUARDAR UNA TABLA POR GRUPO CON NEST ---------------------------------
anidados_s9 <- grupos_s9 |>
  nest() |>
  ungroup()

print(anidados_s9, n = 18, width = Inf)

# Abrir la tabla del primer grupo. Se conservan sus registros originales.
print(anidados_s9$data[[1]])

# 6. ESCRIBIR UNA SOLA FUNCION --------------------------------------------
# La funcion recibe la tabla de UN grupo y resume sus fechas.
# "dia" es un nombre corto para dias_post_inoculacion.
resumir_recuentos <- function(tabla) {
  tabla |>
    group_by(dia = dias_post_inoculacion) |>
    summarise(
      n_plantas = n_distinct(id_planta),
      promedio = mean(total_afidos),
      de = sd(total_afidos),
      .groups = "drop"
    )
}

# Probar primero la funcion en un grupo.
print(resumir_recuentos(anidados_s9$data[[1]]))

# 7. REPETIR EL CALCULO EN TODOS LOS GRUPOS CON MAP ------------------------
resultados_s9 <- anidados_s9 |>
  mutate(resumen = map(data, resumir_recuentos))

print(
  select(resultados_s9, especie, tratamiento, resumen),
  n = 18,
  width = Inf
)

# 8. REUNIR LOS RESUMENES EN UNA TABLA ------------------------------------
tabla_s9 <- resultados_s9 |>
  select(especie, tratamiento, resumen) |>
  unnest(cols = resumen) |>
  arrange(especie, tratamiento, dia)

print(tabla_s9, n = 18, width = Inf)
print(nrow(tabla_s9))

# Para ver la tabla completa en el visor de RStudio, ejecutar:
# View(tabla_s9)

# 9. VISUALIZAR LOS RESULTADOS --------------------------------------------
# Las barras muestran +/- una desviacion estandar, no intervalos de confianza.
# Los puntos de distintas fechas corresponden a evaluaciones repetidas.
grafico_s9 <- ggplot(
  tabla_s9,
  aes(x = dia, y = promedio, colour = tratamiento, group = tratamiento)
) +
  geom_errorbar(
    aes(ymin = promedio - de, ymax = promedio + de),
    width = 0.4,
    alpha = 0.45
  ) +
  geom_line(linewidth = 0.7) +
  geom_point(size = 2) +
  facet_wrap(~ especie) +
  scale_x_continuous(breaks = c(14, 21, 28)) +
  labs(
    title = "Recuentos de áfidos: datos simulados",
    subtitle = "Promedio y desviación estándar por especie, tratamiento y fecha",
    x = "Días posteriores a la inoculación",
    y = "Áfidos por planta",
    colour = "Tratamiento"
  ) +
  theme_classic(base_size = 12) +
  theme(strip.text = element_text(face = "italic"))

print(grafico_s9)

# 10. GUARDAR LAS SALIDAS DE ESTA ACTIVIDAD --------------------------------
# Solo se escriben estos archivos de salida, no el Excel de entrada.
# Al repetir este paso se actualizan las salidas de la semana 9.
dir.create("resultados", showWarnings = FALSE)
dir.create("figuras", showWarnings = FALSE)

write.csv(
  tabla_s9,
  file = "resultados/semana9-resumen-afidos.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

ggsave(
  filename = "figuras/semana9-groupby-nest-map.png",
  plot = grafico_s9,
  width = 10,
  height = 6,
  units = "in",
  dpi = 300
)

message("Actividad finalizada: revisa la tabla, la figura y los archivos de salida.")

# RECORDATORIO PARA INTERPRETAR
# - n_plantas se calcula por fecha, no sumando las tres evaluaciones.
# - Las mismas plantas se evalúan repetidamente: no son nuevas replicas.
# - Se agrupan los bloques temporales en este resumen descriptivo.
# - No se estiman efectos de bloque ni diferencias estadisticas.
# - Los datos son simulados; no se concluye eficacia biologica real.
#
# Documentacion oficial de las funciones centrales:
# https://dplyr.tidyverse.org/reference/group_by.html
# https://tidyr.tidyverse.org/reference/nest.html
# https://purrr.tidyverse.org/reference/map.html
# https://dplyr.tidyverse.org/reference/summarise.html
