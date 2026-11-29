# 1. IMPORTAR Y REVISAR EL EXCEL — DATOS SIMULADOS
# Este archivo forma parte de scripts/00-ejecutar-final.R.
# La fuente original queda intacta. Cada fila diaria NO es una réplica nueva.

hojas_necesarias_final <- c(
  "E1_largo", "E1_ancho", "E2_plantas", "E2_diario", "E2_individuos",
  "Vida_edad", "Demografia_IC", "Morfologia", "Seleccion", "Diccionario"
)
faltan_hojas_final <- setdiff(hojas_necesarias_final, excel_sheets(archivo_excel_final))
if (length(faltan_hojas_final) > 0) {
  stop("Faltan hojas del Excel: ", paste(faltan_hojas_final, collapse = ", "))
}

leer_hoja_final <- function(hoja) {
  tabla <- read_excel(archivo_excel_final, sheet = hoja, na = c("", "NA"))
  # readxl puede importar fechas con hora; aquí usamos solamente el día.
  columnas_fecha <- grep("^fecha_", names(tabla), value = TRUE)
  for (columna in columnas_fecha) tabla[[columna]] <- as.Date(tabla[[columna]])
  tabla
}

e1 <- leer_hoja_final("E1_largo")
e1_ancho <- leer_hoja_final("E1_ancho")
e2_plantas <- leer_hoja_final("E2_plantas")
e2_diario <- leer_hoja_final("E2_diario") |>
  arrange(id_individuo, edad_dias)
e2_individuos <- leer_hoja_final("E2_individuos")
vida_excel <- leer_hoja_final("Vida_edad")
demografia_excel <- leer_hoja_final("Demografia_IC")
morfologia <- leer_hoja_final("Morfologia")
seleccion <- leer_hoja_final("Seleccion")
diccionario <- leer_hoja_final("Diccionario")

especies_final <- c(P1 = "Brevicoryne brassicae", P2 = "Myzus persicae")
tratamientos_e1_final <- c("L0", "L1", "L2", "L3", "L5", "L6", "L7", "L8", "L9")
tratamientos_e2_final <- c("L0", "L7", "L8")

# Cada control queda registrado. Si falla alguno, el análisis se detiene.
validacion_final <- data.frame(
  control = character(), cumple = logical(), detalle = character(),
  es_simulado = logical(), origen_dato = character()
)
registrar_control_final <- function(nombre, resultado, detalle = "") {
  validacion_final <<- bind_rows(
    validacion_final,
    data.frame(control = nombre, cumple = isTRUE(resultado), detalle = detalle,
               es_simulado = TRUE, origen_dato = "simulado_didactico")
  )
}
revisar_columnas_final <- function(tabla, requeridas, nombre) {
  faltantes <- setdiff(requeridas, names(tabla))
  if (length(faltantes) > 0) {
    stop("En ", nombre, " faltan columnas: ", paste(faltantes, collapse = ", "))
  }
}
revisar_columnas_final(e1, c("id_planta", "codigo_especie", "especie",
  "tratamiento", "bloque_temporal", "dia_evaluacion", "total_afidos",
  "edad_desde_n1_dias", "es_simulado"), "E1_largo")
revisar_columnas_final(e2_diario, c("id_individuo", "codigo_especie", "especie",
  "tratamiento", "edad_dias", "vivo_inicio", "ninfas_producidas", "estadio",
  "evento_muerte", "fecundidad_acumulada", "tipo_fila", "es_simulado"), "E2_diario")
revisar_columnas_final(e2_individuos, c("id_individuo", "codigo_especie",
  "tratamiento", "sobrevivio_adulto", "fecundidad_total", "longevidad_total_dias",
  "longevidad_adulta_dias", "desarrollo_preadulto_dias", "censurado"), "E2_individuos")
revisar_columnas_final(morfologia, c("id_planta", "tratamiento", "herbivoria",
  "especie_herbivoro", "altura_cm", "numero_hojas", "area_foliar_cm2",
  "biomasa_fresca_aerea_g", "es_simulado"), "Morfologia")

tablas_biologicas_final <- list(e1 = e1, e1_ancho = e1_ancho,
  e2_plantas = e2_plantas, e2_diario = e2_diario,
  e2_individuos = e2_individuos, vida_excel = vida_excel,
  demografia_excel = demografia_excel, morfologia = morfologia,
  seleccion = seleccion)
for (nombre in names(tablas_biologicas_final)) {
  tabla <- tablas_biologicas_final[[nombre]]
  registrar_control_final(paste0(nombre, "_identificado_simulado"),
                          all(tabla$es_simulado == TRUE))
  if (all(c("codigo_especie", "especie") %in% names(tabla))) {
    registrar_control_final(paste0(nombre, "_especies"),
      all(tabla$especie == unname(especies_final[tabla$codigo_especie])),
      "P1 = Brevicoryne brassicae; P2 = Myzus persicae")
  }
}

# E1: 180 plantas seguidas tres veces; 540 registros no son 540 plantas.
registrar_control_final("E1_180_plantas_540_registros",
  nrow(e1) == 540 && n_distinct(e1$id_planta) == 180 && nrow(e1_ancho) == 180)
registrar_control_final("E1_ids_unicos_en_ancho", anyDuplicated(e1_ancho$id_planta) == 0)
registrar_control_final("E1_planta_fecha_unica",
  anyDuplicated(e1[c("id_planta", "dia_evaluacion")]) == 0)
registrar_control_final("E1_tratamientos",
  setequal(e1$tratamiento, tratamientos_e1_final))
e1_por_planta_final <- e1 |>
  group_by(id_planta) |>
  summarise(tres_fechas = setequal(dia_evaluacion, c(14, 21, 28)),
            especie_unica = n_distinct(codigo_especie) == 1,
            tratamiento_unico = n_distinct(tratamiento) == 1, .groups = "drop")
registrar_control_final("E1_fechas_y_asignacion_constantes",
  all(e1_por_planta_final$tres_fechas & e1_por_planta_final$especie_unica &
        e1_por_planta_final$tratamiento_unico))
registrar_control_final("E1_2_plantas_por_bloque_especie_tratamiento",
  all(count(e1_ancho, bloque_temporal, codigo_especie, tratamiento)$n == 2) &&
    n_distinct(e1_ancho$bloque_temporal) == 5)
registrar_control_final("E1_conteos_enteros_no_negativos",
  all(!is.na(e1$total_afidos) & e1$total_afidos >= 0 & e1$total_afidos %% 1 == 0))
registrar_control_final("E1_control_agua_de_la_llave",
  all(e1$descripcion_control[e1$tratamiento == "L0"] == "agua_de_la_llave"))
registrar_control_final("E1_origen_del_tiempo",
  all(e1$edad_desde_n1_dias == e1$dia_evaluacion - 1),
  "14, 21, 28 días postinoculación; 13, 20, 27 días desde N1")
ancho_comparable_final <- e1_ancho |>
  select(id_planta, total_d14, total_d21, total_d28) |>
  pivot_longer(starts_with("total_d"), names_to = "dia_nombre", values_to = "total_ancho") |>
  mutate(dia_evaluacion = as.numeric(sub("total_d", "", dia_nombre))) |>
  left_join(select(e1, id_planta, dia_evaluacion, total_afidos),
            by = c("id_planta", "dia_evaluacion"))
registrar_control_final("E1_ancho_largo_coinciden",
  all(ancho_comparable_final$total_ancho == ancho_comparable_final$total_afidos))

# E2: una ninfa por planta y una sola historia completa por individuo.
registrar_control_final("E2_60_individuos",
  nrow(e2_individuos) == 60 && nrow(e2_plantas) == 60 &&
    n_distinct(e2_diario$id_individuo) == 60 &&
    anyDuplicated(e2_individuos$id_individuo) == 0)
registrar_control_final("E2_identidades_coinciden",
  setequal(e2_plantas$id_individuo, e2_individuos$id_individuo) &&
    setequal(e2_plantas$id_individuo, e2_diario$id_individuo))
registrar_control_final("E2_10_individuos_por_combinacion",
  all(count(e2_individuos, codigo_especie, tratamiento)$n == 10) &&
    nrow(count(e2_individuos, codigo_especie, tratamiento)) == 6)
registrar_control_final("E2_2_individuos_por_bloque_combinacion",
  all(count(e2_plantas, bloque_temporal, codigo_especie, tratamiento)$n == 2) &&
    n_distinct(e2_plantas$bloque_temporal) == 5)
registrar_control_final("E2_individuo_edad_unica",
  anyDuplicated(e2_diario[c("id_individuo", "edad_dias")]) == 0)
registrar_control_final("E2_sin_censura_en_esta_base", all(e2_individuos$censurado == 0))
registrar_control_final("E2_conteos_no_negativos",
  all(e2_diario$ninfas_producidas >= 0 & e2_diario$ninfas_producidas %% 1 == 0))
registrar_control_final("E2_solo_adultos_vivos_reproducen",
  all(e2_diario$ninfas_producidas[
    e2_diario$estadio != "adulto" | e2_diario$vivo_inicio == 0] == 0))
historia_revisada_final <- e2_diario |>
  group_by(id_individuo) |>
  summarise(
    fecundidad_diario = sum(ninfas_producidas),
    intervalos_vivos = sum(vivo_inicio),
    edad_final = max(edad_dias),
    una_muerte = sum(evento_muerte) == 1 && last(evento_muerte) == 1,
    fechas_consecutivas = first(edad_dias) == 0 && all(diff(edad_dias) == 1),
    acumulada_correcta = all(fecundidad_acumulada == cumsum(ninfas_producidas)),
    adulto_diario = as.integer(any(estadio == "adulto")), .groups = "drop"
  ) |>
  left_join(select(e2_individuos, id_individuo, fecundidad_total,
                   longevidad_total_dias, sobrevivio_adulto), by = "id_individuo")
registrar_control_final("E2_fecundidad_individual_coincide",
  all(historia_revisada_final$fecundidad_diario == historia_revisada_final$fecundidad_total))
registrar_control_final("E2_longevidad_y_terminal_coinciden",
  all(historia_revisada_final$intervalos_vivos == historia_revisada_final$longevidad_total_dias &
        historia_revisada_final$edad_final == historia_revisada_final$longevidad_total_dias))
registrar_control_final("E2_historias_completas",
  all(historia_revisada_final$una_muerte & historia_revisada_final$fechas_consecutivas &
        historia_revisada_final$acumulada_correcta &
        historia_revisada_final$adulto_diario == historia_revisada_final$sobrevivio_adulto))
registrar_control_final("E2_NA_juveniles_son_estructurales",
  all(is.na(e2_individuos$desarrollo_preadulto_dias) == (e2_individuos$sobrevivio_adulto == 0)) &&
    all(is.na(e2_individuos$longevidad_adulta_dias) == (e2_individuos$sobrevivio_adulto == 0)),
  "Una muerte juvenil no tiene duración preadulta completa ni vida adulta; conservar NA")
registrar_control_final("E2_juveniles_muertos_fecundidad_cero",
  all(e2_individuos$fecundidad_total[e2_individuos$sobrevivio_adulto == 0] == 0))

# El par seleccionado viene de la hoja Seleccion del Excel: L8 y L7.
# Es una regla descriptiva de la simulación, no un resultado de la tesis real.
cepas_seleccionadas_final <- seleccion$tratamiento[seleccion$seleccionada]
registrar_control_final("Seleccion_L8_L7",
  setequal(cepas_seleccionadas_final, c("L8", "L7")))
registrar_control_final("Seleccion_coincide_E2_y_morfologia",
  setequal(e2_individuos$tratamiento, c("L0", cepas_seleccionadas_final)) &&
    setequal(morfologia$tratamiento, c("L0", cepas_seleccionadas_final)))

# Morfología: ensayo independiente, 3 tratamientos por 3 condiciones biológicas.
registrar_control_final("Morfologia_90_plantas_independientes",
  nrow(morfologia) == 90 && n_distinct(morfologia$id_planta) == 90)
registrar_control_final("Morfologia_10_plantas_por_combinacion",
  all(count(morfologia, tratamiento, herbivoria)$n == 10) &&
    nrow(count(morfologia, tratamiento, herbivoria)) == 9)
mapa_herbivoria_final <- c(P0 = "sin_afidos", especies_final)
registrar_control_final("Morfologia_especies",
  all(morfologia$especie_herbivoro == unname(mapa_herbivoria_final[morfologia$herbivoria])))
variables_morfologia_final <- c("altura_cm", "numero_hojas", "area_foliar_cm2", "biomasa_fresca_aerea_g")
registrar_control_final("Morfologia_medidas_positivas_completas",
  all(as.matrix(morfologia[variables_morfologia_final]) > 0))
registrar_control_final("Morfologia_hojas_enteras", all(morfologia$numero_hojas %% 1 == 0))
registrar_control_final("330_unidades_sin_mezclar_ensayos",
  n_distinct(c(e1_ancho$id_planta, e2_plantas$id_planta, morfologia$id_planta)) == 330)

guardar_csv_final(validacion_final, "validacion-simulado.csv")
if (any(!validacion_final$cumple)) {
  stop("Falló la validación: ", paste(validacion_final$control[!validacion_final$cumple], collapse = ", "),
       ". Revisa resultados/final/validacion-simulado.csv.")
}

guardar_csv_final(e1, "e1-largo-simulado.csv", carpeta_procesados_final)
guardar_csv_final(e2_plantas, "e2-plantas-simulado.csv", carpeta_procesados_final)
guardar_csv_final(e2_diario, "e2-diario-simulado.csv", carpeta_procesados_final)
guardar_csv_final(e2_individuos, "e2-individuos-simulado.csv", carpeta_procesados_final)
guardar_csv_final(morfologia, "morfologia-simulado.csv", carpeta_procesados_final)
guardar_csv_final(diccionario, "diccionario-fuente-simulada.csv", carpeta_procesados_final)
guardar_csv_final(seleccion, "seleccion-importada-simulado.csv")
guardar_csv_final(demografia_excel, "demografia-ic-importados-simulado.csv")
message("Importación validada: 330 plantas; todos los datos son simulados.")

