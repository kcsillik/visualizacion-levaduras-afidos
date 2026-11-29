# Figuras con datos simulados

`final/` contiene los cinco gráficos del informe narrativo. Se regeneran con `source("scripts/00-ejecutar-final.R", encoding = "UTF-8")`.

| Archivo | Qué muestra |
|:--|:--|
| e1-reduccion-dia28-simulado.png | Comparación descriptiva con L0 por tratamiento y especie |
| e1-evolucion-simulado.png | Medias y desviación estándar en tres evaluaciones de las mismas plantas |
| e2-fecundidad-simulado.png | Distribución individual de reproducción, incluidos los ceros |
| e2-supervivencia-simulado.png | Proporción viva respecto de los diez individuos iniciales por cohorte |
| morfologia-simulado.png | Área foliar y biomasa aérea final por tratamiento y herbivoría |

Los archivos se exportan en PNG a 300 dpi. L0 es gris, L7 azul y L8 naranja. Los nombres científicos se representan en cursiva. Las barras de desviación estándar muestran dispersión, no intervalos de confianza.

`eda-crecimiento-poblacional.png` corresponde a una actividad anterior y a la fuente antigua. No se sobrescribe desde el flujo final.
