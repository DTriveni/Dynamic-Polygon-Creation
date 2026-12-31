# Dynamic Polygon Creation: a Shiny app that draws a regular polygon from a
# chosen radius and number of sides.
#
# Run it from this folder with:   Rscript -e 'shiny::runApp()'

library(shiny)

MAX_RADIUS <- 5

#' Compute the corners of a regular polygon centred on the origin.
#'
#' Corner k sits at angle 2 * pi * k / sides on a circle of the given radius.
#' @param radius Distance from the centre to each corner.
#' @param sides Number of sides, at least 3.
#' @return A data frame with one row per corner and the columns x and y.
polygon_vertices <- function(radius, sides) {
  stopifnot(radius > 0, sides >= 3)
  angles <- 2 * pi * seq_len(sides) / sides
  data.frame(x = radius * cos(angles), y = radius * sin(angles))
}

#' Draw a regular polygon on fixed axes, so that changes in size are visible.
#' @inheritParams polygon_vertices
draw_polygon <- function(radius, sides) {
  limits <- c(-MAX_RADIUS, MAX_RADIUS)
  plot(limits, limits, type = "n", asp = 1, xlab = "x", ylab = "y")
  polygon(polygon_vertices(radius, sides), border = "steelblue", lwd = 2)
}

ui <- fluidPage(
  titlePanel("Dynamic Polygon Creation"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("radius", "Radius:", min = 1, max = MAX_RADIUS, value = 2),
      sliderInput("sides", "Number of sides:", min = 3, max = 20, value = 3)
    ),
    mainPanel(plotOutput("polygon"))
  )
)

server <- function(input, output, session) {
  output$polygon <- renderPlot(draw_polygon(input$radius, input$sides))
}

shinyApp(ui = ui, server = server)
