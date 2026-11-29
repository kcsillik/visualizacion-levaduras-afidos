# 2. RESUMIR LOS DATOS SIMULADOS
# Análisis descriptivo. No se calculan p-valores ni se atribuyen efectos reales.

resumen_e1 <- e1 |>
  group_by(codigo_especie, especie, tratamiento, dia_evaluacion) |>
  summarise(n_plantas = n_distinct(id_planta), media_total = mean(total_afidos),
            desviacion_estandar = sd(total_afidos), mediana = median(total_afidos),
            minimo = min(total_afidos), maximo = max(total_afidos), .groups = "drop")
control_e1_final <- resumen_e1 |>
  filter(tratamiento == "L0") |>
  select(codigo_especie, dia_evaluacion, media_control = media_total)
resumen_e1 <- resumen_e1 |>
  left_join(control_e1_final, by = c("codigo_especie", "dia_evaluacion")) |>
  mutate(error_estandar = desviacion_estandar / sqrt(n_plantas),
         reduccion_pct = if_else(media_control > 0, 100 * (1 - media_total / media_control), NA_real_),
         es_simulado = TRUE, origen_dato = "simulado_didactico")
reduccion_dia28 <- resumen_e1 |> filter(dia_evaluacion == 28)

# Se incluyen las muertes juveniles: su fecundidad total es cero.
# El desarrollo preadulto se resume solamente en quienes llegaron a adultos.
resumen_e2 <- e2_individuos |>
  group_by(codigo_especie, especie, tratamiento) |>
  summarise(n_individuos = n(), n_adultos = sum(sobrevivio_adulto),
            supervivencia_adulta_pct = 100 * mean(sobrevivio_adulto),
            fecundidad_media = mean(fecundidad_total),
            desviacion_fecundidad = sd(fecundidad_total),
            longevidad_media = mean(longevidad_total_dias),
            desviacion_longevidad = sd(longevidad_total_dias),
            desarrollo_preadulto_media = mean(desarrollo_preadulto_dias, na.rm = TRUE),
            .groups = "drop") |>
  mutate(es_simulado = TRUE, origen_dato = "simulado_didactico")

# El denominador n_inicial se obtiene UNA VEZ del diseño: 10 por cohorte.
# No usar n_distinct(id_individuo) por edad: tras morir, cada individuo deja
# de tener filas nuevas. Hacerlo reduciría el denominador y sesgaría lx.
n_inicial_final <- e2_plantas |>
  count(codigo_especie, tratamiento, name = "n_inicial")
vida_recalculada <- e2_diario |>
  group_by(codigo_especie, especie, tratamiento, edad_dias) |>
  summarise(n_vivos = sum(vivo_inicio),
            n_adultos = sum(vivo_inicio == 1 & estadio == "adulto"),
            crias_totales = sum(ninfas_producidas), .groups = "drop") |>
  left_join(n_inicial_final, by = c("codigo_especie", "tratamiento")) |>
  mutate(lx = n_vivos / n_inicial,
         mx_definido = n_vivos > 0,
         mx = if_else(mx_definido, crias_totales / n_vivos, 0),
         lxmx = crias_totales / n_inicial,
         tiempo_euler_dias = edad_dias + 1,
         es_simulado = TRUE, origen_dato = "simulado_didactico") |>
  arrange(codigo_especie, tratamiento, edad_dias)
# mx se codifica 0 después de la extinción para el cálculo, junto a
# mx_definido = FALSE. No confundirlo con fecundidad individual observada.

comparacion_vida_final <- vida_recalculada |>
  select(codigo_especie, tratamiento, edad_dias, lx, mx, lxmx) |>
  left_join(select(vida_excel, codigo_especie, tratamiento, edad_dias,
                   lx_excel = lx, mx_excel = mx, lxmx_excel = lxmx),
            by = c("codigo_especie", "tratamiento", "edad_dias"))
registrar_control_final("Vida_recalculada_coincide_Excel",
  nrow(vida_recalculada) == nrow(vida_excel) &&
    all(abs(comparacion_vida_final$lx - comparacion_vida_final$lx_excel) < 1e-10) &&
    all(abs(comparacion_vida_final$mx - comparacion_vida_final$mx_excel) < 1e-10) &&
    all(abs(comparacion_vida_final$lxmx - comparacion_vida_final$lxmx_excel) < 1e-10))

# Parámetros puntuales de la cohorte. Convención diaria explícita x + 1.
# El Excel conserva sus IC bootstrap; aquí se recalculan los puntos, no los IC.
calcular_demografia_final <- function(tabla) {
  R0 <- sum(tabla$lxmx)
  if (R0 <= 0) return(data.frame(R0 = R0, rm = NA_real_, lambda = NA_real_, T = NA_real_))
  ecuacion <- function(r) sum(exp(-r * tabla$tiempo_euler_dias) * tabla$lxmx) - 1
  rm <- uniroot(ecuacion, interval = c(-1, 2), tol = 1e-12)$root
  data.frame(R0 = R0, rm = rm, lambda = exp(rm),
             T = if (abs(rm) > 1e-10) log(R0) / rm else NA_real_)
}
demografia_recalculada <- vida_recalculada |>
  group_by(codigo_especie, especie, tratamiento) |>
  group_modify(~ calcular_demografia_final(.x)) |>
  ungroup() |>
  mutate(es_simulado = TRUE, origen_dato = "simulado_didactico")
comparacion_demografia_final <- demografia_recalculada |>
  pivot_longer(c(R0, rm, lambda, T), names_to = "parametro", values_to = "recalculado") |>
  left_join(select(demografia_excel, codigo_especie, tratamiento, parametro, estimacion),
            by = c("codigo_especie", "tratamiento", "parametro"))
registrar_control_final("Demografia_puntual_coincide_Excel",
  all(abs(comparacion_demografia_final$recalculado - comparacion_demografia_final$estimacion) < 1e-7))

morfologia_larga <- morfologia |>
  select(id_planta, tratamiento, herbivoria, especie_herbivoro,
         all_of(variables_morfologia_final)) |>
  pivot_longer(all_of(variables_morfologia_final), names_to = "variable", values_to = "valor") |>
  mutate(es_simulado = TRUE, origen_dato = "simulado_didactico")
resumen_morfologia <- morfologia_larga |>
  group_by(tratamiento, herbivoria, especie_herbivoro, variable) |>
  summarise(n_plantas = n_distinct(id_planta), media = mean(valor),
            desviacion_estandar = sd(valor), mediana = median(valor),
            minimo = min(valor), maximo = max(valor), .groups = "drop") |>
  mutate(es_simulado = TRUE, origen_dato = "simulado_didactico")

guardar_csv_final(validacion_final, "validacion-simulado.csv")
if (any(!validacion_final$cumple)) {
  stop("Los resúmenes no coinciden con el Excel. Revisa validacion-simulado.csv.")
}
guardar_csv_final(resumen_e1, "resumen-e1-simulado.csv")
guardar_csv_final(reduccion_dia28, "e1-reduccion-dia28-simulado.csv")
guardar_csv_final(resumen_e2, "resumen-e2-simulado.csv")
guardar_csv_final(vida_recalculada, "vida-recalculada-simulado.csv")
guardar_csv_final(demografia_recalculada, "demografia-recalculada-simulado.csv")
guardar_csv_final(resumen_morfologia, "resumen-morfologia-simulado.csv")
guardar_csv_final(morfologia_larga, "morfologia-larga-simulado.csv", carpeta_procesados_final)

