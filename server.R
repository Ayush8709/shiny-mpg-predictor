library(shiny)
library(plotly)

data(mtcars)
fit <- lm(mpg ~ wt + hp + factor(cyl) + factor(am), data = mtcars)

shinyServer(function(input, output) {
  prediction <- reactive({
    newdata <- data.frame(
      wt = input$wt,
      hp = input$hp,
      cyl = as.numeric(input$cyl),
      am = as.numeric(input$am)
    )
    predict(fit, newdata = newdata, interval = "confidence")
  })

  output$predText <- renderText({
    p <- prediction()
    paste0("Predicted Fuel Efficiency: ", round(p[1, "fit"], 2), " MPG")
  })

  output$ciText <- renderText({
    p <- prediction()
    paste0("95% Confidence Interval: [", round(p[1, "lwr"], 2), ", ", round(p[1, "upr"], 2), "] MPG")
  })

  output$mpgPlot <- renderPlotly({
    p <- prediction()
    plot_ly(mtcars, x = ~wt, y = ~mpg, color = ~factor(cyl),
            type = "scatter", mode = "markers",
            marker = list(size = 10, opacity = 0.8),
            text = ~paste(rownames(mtcars), "<br>MPG:", mpg, "<br>Weight:", wt, "<br>HP:", hp)) %>%
      add_markers(x = input$wt, y = p[1, "fit"],
                  name = "Your Prediction",
                  marker = list(color = "#ef4444", size = 16, symbol = "star"),
                  inherit = FALSE) %>%
      layout(title = "mtcars Weight vs. MPG with Your Predicted Vehicle",
             xaxis = list(title = "Weight (1000 lbs)"),
             yaxis = list(title = "Miles Per Gallon (MPG)"))
  })

  output$modelSummary <- renderPrint({
    summary(fit)
  })

  output$mtcarsTable <- renderTable({
    cbind(Car = rownames(mtcars), mtcars[, c("mpg", "cyl", "hp", "wt", "am")])
  })
})
