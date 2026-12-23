library(ggplot2)
#___________________________________________
ggplot(mtcars, aes(x=mpg, y=disp, fill = factor(cyl)))+
  geom_point(size = 3, colour ="cyan", alpha = 0.8, shape = 19)+
  geom_line()+
  geom_smooth(method = lm, se=FALSE)+
  labs(
    title = "Vechile performance",
    subtitle = "mpg vs disp",
    caption = "source : mtcars datasets",
    x = "miles per gallon",
    y = "displacement"
  )+
  theme_minimal()+
  theme(
    plot.title = element_text(
      colour = "red", face = "italic", size = 14, hjust = 0.5
      ),
    plot.subtitle = element_text(
      colour = "green", face = "italic", size = 12, hjust = 0.5
      ),
    plot.caption = element_text(
      colour = "magenta", face = "italic", size = 10, hjust = 0.5
                                ),
    axis.text.x = element_text(size = 15, colour = "blue"),
    axis.text.y = element_text(size = 15, colour = "darkviolet"),
    axis.title.x = element_text(colour = "gold"),
    axis.title.y = element_text(colour = "brown"),
    legend.position = "right",
    panel.background = element_rect(colour = "darkgrey")
        )

ggplot(mtcars, aes(x = mpg, y = factor(cyl)))+
  geom_boxplot(fill = "pink", colour = "#FF0000")+
  coord_flip()