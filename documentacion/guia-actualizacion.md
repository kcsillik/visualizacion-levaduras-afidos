# Guía para revisar y actualizar el repositorio

Esta actualización contiene una página final con datos simulados, sus códigos de R y los archivos necesarios para reproducirla. Conserva los datos y las actividades anteriores.

El paquete descargable contiene los archivos nuevos y los modificados para incorporarlos al repositorio existente. Los archivos antiguos que no cambiaron permanecen en tu proyecto y en GitHub; no es necesario volver a subirlos.

## 1 Abrir y revisar el informe

Descomprime el paquete. Entra en la carpeta `docs` y abre `index.html` con Safari o Chrome. El HTML contiene las imágenes y puede leerse sin instalar paquetes.

Revisa las tres secciones de hallazgos. Todos los resultados pertenecen a una simulación. La versión está preparada para tu revisión antes de la entrega.

## 2 Copiar los archivos a tu proyecto de RStudio

Si ya tienes la carpeta del repositorio en tu Mac, guarda primero cualquier cambio que aún no hayas subido. Después, copia el contenido del paquete **dentro de la carpeta donde está** `visualizacion-levaduras-afidos.Rproj`.

No pegues la carpeta completa del paquete dentro de otra carpeta del mismo nombre. Al terminar, `index.qmd`, `_quarto.yml`, `README.md` y el archivo `.Rproj` deben quedar uno al lado del otro. Las carpetas nuevas se combinan con las existentes. No borres tu proyecto anterior ni su historial Git.

El README principal y los README de `datos` y `figuras` están actualizados. Si tienes cambios locales más nuevos en esos archivos, revísalos antes de reemplazarlos.

## 3 Abrir el proyecto correcto

Haz doble clic en `visualizacion-levaduras-afidos.Rproj`. Esto abre RStudio en la carpeta correcta. En la pestaña Files deberías ver `datos`, `scripts`, `figuras`, `resultados`, `documentacion` y `docs`.

## 4 Preparar los paquetes una vez

En la pestaña **Console**, copia esta línea y pulsa Return:

```r
source("scripts/00-instalar-paquetes.R")
```

Espera a que vuelva a aparecer el símbolo `>`. Este paso instala solo los paquetes que falten. Quarto es una aplicación aparte; si Render no está disponible, revisa su [instalación oficial](https://quarto.org/docs/get-started/).

## 5 Ejecutar el análisis

En **Console**, ejecuta:

```r
source("scripts/00-ejecutar-final.R", encoding = "UTF-8")
```

El programa lee el Excel nuevo, revisa los datos, calcula las tablas y guarda cinco imágenes. Al terminar debe aparecer:

```text
Listo: datos/procesados, resultados/final y figuras/final.
```

Si aparece un error rojo, no sigas como si hubiera terminado: revisa el mensaje y la ruta. Los controles se guardan en `resultados/final/validacion-simulado.csv`.

## 6 Crear la página

Abre `index.qmd` desde Files y pulsa **Render** en la parte superior. Se volverá a ejecutar el análisis y se abrirá la página. El archivo final queda en `docs/index.html`.

También puedes abrir la pestaña **Terminal** y escribir:

```bash
quarto render
```

Ese comando va en Terminal. Las líneas que empiezan con `source(...)` van en Console.

## 7 Subir los cambios con RStudio

En la pestaña **Git**, revisa los archivos modificados y nuevos. Marca las casillas de los archivos del proyecto que quieres subir. Las carpetas de resultados, figuras y `docs` sí forman parte de esta entrega. No incluyas contraseñas, credenciales ni archivos personales ajenos al proyecto.

Pulsa **Commit**, escribe `Prepara informe final con datos simulados` y confirma el commit. Después pulsa **Pull** para incorporar posibles cambios del repositorio y **Push** para subir los tuyos. Si hay un conflicto, resuélvelo antes de continuar; no uses un push forzado.

El paquete no incluye una carpeta `.git`: se integra en tu repositorio existente y conserva su historial.

## 8 Alternativa desde la página de GitHub

Entra al repositorio con tu sesión iniciada. Usa **Add file → Upload files** y arrastra los archivos y las carpetas descomprimidos a la raíz del repositorio. No subas el ZIP como sustituto del contenido. Revisa la lista de archivos antes de confirmar el commit.

Si el navegador no permite arrastrar todas las carpetas correctamente, utiliza el procedimiento con RStudio. El proyecto debe quedar con `index.qmd` y `docs/` en la raíz, no dentro de una carpeta adicional del paquete.

## 9 Publicar la página narrativa

Una vez que los archivos estén en la rama `main`, entra a **Settings → Pages** del repositorio. En **Build and deployment**, selecciona:

| Ajuste | Valor |
|:--|:--|
| Source | Deploy from a branch |
| Branch | main |
| Folder | /docs |

Pulsa **Save** y espera la confirmación de publicación. Abre el enlace que muestre GitHub y comprueba que aparezcan las tres secciones y las cinco figuras, incluida la figura desplegable del primer ensayo. Guarda ese enlace para entregar la página al curso.

Cuando cambies datos o código, vuelve a pulsar Render y sube también el HTML actualizado. GitHub Pages publica la salida guardada; no ejecuta R automáticamente en esta configuración.

## 10 Antes de entregar

Revisa la declaración de uso de IA y confirma que describa lo que hiciste. Debes poder explicar el significado de cada punto, caja, línea y tabla. Revisa también en la plataforma del curso que tengas al menos diez actividades semanales exitosas, requisito que no se verifica desde GitHub.

La rúbrica no indica expresamente si acepta bases simuladas. Si no lo habías acordado, confirma ese punto con el equipo docente. No cambies la etiqueta de simulación para presentar las observaciones como reales.

## Fuentes para los pasos de publicación

- [Quarto con R y botón Render](https://quarto.org/docs/computations/r.html).
- [Quarto y GitHub Pages, publicación desde docs](https://quarto.org/docs/publishing/github-pages.html).
- [Configuración oficial de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

