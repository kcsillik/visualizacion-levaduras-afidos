# Guía para actualizar el proyecto paso a paso

Este proyecto trabaja con datos simulados de levaduras, áfidos y repollos. La actualización se registra **con un archivo por commit**, de modo que el historial permita reconocer qué se incorporó o modificó en cada paso. El **README principal se actualiza al final**, cuando estén revisados el análisis, el informe y sus enlaces.

Esta guía describe cómo ejecutar y publicar el trabajo. La generación del HTML y la publicación en GitHub Pages se comprueban en los pasos correspondientes.

## 1. Abrir el proyecto y reconocer las dos pestañas

Abre `visualizacion-levaduras-afidos.Rproj` con RStudio. Guarda los cambios de los archivos que estés editando antes de ejecutarlos; en Mac, puedes usar **⌘ + S**.

| Pestaña de RStudio | Qué se ejecuta allí |
|:--|:--|
| **Console** | Código de R, por ejemplo `source(...)` y `getwd()`. |
| **Terminal** | Comandos de Git y Quarto, por ejemplo `git status` y `quarto render`. |

Para ejecutar una instrucción, presiona **Enter ↵**; en algunos teclados Mac la tecla se llama **Return**. Copia el contenido del bloque de código, sin agregar los símbolos que aparecen al comienzo de la línea de la consola o del terminal.

En **Console**, comprueba la carpeta de trabajo:

```r
getwd()
```

Debe ser la carpeta que contiene el archivo `.Rproj`. Las rutas del código, como `datos/originales/` y `scripts/`, se interpretan desde esa carpeta.

### Ejemplo de ubicación en el Mac de este proyecto

La copia de trabajo está en `$HOME/levaduras-github`. En **Terminal**, entra allí y comprueba que Git reconoce el repositorio:

```bash
cd "$HOME/levaduras-github"
```

```bash
git status --short
```

En otro equipo, usa la ubicación de su copia del repositorio. Los comandos siguientes utilizan rutas relativas y se ejecutan desde la carpeta del proyecto.

## 2. Preparar los paquetes y comprobar Quarto

La primera vez que prepares el proyecto, ejecuta en **Console**:

```r
source("scripts/00-instalar-paquetes.R", encoding = "UTF-8")
```

El script instala los paquetes que falten. Espera a que vuelva a aparecer el símbolo `>`.

Quarto es una aplicación independiente de los paquetes de R. Para comprobar su versión, usa **Terminal**:

```bash
quarto --version
```

En el Mac utilizado para esta actualización se confirmó Quarto **1.9.38**. En un equipo nuevo, la [guía oficial de instalación](https://quarto.org/docs/get-started/) explica cómo prepararlo.

## 3. Ejecutar el análisis completo

En **Console**, ejecuta:

```r
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

Este archivo prepara el entorno y ejecuta, en orden, la importación y validación, los resúmenes y los gráficos. Lee `datos/originales/datos-completos-simulados-2026.xlsx` y actualiza los CSV de trabajo, las tablas de resultados y las cinco figuras.

Al finalizar correctamente, debe aparecer:

```text
Listo: datos/procesados, resultados/final y figuras/final.
```

Los controles quedan en `resultados/final/validacion-simulado.csv`. Para consultar el resultado guardado, ejecuta en **Console**:

```r
validacion_guardada <- read.csv("resultados/final/validacion-simulado.csv")
data.frame(
  controles = nrow(validacion_guardada),
  aprobados = sum(validacion_guardada$cumple)
)
```

Con la base y los scripts de esta actualización, el resultado esperado es **49 controles y 49 aprobados**. Si la ejecución se interrumpe, revisa el mensaje antes de continuar con la publicación.

### Conservar el registro de la ejecución actual

El archivo `resultados/final/session-info.txt` se escribe al terminar el análisis y registra R, el sistema y las versiones de los paquetes utilizados. **Conserva el archivo generado por la ejecución actual en tu equipo; nunca lo reemplaces por una versión antigua recuperada del historial.**

## 4. Generar y revisar el informe

El informe se compone de `index.qmd`, `_quarto.yml` y `estilos.css`, ubicados junto al archivo `.Rproj`. Abre `index.qmd` en RStudio y pulsa **Render**. También puedes ejecutar desde **Terminal**:

```bash
quarto render
```

El informe vuelve a ejecutar el análisis desde el Excel e inserta los números del relato, las tablas y las figuras. La configuración dirige la salida a `docs/index.html`.

Cuando el render termine correctamente, abre **el HTML recién generado** y revísalo antes de crear su commit. En Mac puedes abrirlo desde Terminal:

```bash
open docs/index.html
```

En otro sistema, abre ese mismo archivo desde el explorador de archivos. Comprueba que se lean los tres hallazgos, las tablas y las cinco figuras; una figura está dentro del apartado desplegable del primer hallazgo. Revisa también los títulos, las etiquetas, las leyendas y la identificación visible de los datos simulados.

Render puede actualizar `session-info.txt` y otras salidas del análisis. En **Terminal**, consulta cuáles cambiaron:

```bash
git status --short
```

El HTML incorpora las cinco imágenes dentro del propio archivo. Los PNG originales se conservan en `figuras/final/`; las copias que Quarto pueda dejar en `docs/figuras/` están excluidas del versionado. Conserva también `docs/.nojekyll`, el archivo vacío que permite publicar el HTML generado sin procesarlo con Jekyll.

La revisión del HTML local y la revisión de la página publicada son pasos distintos: primero se comprueba el archivo generado y después se abre el enlace de GitHub Pages.

## 5. Crear un commit por archivo

Trabaja con los archivos que aparezcan como nuevos o modificados en `git status --short`. Para cada uno, revisa su contenido, agrégalo por su **ruta exacta** y crea un commit que explique ese cambio. Los ejemplos siguientes se aplican cuando el archivo indicado tenga cambios pendientes.

### Ejemplo: una modificación del relato

En **Terminal**, ejecuta estas instrucciones una por una:

```bash
git add -- index.qmd
```

```bash
git diff --cached --stat -- index.qmd
```

```bash
git commit --only -m "Actualiza el relato de los tres hallazgos" -- index.qmd
```

`git add` prepara ese archivo. `git commit --only` limita el commit a la ruta indicada. El mensaje debe describir lo que cambiaste realmente. Revisa que el resumen del commit indique **un archivo modificado** (`1 file changed`).

### Ejemplo: el HTML revisado

Después de generar y revisar el informe, registra su salida en un commit independiente:

```bash
git add -- docs/index.html
```

```bash
git commit --only -m "Guarda el informe HTML generado y revisado" -- docs/index.html
```

Si el render produjo otros recursos necesarios dentro de `docs/`, revisa cada archivo y repite el procedimiento con su nombre exacto. Aplica el mismo criterio a cada CSV, PNG, archivo de configuración y documento.

### Ejemplo: el registro de versiones actualizado

Si `resultados/final/session-info.txt` aparece modificado tras ejecutar o renderizar, revisa el cambio y consérvalo por separado:

```bash
git --no-pager diff -- resultados/final/session-info.txt
```

```bash
git add -- resultados/final/session-info.txt
```

```bash
git commit --only -m "Actualiza el registro de la ejecución del informe" -- resultados/final/session-info.txt
```

## 6. Enviar los commits a GitHub

Después de crear uno o varios commits individuales, ejecuta en **Terminal**:

```bash
git push origin main
```

Un `push` puede enviar varios commits y **cada uno conserva su entrada en el historial**. Abre el historial del [repositorio](https://github.com/kcsillik/visualizacion-levaduras-afidos) para comprobar los mensajes y los archivos de cada cambio.

Si el envío falla por una interrupción de conexión, el commit permanece guardado localmente. Cuando se recupere la conexión, reintenta el `push`.

## 7. Publicar y comprobar la página

Cuando el HTML revisado y sus recursos necesarios estén subidos, configura la publicación desde la carpeta `docs`. En GitHub, abre **Settings → Pages** y elige:

| Ajuste | Valor |
|:--|:--|
| Source | Deploy from a branch |
| Branch | main |
| Folder | /docs |

Guarda la configuración y recarga la página para comprobar que `main` y `/docs` permanecen seleccionados. Espera el resultado del despliegue en **Actions → pages build and deployment**. Después, abre el [informe publicado](https://kcsillik.github.io/visualizacion-levaduras-afidos/) y comprueba allí los tres hallazgos, las tablas, las cinco figuras y el apartado desplegable. Usa ese enlace para la entrega y para el README final. La dirección principal del sitio debe abrir «Levaduras, pulgones y repollos».

En este método, R y Quarto se ejecutan en tu equipo, y GitHub Pages publica los archivos resultantes. Cada actualización del informe requiere volver a renderizar, revisar y subir los archivos que hayan cambiado. El procedimiento está documentado en las [instrucciones de Quarto para publicar desde `docs`](https://quarto.org/docs/publishing/github-pages.html) y en la [configuración oficial de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

## 8. Terminar la documentación y actualizar el README principal

Completa primero la documentación de los datos, las figuras, el código y las decisiones del análisis. Registra cada archivo modificado con su propio commit.

**El último archivo que se actualiza en esta secuencia es `README.md`, ubicado en la raíz del proyecto.** Debe describir lo que efectivamente contiene el repositorio, el origen simulado de los datos, el orden de ejecución y los enlaces comprobados al informe y a los archivos principales.

Después de revisar su contenido, ejecuta en **Terminal**:

```bash
git add -- README.md
```

```bash
git commit --only -m "Actualiza la presentación y guía del proyecto" -- README.md
```

```bash
git push origin main
```

Comprueba el README publicado y abre sus enlaces. Revisa también que la declaración de uso de IA describa el trabajo realizado y que puedas explicar las decisiones del análisis. Las actividades semanales del curso se comprueban por separado en la plataforma de la asignatura.

## Referencias

- [Quarto con R y RStudio](https://quarto.org/docs/computations/r.html).
- [Quarto: publicación en GitHub Pages](https://quarto.org/docs/publishing/github-pages.html).
- [GitHub: configurar la fuente de publicación](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).
- [Git: selección de rutas para un commit](https://git-scm.com/docs/git-commit).
