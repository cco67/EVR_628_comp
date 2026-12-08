library(tidyverse)
library(EVR628tools)

data("penguins")
penguins
view(penguins)

penguin_adelie <-penguins|> 
  filter(species == "Adelie")

penguin_adelie
view(penguin_adelie)


penguin_chinstrap <-penguins|> 
  filter(species == "Chinstrap")

penguin_chinstrap
view(penguin_chinstrap)

penguin_gentoo <-penguins|> 
  filter(species == "Gentoo")

penguin_gentoo
view(penguin_gentoo)

#Adelie penguins had the most observations at 154

abill <- penguin_adelie$bill_len 
abill


gbill <-penguin_gentoo$bill_len
gbill



cbill <-penguin_chinstrap$bill_len


