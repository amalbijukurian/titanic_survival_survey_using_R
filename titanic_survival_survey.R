#install.packages(c("ggplot2", "dplyr", "scales"))
library(ggplot2)
library(dplyr)

data("Titanic")
titanic <- as.data.frame(Titanic)

titanic_expanded <- titanic[rep(1:nrow(titanic), titanic$Freq), ]
titanic_expanded$Freq <- NULL
rownames(titanic_expanded) <- NULL

head(titanic_expanded)

table(titanic_expanded$Survived)

table(titanic_expanded$Sex, titanic_expanded$Survived)
  
table(titanic_expanded$Class, titanic_expanded$Survived)

ggplot(titanic_expanded, aes(x = Sex, fill = Survived)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("No" = "#c0392b", "Yes" = "#2ecc71")) +
  labs(title = "Women and children first — but really?",
       y = "Proportion", x = "") +
  theme_minimal()

ggplot(titanic_expanded, aes(x = Class, fill = Survived)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("No" = "#c0392b", "Yes" = "#2ecc71")) +
  labs(title = "First class ticket, first class survival odds",
       y = "Proportion", x = "Passenger Class") +
  theme_minimal()

ggplot(titanic_expanded, aes(x = Class, fill = Survived)) +
  geom_bar(position = "fill") +
  facet_wrap(~Sex) +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("No" = "#c0392b", "Yes" = "#2ecc71")) +
  labs(title = "Who really made it off the Titanic?",
       subtitle = "Survival rate by class and gender",
       y = "Survival rate", x = "Class") +
  theme_minimal()

survival_rate <- titanic_expanded %>%
  group_by(Class, Sex) %>%
  summarise(
    total = n(),
    survived = sum(Survived == "Yes"),
    rate = round(survived / total * 100, 1),
    .groups = "drop"
  ) %>%
  arrange(desc(rate))

print(survival_rate)

best <- survival_rate[1, ]
cat(paste0("\nBest odds of survival: ", best$Sex, " in ", best$Class,
           " class — ", best$rate, "% made it.\n"))

