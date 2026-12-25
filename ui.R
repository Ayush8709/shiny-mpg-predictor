library(shiny)
library(plotly)

shinyUI(fluidPage(
  titlePanel("Car Fuel Efficiency (MPG) Predictor — Developing Data Products"),
  sidebarLayout(
    sidebarPanel(
      h4("Configure Vehicle Specifications"),
      sliderInput("wt", "Weight (1000 lbs):", min = 1.5, max = 5.5, value = 3.2, step = 0.1),
      sliderInput("hp", "Horsepower (HP):", min = 50, max = 335, value = 140, step = 5),
      selectInput("cyl", "Number of Cylinders:", choices = c("4 Cylinders" = 4, "6 Cylinders" = 6, "8 Cylinders" = 8), selected = 6),
      radioButtons("am", "Transmission Type:", choices = c("Automatic" = 0, "Manual" = 1), selected = 1),
      hr(),
      helpText("Adjust the controls above to predict Miles Per Gallon (MPG) using a multiple linear regression model trained on the mtcars dataset.")
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("MPG Predictor",
          br(),
          h3(textOutput("predText")),
          p(textOutput("ciText")),
          plotlyOutput("mpgPlot", height = "420px")
        ),
        tabPanel("Model Summary",
          br(),
          verbatimTextOutput("modelSummary")
        ),
        tabPanel("Data Explorer",
          br(),
          tableOutput("mtcarsTable")
        ),
        tabPanel("Documentation",
          br(),
          h4("How to Use This Application"),
          p("1. Use the Weight and Horsepower sliders to set your vehicle's specs."),
          p("2. Choose the number of cylinders (4, 6, or 8) and transmission type (Automatic or Manual)."),
          p("3. The predicted MPG, 95% confidence interval, and highlighted position on the interactive scatter plot update automatically."),
          h4("Model"),
          code("lm(mpg ~ wt + hp + factor(cyl) + factor(am), data = mtcars)")
        )
      )
    )
  )
))
