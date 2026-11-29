# Revisión del proyecto según la rúbrica

Revisión preparada el 28 de noviembre de 2026 a partir de la **Rúbrica general de evaluación final**, el **Cuaderno completo** del curso, el Excel adjunto y el repositorio publicado en el commit `9c7d04253e8c5e91af8b41f4a37886c7ca98537b`.

## Diagnóstico del repositorio al inicio

La base estaba organizada y ya había preguntas exploratorias, cinco scripts y una figura. Faltaba convertir ese avance en una página narrativa con tres hallazgos, tablas y resultados visibles. La exploración y la comunicación suman el 60% de la rúbrica.

| Criterio | Peso | Evidencia inicial | Qué incorpora esta actualización |
|:--|--:|:--|:--|
| Orden de los datos | 20% | Carpetas y rutas relativas; el README solo enumeraba dos de los cinco scripts | Flujo final diferenciado, originales y procesados, documentación de ambas fuentes |
| Reproducibilidad | 20% | Scripts disponibles, sin una ejecución final unificada ni registro del ambiente | Script principal, validaciones, resúmenes, gráficos, fuente Quarto e instrucciones |
| Análisis exploratorio | 30% | Preguntas pertinentes, sin resultados numéricos desarrollados en el README | Tres preguntas respondidas con datos, variación y límites; morfología incorporada |
| Audiencia y visualización | 30% | Una imagen aislada, sin HTML ni notebook narrativo | Una página con tres hallazgos, tablas, cinco gráficos y lenguaje general |
| Declaración de IA | Sin peso separado | No encontrada en los archivos publicados | Sección explícita en README e informe, sin atribuir revisión personal aún no realizada |

La rúbrica exige una página o notebook único con tres hallazgos. Quarto y GitHub Pages son la solución utilizada aquí; no son los únicos programas admitidos. Tampoco exige ANOVA, GLMM, un video o una presentación de diapositivas.

## Diferencias que había que resolver

El Excel publicado tenía 17 hojas y el nuevo adjunto contiene 26. Cambian las hojas de entrada, los nombres de estadios y la representación de los valores ausentes. El nuevo E2 contiene otra cohorte y termina con una fila de muerte por individuo.

El cálculo antiguo del tamaño de cohorte contaba filas en cada edad. Ese método no sirve en el nuevo diario, porque el número de filas disminuye tras las muertes. El flujo final obtiene el denominador del diseño inicial y lo mantiene fijo.

El repositorio anterior conserva correctamente los códigos BB y MP. La actualización incorpora la correspondencia P1/P2 sin invertir las especies. La fuente nueva selecciona L8 y L7; no corresponde sustituirlas por L1/L2 a partir de un plan anterior.

## Aspectos que dependen de la revisión personal o de la entrega

- Revisar y ejecutar el proyecto en RStudio y explicar con palabras propias las decisiones y los gráficos. La ejecución técnica durante la preparación no sustituye ese aprendizaje.
- Subir los archivos al repositorio y comprobar la página publicada. La existencia de `docs/index.html` local no demuestra que GitHub Pages esté activado.
- Verificar las entregas semanales en la plataforma del curso. La rúbrica indica un mínimo de diez entregas exitosas; el repositorio por sí solo no certifica ese requisito.
- Mantener clara la naturaleza simulada del trabajo. La rúbrica no declara expresamente si admite o prohíbe usar una simulación como base del proyecto final. Si esto no estaba acordado con el equipo docente, corresponde confirmar su aceptación antes de la entrega definitiva.

No se asigna una nota estimada: el juicio corresponde al equipo docente y también depende de la comprensión y de los requisitos de entrega.

## Referencias internas de la revisión

La tabla de ponderaciones procede de la sección **Rúbrica detallada**. La declaración y la comprensión del uso de IA se requieren en **Uso de IA generativa**. El mínimo de diez entregas aparece en la nota sobre exigencia del curso.

La organización de originales, procesados y scripts; el registro del ambiente; las preguntas exploratorias; las transformaciones; los diccionarios y las validaciones se relacionan con los capítulos **Reproducibilidad, buenas prácticas y GitHub**, **Concepto ambientes**, **Análisis exploratorio de datos**, **Pivot y joins**, **Diccionarios** y **Validación** del cuaderno.

