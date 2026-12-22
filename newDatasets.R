library(ggplot2)
library(dplyr)



search()
ls("package:datasets")
str(attitude)
str(mtcars)
colnames(attitude)
names(attitude)


ggplot(attitude, aes(x=rating, y=complaints))+
  geom_point(size=3, colour="green")+
  geom_smooth(method = lm, se=FALSE)
  
  labs(
    title = "rating vs complaints",
    x="rating",
    y="complaints")
  theme_minimal()
  
cor(attitude$rating,attitude$complaints)

ggplot(mtcars, aes(x=mpg, y=hp, fill=factor(mpg)))+
  geom_boxplot()
  geom_histogram(bins=2, width =4 )

ggplot(attitude, aes(y=rating))+
  geom_boxplot(fill="green")+
  theme_minimal()

ggplot(mtcars, aes(x=mpg))+
  geom_histogram(binwidth=4)

ggplot(mtcars, aes(x=mpg, y=disp))+
  geom_line()

df <- data.frame(
  education = c("core", "cloud", "AI")
)