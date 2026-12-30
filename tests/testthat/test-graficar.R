pide <- function(url, ...) {
  h <- curl::new_handle(...)
  r <- NULL
  curl::multi_add(curl::new_handle(url = url) |> (\(x) { curl::handle_setopt(h, url = url); h })(),
                  done = function(x) r <<- x, fail = function(e) r <<- e)
  fin <- Sys.time() + 10
  while (is.null(r) && Sys.time() < fin) {
    curl::multi_run(timeout = 0.05, poll = TRUE)
    httpuv::service(20)
  }
  r
}

test_that("el editor recibe la tabla y regresa el codigo", {
  skip_if_not_installed("curl")
  skip_on_cran()
  d <- data.frame(x = c(1.5, NA, 3), g = factor(c("b", "a", "b"), levels = c("b", "a")), clave = c("01", "09", "15"))
  suppressMessages(url <- graficar(d, navegador = FALSE))
  on.exit(cerrar_graficas(mensajes = FALSE))
  base <- sub("\\?r=1$", "", url)

  r <- pide(paste0(base, "datos"))
  expect_equal(r$status_code, 200)
  j <- jsonlite::fromJSON(rawToChar(r$content), simplifyVector = FALSE)
  expect_equal(j$nombre, "d")
  expect_equal(unlist(j$c), c("x", "g", "clave"))
  expect_null(j$f[[1]][[2]])
  expect_equal(unlist(j$niveles$g), c("b", "a"))
  expect_equal(unlist(j$f[[3]]), c("01", "09", "15"))

  expect_output(r <- pide(paste0(base, "codigo"), post = TRUE, postfields = "library(ggplot2) # \u00f1"), "ggplot2")
  expect_equal(r$status_code, 200)
  expect_equal(ultimo_codigo(), "library(ggplot2) # \u00f1")
})

test_that("no contesta a otras paginas ni sin la clave", {
  skip_if_not_installed("curl")
  skip_on_cran()
  suppressMessages(url <- graficar(mtcars, navegador = FALSE))
  on.exit(cerrar_graficas(mensajes = FALSE))
  raiz <- sub("(^http://[^/]+/).*", "\\1", url)
  expect_equal(pide(raiz)$status_code, 404)
  expect_equal(pide(paste0(raiz, "otra/datos"))$status_code, 404)
  h <- curl::new_handle()
  curl::handle_setheaders(h, Origin = "https://ejemplo.com")
  r <- NULL
  curl::multi_add({ curl::handle_setopt(h, url = sub("\\?r=1$", "datos", url)); h }, done = function(x) r <<- x, fail = function(e) r <<- e)
  fin <- Sys.time() + 10
  while (is.null(r) && Sys.time() < fin) { curl::multi_run(timeout = 0.05, poll = TRUE); httpuv::service(20) }
  expect_equal(r$status_code, 403)
})

test_that("la tabla se prepara bien", {
  d <- data.frame(a = 1:2, f = as.Date(c("2026-01-01", NA)))
  d$l <- list(1, 2)
  expect_warning(j <- jsonlite::fromJSON(empaca(d, "d")), "l")
  expect_equal(unlist(j$c), c("a", "f"))
  expect_equal(j$f[[2]][1], "2026-01-01")
  expect_length(j$niveles, 0)
  expect_error(graficar(1:3), "data frame")
  expect_error(graficar(mtcars[0, ]), "vac")
})

test_that("el editor se puede copiar", {
  f <- tempfile(fileext = ".html")
  copiar_creador(f)
  expect_gt(file.size(f), 5e5)
  expect_error(copiar_creador(f), "ya existe")
  unlink(f)
  expect_false(cerrar_graficas(mensajes = FALSE))
})
