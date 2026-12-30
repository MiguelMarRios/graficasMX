# Cierra el editor

Apaga la conexión entre R y el navegador. También se apaga sola al
cerrar R o al abrir otra tabla.

## Usage

``` r
cerrar_graficas(mensajes = TRUE)
```

## Arguments

- mensajes:

  Si es `FALSE`, no escribe nada en la consola.

## Value

`TRUE` si había un editor abierto, de forma invisible.

## Examples

``` r
cerrar_graficas()
#> No había ningún editor abierto.
```
