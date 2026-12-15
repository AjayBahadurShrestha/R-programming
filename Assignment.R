ls("package:datasets")
library(ggplot2)
ls("package:ggplot2")
data("mtcars")
View(mtcars)
colnames(mtcars)
str(mtcars)


ggplot(mtcars,aes(x=mpg, y=hp))+
  geom_point()+
  labs(title="Graph of mtcars",
       x="miles per gallon",
       y="y horse power")+
 
  theme_minimal()+
  theme_classic()+
  theme_gray()

ggplot(mtcars,aes(x=mpg))+
  geom_histogram(bins=3)+
  labs(title="graphs of mpg",
       x="miles per gallon")
  ggplot(mtcars, aes(x=mpg))+
    geom_boxplot()