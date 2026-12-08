library(tidyverse)
library(EVR628tools)

data("penguins")

#Relationship between bill length and depth
peng_bill <- ggplot(data = penguins,
       aes(x = bill_len, y = bill_dep, color = species)) +
  geom_point("red" = "Gentoo", 
             "blue" = "Adelie",
             "green" = "Chinstrap") +
  scale_size_continuous(range = c(1, 10)) +
  labs(x = "bill length (cm)", y = "bill depth (cm)")

peng_bill

ggsave(plot = peng_bill,
       filename = "figures/bill_biometrics.png")

#Number of individuals sampled from each island
peng_ind <- ggplot(data = penguins, aes(x = island, fill = species)) +
  geom_bar(position = "dodge") +
  scale_fill_manual(values = c("Gentoo" = "red", 
                               "Adelie" = "blue", 
                               "Chinstrap" = "green")) +
  labs(x = "island", y = "Number of penguins", fill = "species")

peng_ind

ggsave(plot = peng_ind,
       filename = "figures/sample_sizes.png")
