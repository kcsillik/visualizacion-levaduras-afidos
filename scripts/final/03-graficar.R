# 3. GRAFICAR LOS DATOS SIMULADOS
# Cinco figuras descriptivas. Cada imagen identifica la simulación.
# Colores constantes: L0 gris, L7 azul, L8 naranja.

colores_final <- c(L0 = "#6B7280", L1 = "#BAC2CB", L2 = "#BAC2CB",
  L3 = "#BAC2CB", L5 = "#BAC2CB", L6 = "#BAC2CB", L7 = "#0072B2",
  L8 = "#D55E00", L9 = "#BAC2CB")
etiquetas_especies_final <- c(
  P1 = "italic('Brevicoryne brassicae')",
  P2 = "italic('Myzus persicae')"
)
etiquetas_herbivoria_final <- c(
  P0 = "'Sin áfidos (P0)'",
  P1 = "atop(italic('Brevicoryne brassicae'), 'P1')",
  P2 = "atop(italic('Myzus persicae'), 'P2')"
)
rotulos_especies_final <- labeller(
  codigo_especie = as_labeller(etiquetas_especies_final, default = label_parsed)
)
tema_final <- theme_minimal(base_size = 12, base_family = "sans") +
  theme(plot.title = element_text(face = "bold", size = 16, color = "#1F2937"),
        plot.subtitle = element_text(size = 11, color = "#475569"),
        plot.caption = element_text(hjust = 0, size = 9, color = "#475569"),
        strip.text = element_text(size = 12),
        panel.grid.minor = element_blank(),
        legend.position = "bottom", legend.title = element_blank(),
        plot.margin = margin(12, 18, 12, 12))
guardar_figura_final <- function(grafico, nombre, ancho = 10, alto = 6) {
  ggsave(file.path(carpeta_figuras_final, nombre), grafico,
         width = ancho, height = alto, units = "in", dpi = 300, bg = "white")
}

# 1. Comparación del día 28 con el control de cada especie.
# Valores negativos significan más áfidos que en L0, no una reducción.
grafico_reduccion_e1 <- reduccion_dia28 |>
  mutate(tratamiento = factor(tratamiento, levels = rev(tratamientos_e1_final))) |>
  ggplot(aes(x = reduccion_pct, y = tratamiento, fill = tratamiento)) +
  geom_vline(xintercept = 0, color = "#64748B", linewidth = 0.4) +
  geom_col(width = 0.67, show.legend = FALSE) +
  geom_text(aes(label = paste0(format(round(reduccion_pct, 1), nsmall = 1), "%"),
                hjust = ifelse(reduccion_pct >= 0, -0.12, 1.12)), size = 3.4) +
  facet_wrap(~ codigo_especie, labeller = rotulos_especies_final, nrow = 1) +
  scale_fill_manual(values = colores_final) +
  scale_x_continuous(expand = expansion(mult = c(0.23, 0.23))) +
  labs(title = "Abundancia de áfidos respecto del control al día 28",
       subtitle = "DATOS SIMULADOS · 10 plantas por tratamiento y especie",
       x = "Reducción respecto de L0 (%)", y = "Tratamiento",
       caption = "100 × (1 − media del tratamiento / media de L0). Resumen descriptivo sin ajuste por bloque.\nL0: agua de la llave. P1: B. brassicae; P2: M. persicae.") + tema_final
guardar_figura_final(grafico_reduccion_e1, "e1-reduccion-dia28-simulado.png", 11, 6)

# 2. Medidas repetidas de las mismas plantas; se muestran las cepas seleccionadas.
grafico_evolucion_e1 <- resumen_e1 |>
  filter(tratamiento %in% tratamientos_e2_final) |>
  mutate(tratamiento = factor(tratamiento, levels = tratamientos_e2_final)) |>
  ggplot(aes(dia_evaluacion, media_total, color = tratamiento,
             shape = tratamiento, group = tratamiento)) +
  geom_line(linewidth = 0.85) +
  geom_errorbar(aes(ymin = media_total - desviacion_estandar,
                    ymax = media_total + desviacion_estandar), width = 0.35, linewidth = 0.5) +
  geom_point(size = 2.6) +
  facet_wrap(~ codigo_especie, labeller = rotulos_especies_final, nrow = 1) +
  scale_color_manual(values = colores_final) +
  scale_shape_manual(values = c(L0 = 16, L7 = 17, L8 = 15)) +
  scale_x_continuous(breaks = c(14, 21, 28)) +
  labs(title = "Evolución de la abundancia en las cepas seleccionadas",
       subtitle = "DATOS SIMULADOS · Media y desviación estándar; 10 plantas por curva",
       x = "Días después de la inoculación", y = "Áfidos por planta",
       caption = "Las mismas plantas se cuentan en tres fechas. N1 se estableció al día 1; edades de 13, 20 y 27 días.\nLa desviación estándar muestra dispersión entre plantas, no un intervalo de confianza.") + tema_final
guardar_figura_final(grafico_evolucion_e1, "e1-evolucion-simulado.png", 11, 6)

# 3. Cada punto es un individuo. Se conservan los ceros por muerte juvenil.
grafico_fecundidad_e2 <- e2_individuos |>
  mutate(tratamiento = factor(tratamiento, levels = tratamientos_e2_final)) |>
  ggplot(aes(tratamiento, fecundidad_total, fill = tratamiento, color = tratamiento)) +
  geom_boxplot(width = 0.55, alpha = 0.17, outlier.shape = NA, show.legend = FALSE) +
  geom_point(position = position_jitter(width = 0.09, height = 0, seed = 20261128),
             size = 2.2, alpha = 0.85, show.legend = FALSE) +
  facet_wrap(~ codigo_especie, labeller = rotulos_especies_final, nrow = 1) +
  scale_color_manual(values = colores_final) + scale_fill_manual(values = colores_final) +
  scale_y_continuous(expand = expansion(mult = c(0.03, 0.08))) +
  labs(title = "Fecundidad total del segundo ensayo de antibiosis",
       subtitle = "DATOS SIMULADOS · 10 individuos iniciales por tratamiento y especie",
       x = "Tratamiento", y = "Ninfas producidas por individuo inicial",
       caption = "Cada punto representa una planta con un individuo. Las crías se retiraron diariamente.\nLa caja muestra la mediana y el rango intercuartílico; los ceros se incluyen en el análisis.") + tema_final
guardar_figura_final(grafico_fecundidad_e2, "e2-fecundidad-simulado.png", 10, 6)

# 4. Proporción de la cohorte inicial todavía viva al inicio de cada edad.
grafico_supervivencia_e2 <- vida_recalculada |>
  mutate(tratamiento = factor(tratamiento, levels = tratamientos_e2_final)) |>
  ggplot(aes(edad_dias, lx, color = tratamiento, linetype = tratamiento)) +
  geom_step(linewidth = 0.9, direction = "hv") +
  facet_wrap(~ codigo_especie, labeller = rotulos_especies_final, nrow = 1) +
  scale_color_manual(values = colores_final) +
  scale_linetype_manual(values = c(L0 = "solid", L7 = "longdash", L8 = "dotted")) +
  scale_y_continuous(limits = c(0, 1), breaks = seq(0, 1, 0.25),
                     labels = function(x) paste0(round(100 * x), "%")) +
  labs(title = "Supervivencia desde la ninfa inicial",
       subtitle = "DATOS SIMULADOS · Cohortes completas sin censura",
       x = "Edad desde N1 (días)", y = "Supervivencia de la cohorte inicial (lx)",
       caption = "Denominador constante: 10 individuos iniciales por cohorte. Cada curva termina en su última muerte.\nLas filas terminales registran la muerte y no aportan un día adicional de vida.") + tema_final
guardar_figura_final(grafico_supervivencia_e2, "e2-supervivencia-simulado.png", 11, 6)

# 5. Dos variables morfológicas, comparadas dentro de cada condición biológica.
grafico_morfologia <- morfologia_larga |>
  filter(variable %in% c("area_foliar_cm2", "biomasa_fresca_aerea_g")) |>
  mutate(tratamiento = factor(tratamiento, levels = tratamientos_e2_final),
         herbivoria = factor(herbivoria, levels = c("P0", "P1", "P2")),
         variable = factor(variable, levels = c("area_foliar_cm2", "biomasa_fresca_aerea_g"))) |>
  ggplot(aes(tratamiento, valor, fill = tratamiento, color = tratamiento)) +
  geom_boxplot(width = 0.57, alpha = 0.17, outlier.shape = NA, show.legend = FALSE) +
  geom_point(position = position_jitter(width = 0.09, height = 0, seed = 20261128),
             size = 1.7, alpha = 0.8, show.legend = FALSE) +
  facet_grid(variable ~ herbivoria, scales = "free_y",
    labeller = labeller(
      herbivoria = as_labeller(etiquetas_herbivoria_final, default = label_parsed),
      variable = c(area_foliar_cm2 = "Área foliar total (cm²)",
                   biomasa_fresca_aerea_g = "Biomasa fresca aérea (g)"))) +
  scale_color_manual(values = colores_final) + scale_fill_manual(values = colores_final) +
  labs(title = "Morfología de las plantas según levadura y herbivoría",
       subtitle = "DATOS SIMULADOS · Ensayo independiente; 10 plantas por combinación",
       x = "Tratamiento", y = NULL,
       caption = "Cada punto es una planta. La caja muestra mediana y rango intercuartílico.\nÁrea total por planta y biomasa aérea fresca; las filas usan escalas distintas por sus unidades.") + tema_final
guardar_figura_final(grafico_morfologia, "morfologia-simulado.png", 12, 7)

