# Dynamic Polygon Creation

An interactive [Shiny](https://shiny.posit.co/) app, written in R, that draws regular polygons. Move the sliders to change the radius and the number of sides, and the shape redraws immediately.

<img src="docs/hexagon.png" alt="A hexagon of radius 4 drawn on x and y axes" width="420">

## Run it

You need R and the `shiny` package.

```bash
git clone https://github.com/DTriveni/Dynamic-Polygon-Creation.git
cd Dynamic-Polygon-Creation
Rscript -e 'install.packages("shiny")'   # once
Rscript -e 'shiny::runApp()'
```

R prints a local address to open in your browser. In RStudio, open `app.R` and click **Run App**.

## Controls

| Slider | Range | Effect |
| --- | --- | --- |
| Radius | 1 to 5 | Distance from the centre to each corner |
| Number of sides | 3 to 20 | From a triangle to a 20-sided polygon |

The axes stay fixed, so you can compare sizes as the radius changes.

## How it works

A regular polygon with *n* sides and radius *r* has its corners evenly spaced around a circle. Corner *k* is at:

$$x_k = r\cos\left(\frac{2\pi k}{n}\right), \qquad y_k = r\sin\left(\frac{2\pi k}{n}\right), \qquad k = 1, \dots, n$$

As *n* grows, the polygon approaches a circle.

## Code guide

| File or function | Purpose |
| --- | --- |
| `app.R` | The whole app: interface, server and drawing code |
| `polygon_vertices()` | Computes the corner coordinates |
| `draw_polygon()` | Draws the shape on fixed axes |
| `tests/test_app.R` | Checks the geometry and the slider updates |

## Tests

```bash
Rscript -e 'install.packages("testthat")'   # once
Rscript tests/test_app.R
```

## Author

Triveni Dhamdhere · [Portfolio](https://dtriveni.github.io) · [GitHub](https://github.com/DTriveni)
