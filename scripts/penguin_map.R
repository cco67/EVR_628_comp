library(EVR628tools)
library(tidyterra)
library(tidyverse)
library(ggspatial)
library(rnaturalearth)
library(sf)
library(mapview)
library(terra)
library(maps)

pen_map <-read_sf("data/penguin_ranges.gpkg")

Padelie <-read_sf("data/pengui_ranges.gpkg/sci_name/P. adelie")

Extant_non_breeding <-read_sf("data/pengui_ranges.gpkg/legend/Extant (non_breeding")

pen_map <-ggplot() +
  geom_sf(data = pen_map, fill = "red" +
            data = Padelie, fill = "green" +
            data = Extant_non_breeding, fill = "blue")

pen_map
