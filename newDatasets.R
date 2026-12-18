library(ggplot2)
library(dplyr)



search()
ls("package:datasets")
str(attitude)
str(mtcars)
colnames(attitude)
names(attitude)


ggplot(attitude, aes(x=rating, y=complaints))+
  geom_point(size=3, fill="red")+
  geom_smooth(method = lm, se=FALSE)
  labs(
    title = "rating vs complaints",
    x="rating",
    y="complaints")
  theme_minimal()
cor(attitude$rating,attitude$complaints)

ggplot(mtcars, aes(x=mpg, y=hp, fill=factor(mpg)))+
  geom_boxplot()

ggplot(attitude, aes(y=rating))+
  geom_boxplot(fill="green")+
  theme_minimal()
