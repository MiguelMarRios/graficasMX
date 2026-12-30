# graficasMX

[English](https://miguelmarrios.github.io/graficasMX/README.md) \|
Español

Arma la gráfica con el ratón y quédate con el código de ggplot2.

[`graficar()`](https://miguelmarrios.github.io/graficasMX/reference/graficar.md)
abre un editor en el navegador con tu tabla cargada. Eliges la gráfica,
mueves lo que quieras y mandas el código a R. Los datos se quedan en tu
computadora.

![](reference/figures/editor.png)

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

El paquete es MIT. El editor incluye d3 (ISC), gifenc, mp4-muxer y
webm-muxer (MIT) y tipografías con licencia SIL Open Font License.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)). Puedes
usarlo, adaptarlo y compartirlo, también en trabajo pagado, con la
licencia MIT, que obliga a conservar el aviso de autoría en cualquier
copia. Si lo usas en un artículo, informe, mapa, clase o nota, da el
crédito al autor:

> Martínez Ríos, M. Á. (2026). *graficasMX: Arma gráficas con el ratón y
> quédate con el código de ggplot2* (versión 0.2.2).
> <https://github.com/MiguelMarRios/graficasMX>

Cita también a la institución que produjo los datos.
