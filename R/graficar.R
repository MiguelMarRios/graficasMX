.estado <- new.env(parent = emptyenv())
.estado$servidor <- NULL
.estado$codigo <- NULL

#' Abre el creador de gráficas con tus datos
#'
#' Abre el editor en el navegador con la tabla ya cargada. Ahí eliges el tipo
#' de gráfica, las columnas, los colores y los textos. En la pestaña *Código*, el botón
#' *Mandar a R* escribe en la consola el código de 'ggplot2' que hace la misma
#' gráfica; en RStudio y Positron además lo abre en un script nuevo.
#'
#' Los datos viajan sólo entre R y tu navegador, dentro de tu computadora. La
#' sesión de R queda libre: puedes seguir trabajando con el editor abierto.
#'
#' @param datos Un data frame. Si tiene geometría se quita; las columnas que
#'   son listas también.
#' @param nombre Cómo se llama la tabla en el código. Se toma sola de lo que
#'   escribas.
#' @param script Si es `TRUE`, abre el código en un script nuevo cuando se usa
#'   RStudio o Positron.
#' @param navegador Función que abre la dirección, o `FALSE` para no abrirla.
#' @returns La dirección local del editor, de forma invisible.
#' @seealso [ultimo_codigo()] y [cerrar_graficas()].
#' @examples
#' if (interactive()) {
#'   graficar(mtcars)
#' }
#' @export
graficar <- function(datos = NULL, nombre = NULL, script = TRUE,
                     navegador = getOption("browser")) {
  expresion <- paste(deparse(substitute(datos), width.cutoff = 500L), collapse = "\n")
  if (is.null(datos)) {
    abre(archivo_creador(), navegador)
    return(invisible(archivo_creador()))
  }
  if (!is.data.frame(datos)) {
    cli::cli_abort("{.arg datos} debe ser un data frame, no {.cls {class(datos)}}.")
  }
  if (is.null(nombre)) nombre <- expresion
  if (!is.character(nombre) || length(nombre) != 1 || is.na(nombre) || !nzchar(nombre)) {
    cli::cli_abort("{.arg nombre} debe ser un texto.")
  }
  json <- empaca(datos, nombre)
  cerrar_graficas(mensajes = FALSE)

  clave <- paste(sample(c(letters, 0:9), 24, replace = TRUE), collapse = "")
  servidor <- NULL
  for (i in 1:20) {
    puerto <- httpuv::randomPort(host = "127.0.0.1")
    servidor <- tryCatch(
      httpuv::startServer("127.0.0.1", puerto, list(call = atiende(clave, puerto, json, isTRUE(script)))),
      error = function(e) NULL
    )
    if (!is.null(servidor)) break
  }
  if (is.null(servidor)) cli::cli_abort("No pude abrir un puerto local para el editor.")
  .estado$servidor <- servidor
  url <- sprintf("http://127.0.0.1:%d/%s/?r=1", puerto, clave)
  cli::cli_inform(c(
    "v" = "Editor abierto con {.val {nombre}}: {format(nrow(datos), big.mark = ',')} renglones.",
    "i" = "Cuando termines, usa {.emph Mandar a R} en {.emph C\u00f3digo}. Si no se abri\u00f3, entra a {.url {url}}"
  ))
  abre(url, navegador)
  invisible(url)
}

#' El último código que mandó el editor
#'
#' @returns Un texto con el código, o `NULL` si todavía no se ha mandado nada.
#'   Con `cat()` se ve con sus renglones y con `writeLines()` se guarda.
#' @examples
#' ultimo_codigo()
#' @export
ultimo_codigo <- function() .estado$codigo

#' Cierra el editor
#'
#' Apaga la conexión entre R y el navegador. También se apaga sola al cerrar R
#' o al abrir otra tabla.
#'
#' @param mensajes Si es `FALSE`, no escribe nada en la consola.
#' @returns `TRUE` si había un editor abierto, de forma invisible.
#' @examples
#' cerrar_graficas()
#' @export
cerrar_graficas <- function(mensajes = TRUE) {
  habia <- !is.null(.estado$servidor)
  if (habia) {
    try(httpuv::stopServer(.estado$servidor), silent = TRUE)
    .estado$servidor <- NULL
  }
  if (mensajes) cli::cli_inform(if (habia) "Editor cerrado." else "No hab\u00eda ning\u00fan editor abierto.")
  invisible(habia)
}

#' Copia el editor para usarlo sin R
#'
#' El editor es un solo archivo HTML que se abre con doble clic y funciona sin
#' internet. Sirve para compartirlo con quien no usa R.
#'
#' @param archivo Dónde guardarlo.
#' @param reemplazar Si es `TRUE`, escribe encima del que ya exista.
#' @returns La ruta del archivo, de forma invisible.
#' @examples
#' copiar_creador(tempfile(fileext = ".html"))
#' @export
copiar_creador <- function(archivo, reemplazar = FALSE) {
  if (missing(archivo) || !is.character(archivo) || length(archivo) != 1) {
    cli::cli_abort("Escribe en {.arg archivo} d\u00f3nde guardarlo, por ejemplo {.val creador_de_graficas.html}.")
  }
  if (file.exists(archivo) && !reemplazar) {
    cli::cli_abort("{.file {archivo}} ya existe. Usa {.code reemplazar = TRUE} para escribir encima.")
  }
  if (!file.copy(archivo_creador(), archivo, overwrite = reemplazar)) {
    cli::cli_abort("No pude escribir {.file {archivo}}.")
  }
  invisible(archivo)
}

archivo_creador <- function() system.file("app", "index.html", package = "graficasMX", mustWork = TRUE)

abre <- function(url, navegador) {
  if (identical(navegador, FALSE) || is.null(navegador)) return(invisible())
  if (is.character(navegador) && !nzchar(navegador)) return(invisible())
  utils::browseURL(url, browser = navegador)
}

# La tabla como texto JSON: columnas, renglones y el orden de los factores
empaca <- function(datos, nombre) {
  datos <- as.data.frame(datos)
  geo <- attr(datos, "sf_column")
  lista <- vapply(datos, function(x) is.list(x) || !is.null(dim(x)), NA)
  fuera <- names(datos)[lista]
  datos <- datos[!lista]
  if (length(setdiff(fuera, geo))) {
    cli::cli_warn("Quit\u00e9 {cli::qty(setdiff(fuera, geo))}{?la columna/las columnas} {.val {setdiff(fuera, geo)}}: no {?es/son} de texto ni de n\u00fameros.")
  }
  if (!ncol(datos) || !nrow(datos)) cli::cli_abort("La tabla est\u00e1 vac\u00eda.")
  if (nrow(datos) > 50000) {
    cli::cli_warn("Son {format(nrow(datos), big.mark = ',')} renglones y el navegador puede ir lento. Resume la tabla antes si puedes.")
  }
  niveles <- lapply(Filter(is.factor, datos), levels)
  datos[] <- lapply(datos, function(x) {
    if (is.numeric(x) && is.null(attr(x, "class"))) {
      x[!is.finite(x)] <- NA
      return(x)
    }
    if (inherits(x, c("haven_labelled", "integer64", "difftime"))) {
      x <- as.numeric(x)
      return(x)
    }
    enc2utf8(as.character(x))
  })
  jsonlite::toJSON(
    list(nombre = jsonlite::unbox(nombre), c = names(datos),
         niveles = if (length(niveles)) lapply(niveles, I) else structure(list(), names = character()),
         f = unname(datos)),
    dataframe = "columns", na = "null", digits = NA, auto_unbox = FALSE
  )
}

atiende <- function(clave, puerto, json, script) {
  raiz <- paste0("/", clave, "/")
  anfitrion <- sprintf(c("127.0.0.1:%d", "localhost:%d"), puerto)
  responde <- function(estado, tipo, cuerpo) {
    list(status = estado, body = cuerpo, headers = list(
      "Content-Type" = tipo, "Cache-Control" = "no-store",
      "X-Content-Type-Options" = "nosniff", "Referrer-Policy" = "no-referrer"
    ))
  }
  function(req) {
    # S\u00f3lo contesta a la p\u00e1gina que abri\u00f3 graficar()
    if (!isTRUE(req$HTTP_HOST %in% anfitrion)) return(responde(403L, "text/plain", "No"))
    origen <- req$HTTP_ORIGIN
    if (!is.null(origen) && !origen %in% paste0("http://", anfitrion)) return(responde(403L, "text/plain", "No"))
    ruta <- req$PATH_INFO
    if (identical(ruta, raiz) && req$REQUEST_METHOD == "GET") {
      f <- archivo_creador()
      return(responde(200L, "text/html; charset=utf-8", readBin(f, "raw", file.size(f))))
    }
    if (identical(ruta, paste0(raiz, "datos")) && req$REQUEST_METHOD == "GET") {
      return(responde(200L, "application/json; charset=utf-8", as.character(json)))
    }
    if (identical(ruta, paste0(raiz, "codigo")) && req$REQUEST_METHOD == "POST") {
      cuerpo <- req$rook.input$read()
      if (length(cuerpo) > 5e6) return(responde(413L, "text/plain", "Muy largo"))
      texto <- rawToChar(cuerpo)
      Encoding(texto) <- "UTF-8"
      recibe(texto, script)
      return(responde(200L, "text/plain", "ok"))
    }
    responde(404L, "text/plain", "No")
  }
}

# El c\u00f3digo se muestra, nunca se ejecuta solo
recibe <- function(texto, script) {
  .estado$codigo <- texto
  cat("\n", texto, "\n", sep = "")
  if (script && requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    try(rstudioapi::documentNew(texto, type = "r"), silent = TRUE)
  }
  invisible(texto)
}
