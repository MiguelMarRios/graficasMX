# Logo: crestas de población sin agua entubada por municipio, un estado en cada una
suppressPackageStartupMessages({library(ggplot2); library(sf)})
systemfonts::register_font("Franklin", plain = "../data-raw/LibreFranklin-Bold.ttf")
hexagono <- function(r = 1) { a <- pi / 180 * c(30, 90, 150, 210, 270, 330, 30); st_polygon(list(r * cbind(cos(a), sin(a)))) }
caja <- function(x0, y0, x1, y1) st_polygon(list(cbind(c(x0, x1, x1, x0, x0), c(y0, y0, y1, y1, y0))))
corte <- -0.45; ventana <- st_sfc(st_intersection(hexagono(), caja(-1, corte, 1, 1))); base <- st_sfc(st_intersection(hexagono(), caja(-1, -1, 1, corte)))
d <- read.csv("trabajo/graf/datos/municipios_agua.csv"); o <- names(sort(tapply(d$sin_agua_entubada, d$estado, median), decreasing = TRUE))[1:7]
col <- colorRampPalette(c("#12384A", "#2F7F95", "#9CCBCB"))(7)
q <- ggplot() + geom_sf(data = ventana, fill = "#F3F1E7", colour = NA)
for (i in seq_along(o)) {
  e <- density(log1p(d$sin_agua_entubada[d$estado == o[i]]), from = 0, to = 4.4, n = 300, adjust = 0.9)
  y0 <- 0.42 - 0.155 * (i - 1) + 0.06; p <- data.frame(x = -0.95 + e$x / 4.4 * 1.9, y = y0 + e$y / max(e$y) * 0.33)
  f <- st_sfc(st_polygon(list(rbind(as.matrix(p), c(0.95, corte), c(-0.95, corte), as.matrix(p[1, ])))))
  q <- q + geom_sf(data = st_intersection(st_make_valid(f), ventana), fill = col[i], colour = "#F3F1E7", linewidth = 0.25)
}
q <- q + geom_sf(data = base, fill = "#0C2937", colour = NA) + geom_sf(data = st_sfc(st_difference(hexagono(), hexagono(0.955))), fill = "#0C2937", colour = NA) +
  annotate("text", x = 0, y = -0.58, label = "graficasMX", family = "Franklin", colour = "white", size = 4.1) +
  coord_sf(xlim = c(-0.87, 0.87), ylim = c(-1, 1), expand = FALSE, datum = NA) + theme_void()
ggsave("../man/figures/logo.png", q, device = ragg::agg_png, width = 1.74, height = 2, dpi = 600, bg = "transparent")
