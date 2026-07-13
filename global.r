library(tidyverse)
library(shiny)
library(ggplot2)
library(sf)
library(tidyverse)
library(leaflet)

trails <- read.csv("My_top_ten_trails.csv")



trails_sf <- st_as_sf(
  trails,
  coords = c("Longitude", "Latitude"),
  crs = 4326
)



