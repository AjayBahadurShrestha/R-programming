library(ggplot2)
ls("package:ggplot2")
ls("package:datasets")
colnames(mtcars)
colnames(iris)
colnames(attitude)
colnames(anscombe)
str(anscombe)
mean(anscombe$x2)

head(anscombe)
colnames(trees)
str(trees)
search()

colnames(CO2)
str(CO2)

ggplot(CO2, aes(x=Treatment))+
  geom_bar()

ggplot(mtcars, aes(x=mpg, y=hp, fill = factor(cyl)))+
  geom_point(size = 3, shape = 25, alpha = 0.9, fill="green", colour = "red")+
  geom_smooth(method=lm, se= FALSE)+
  geom_line()+
  labs(title="Miles per gallon",
       caption = "Mtcars Diagram",
       subtitle = "Mtcars Graph",
       x = "MPG",
       y= "HP"
       )+
theme_minimal()+
  theme(
    plot.title= element_text(hjust = 0.5, size = 20, colour = "blue"),
    plot.subtitle = element_text(colour = "cyan")
    
  )

cor(mtcars$mpg, mtcars$hp)
  
str(mtcars)
ggplot(mtcars, aes(x= factor(vs)))+
  geom_bar(fill="magenta", colour = "green")



ggplot(mtcars, aes(x = mpg, y = factor(cyl) ))+
  geom_boxplot(colour = "green")+
  coord_flip()
  