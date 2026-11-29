# Datos simulados del proyecto

## Fuente de la entrega final

`originales/datos-completos-simulados-2026.xlsx` es una copia exacta del archivo adjunto `DATOS_COMPLETOS_SIMULADOS_LEVADURAS_AFIDOS(1).xlsx`. Solo se modificaron el nombre y la ubicación. Contiene 26 hojas y los tres componentes del análisis final: E1, E2 y morfología.

SHA-256 de la fuente nueva:

```text
135d6bf93bfa601daf7f4fde0bd129d825dccf0770d23393268fe60cd9e7ef90
```

Todos los datos y las fechas son simulados. P1 = Brevicoryne brassicae; P2 = Myzus persicae; L0 = agua de la llave. L7 y L8 son las cepas seleccionadas en esta base, conservando sus códigos originales.

## Hojas utilizadas por el flujo final

| Hoja | Función |
|:--|:--|
| E1_largo y E1_ancho | Recuentos de 180 plantas en tres fechas y control de consistencia |
| E2_plantas | Diseño y denominador inicial de las seis cohortes |
| E2_diario | 60 historias diarias completas, con una fila terminal por individuo |
| E2_individuos | Fecundidad y duración de vida por individuo |
| Vida_edad | Contraste con la tabla de vida recalculada |
| Demografia_IC | Contraste con las estimaciones puntuales; IC importados identificados aparte |
| Morfologia | 90 plantas nuevas del factorial 3 × 3 |
| Seleccion | Cepas incluidas en los ensayos siguientes; regla documentada en la fuente |
| Diccionario | Definiciones, tipos, unidades, códigos y significado de NA |

Las demás hojas se conservan en el Excel como documentación y material complementario. Las variables latentes describen el generador y no se analizan como observaciones biológicas.

El diccionario completo se exporta a `procesados/diccionario-fuente-simulada.csv`. Su columna `archivo` conserva los nombres del paquete que originó el Excel; esos nombres son metadatos históricos, no rutas que los nuevos scripts intenten abrir. Los nombres actuales están enumerados en el README principal.

## Transformación y datos ausentes

El flujo lee las hojas con readxl y reconoce el texto `NA` y las celdas vacías como ausentes. Los CSV conservan las observaciones, los IDs y el origen simulado. Las fechas se exportan como fechas sin componente horario.

Los conteos y las mediciones principales están completos en esta fuente. Trece individuos mueren antes de adultos: conservan fecundidad cero y `NA` en tiempos de desarrollo no completados o en duración de vida adulta. No se imputan ni se eliminan esos individuos para calcular la fecundidad media.

No se unen plantas de E1, E2 y morfología como si fueran las mismas unidades. Las 330 plantas son independientes entre ensayos. Dentro de E1 y E2, las observaciones repetidas se vinculan por sus IDs.

## Fuente de las actividades anteriores

`datos-simulados-levaduras-afidos.xlsx` conserva la versión utilizada en las actividades semanales. Es una copia del archivo `Datos_simulados_levaduras_afidos_RStudio.xlsx`, sin cambios de contenido.

SHA-256 conservado:

```text
6d9925372492b838d6daa19352bb6d9beeff61c712251280f77474767e9dd2bb
```

Sus hojas y su estructura no son intercambiables con las de la fuente nueva. Los scripts anteriores se conservan con esta entrada. No se mezclan ambos E2 en un análisis conjunto.
