
<!-- README.es.md se genera desde README.es.Rmd. Edita ese archivo. -->

# graficasMX <a href="https://github.com/MiguelMarRios/graficasMX"><img src="man/figures/logo.png" align="right" height="139" alt="graficasMX" /></a>

[English](README.md) \| Español

Arma la gráfica con el ratón y quédate con el código de ggplot2.

`graficar()` abre un editor en el navegador con tu tabla cargada. Eliges
la gráfica, mueves lo que quieras y mandas el código a R. Los datos se
quedan en tu computadora.

![](man/figures/editor.png)

## Instalación

``` r
# install.packages("pak")
pak::pak("MiguelMarRios/graficasMX")
```

## Cómo se usa

``` r
library(graficasMX)

graficar(mi_tabla)      # abre el editor
ultimo_codigo()         # el código que mandaste
cerrar_graficas()       # cierra la conexión
```

Trae veinte tipos: barras, paletas, mancuernas, pendientes, líneas y
áreas, cambio de lugar, carrera de barras, dispersión, histograma,
crestas, enjambre, cajas y violines, pirámide, escala Likert,
coeficientes, mapa de calor, flujos, mapa de árbol, cien cuadritos y
rosca. Acepta ponderadores e intervalos de confianza.

También descarga la gráfica en PNG, SVG, PDF, GIF, MP4 o página
interactiva. Con `copiar_creador("editor.html")` te llevas el editor en
un solo archivo que funciona sin R y sin internet.

## Qué no pasa al código de R

Las notas y flechas, los textos movidos a mano y los espacios finos se
quedan en el editor. La carrera de barras usa `gganimate`.

## Licencias

El paquete es AGPL-3. El editor incluye d3 (ISC), gifenc, mp4-muxer y
webm-muxer (MIT) y tipografías con licencia SIL Open Font License.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado, con la licencia [AGPL-3](LICENSE.md): conserva el crédito del autor y, si distribuyes una herramienta hecha con este código o la ofreces por internet, publica su código con la misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a p42538@correo.uia.mx para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *graficasMX: Arma gráficas con el ratón y quédate con el código de ggplot2* (versión 0.2.3). https://github.com/MiguelMarRios/graficasMX

Cita también a la institución que produjo los datos.
