# Abre el creador de gráficas con tus datos

Abre el editor en el navegador con la tabla ya cargada. Ahí eliges el
tipo de gráfica, las columnas, los colores y los textos. En la pestaña
*Código*, el botón *Mandar a R* escribe en la consola el código de
'ggplot2' que hace la misma gráfica; en RStudio y Positron además lo
abre en un script nuevo.

## Usage

``` r
graficar(
  datos = NULL,
  nombre = NULL,
  script = TRUE,
  navegador = getOption("browser")
)
```

## Arguments

- datos:

  Un data frame. Si tiene geometría se quita; las columnas que son
  listas también.

- nombre:

  Cómo se llama la tabla en el código. Se toma sola de lo que escribas.

- script:

  Si es `TRUE`, abre el código en un script nuevo cuando se usa RStudio
  o Positron.

- navegador:

  Función que abre la dirección, o `FALSE` para no abrirla.

## Value

La dirección local del editor, de forma invisible.

## Details

Los datos viajan sólo entre R y tu navegador, dentro de tu computadora.
La sesión de R queda libre: puedes seguir trabajando con el editor
abierto.

## See also

[`ultimo_codigo()`](https://miguelmarrios.github.io/graficasMX/reference/ultimo_codigo.md)
y
[`cerrar_graficas()`](https://miguelmarrios.github.io/graficasMX/reference/cerrar_graficas.md).

## Examples

``` r
if (interactive()) {
  graficar(mtcars)
}
```
