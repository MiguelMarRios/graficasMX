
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

The package is AGPL-3. The editor includes d3 (ISC), gifenc, mp4-muxer and
webm-muxer (MIT), and fonts under the SIL Open Font License.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the [AGPL-3](LICENSE.md): keep the author's credit, and if you distribute a tool built on this code, or offer it online, publish its source code under the same licence.
- **Closed products:** if you do not want to publish your code, write to p42538@correo.uia.mx for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them too.

If you use it in an article, report, map, class or news story, cite it as:

> Martínez Ríos, M. Á. (2026). *graficasMX: Arma gráficas con el ratón y quédate con el código de ggplot2* (version 0.2.3). https://github.com/MiguelMarRios/graficasMX

Cite the institution that produced the data too.
