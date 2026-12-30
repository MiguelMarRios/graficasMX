
<!-- README.md se genera desde README.Rmd. Edita ese archivo. -->

# graficasMX <a href="https://github.com/MiguelMarRios/graficasMX"><img src="man/figures/logo.png" align="right" height="139" alt="graficasMX" /></a>

English \| [Español](README.es.md)

<!-- badges: start -->

[![R-CMD-check](https://github.com/MiguelMarRios/graficasMX/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MiguelMarRios/graficasMX/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Build a chart with the mouse, keep the ggplot2 code.

`graficar()` opens an editor in your browser with your table loaded.
Pick a chart, move things around, and send the code back to R. Your data
stay on your computer.

![](man/figures/editor.png)

## Installation

``` r
# install.packages("pak")
pak::pak("MiguelMarRios/graficasMX")
```

## How it works

``` r
library(graficasMX)

graficar(my_table)      # opens the editor
ultimo_codigo()         # the code you sent back
cerrar_graficas()       # closes the connection
```

There are twenty chart types: bars, lollipops, dumbbells, slopes, lines
and areas, bump charts, bar chart races, scatter plots, histograms,
ridgelines, beeswarms, boxplots and violins, population pyramids, Likert
scales, coefficients, heatmaps, flows, treemaps, waffles and donuts.
Survey weights and confidence intervals are supported.

You can also download the chart as PNG, SVG, PDF, GIF, MP4 or an
interactive web page. `copiar_creador("editor.html")` gives you the
editor as a single file that works without R or internet.

The interface is in Spanish.

## What the R code does not include

Notes and arrows, hand-placed titles and small spacing details stay in
the editor. The bar chart race uses `gganimate`.

## Licences

The package is MIT. The editor includes d3 (ISC), gifenc, mp4-muxer and
webm-muxer (MIT), and fonts under the SIL Open Font License.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)). It is free to use, adapt and share, also in paid work, under the MIT licence, which requires keeping the author’s copyright notice in any copy. If you use it in an article, report, map, class or news story, please credit it:

> Martínez Ríos, M. Á. (2026). *graficasMX: Arma gráficas con el ratón y quédate con el código de ggplot2* (version 0.2.2). https://github.com/MiguelMarRios/graficasMX

Cite the institution that produced the data too.
