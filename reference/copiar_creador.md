# Copia el editor para usarlo sin R

El editor es un solo archivo HTML que se abre con doble clic y funciona
sin internet. Sirve para compartirlo con quien no usa R.

## Usage

``` r
copiar_creador(archivo, reemplazar = FALSE)
```

## Arguments

- archivo:

  Dónde guardarlo.

- reemplazar:

  Si es `TRUE`, escribe encima del que ya exista.

## Value

La ruta del archivo, de forma invisible.

## Examples

``` r
copiar_creador(tempfile(fileext = ".html"))
```
