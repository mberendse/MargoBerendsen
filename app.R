library(shiny)
library(tidyverse)
library(leaflet)
library(sf)
trails <- read_csv("My_top_ten_trails.csv")

ui <- fluidPage(
  
  titlePanel("My Top Ten Trails"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput(
        inputId = "reason",
        label = "Select Reason",
        choices = unique(trails$Reason)
      )
      
    ),
    
    mainPanel(
      leafletOutput("trailMap", height = "600px")
    )
    
  )
  
)

server <- function(input, output, session) {

      
      
      # Populate filter choices
      updateSelectInput(
        session,
        "reason",
        choices = unique(trails$Reason)
      )
      
      
      # Reactive filter
      filtered_trails <- reactive({
        
        trails %>%
          filter(Reason == input$reason) %>%
          st_as_sf(
            coords = c("Longitude", "Latitude"),
            crs = 4326
          )
        
      })
      
      
      # Render interactive map
      output$trailMap <- renderLeaflet({
        
        leaflet() %>%
          
          addTiles() %>%
          
          addCircleMarkers(
            data = filtered_trails(),
            radius = 6,
            color = "blue",
            popup = ~paste(
              "<b>Trail:</b>", Name,
              "<br><b>Reason:</b>", Reason
            ) 
            # addLabelOnlyMarkers() needs to be a separate layer in the Leaflet chain.
            )%>% 
              addLabelOnlyMarkers(
                data = filtered_trails(),
                label = ~Name,
                labelOptions = labelOptions(
                  noHide = TRUE,
                  direction = "right",
                  textOnly = TRUE
                )
              
          )
      })
    
  
}
shinyApp(ui, server)
