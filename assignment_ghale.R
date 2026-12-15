#read.csv("C:\\Users\\Asus\\Downloads\\Data.csv")
#library(data.table)
#data<- fread("C:\\Users\\Asus\\Downloads\\Data.csv",header=TRUE);
library(stringr)
library(dplyr)
library(readr)
data<- read_csv("C:\\Users\\Asus\\Downloads\\Data.csv")

#data inspection
str(data)
colnames(data)
head(data)
tail(data)
sum(is.na(data))

#box plot
boxplot(data$popularity)
boxplot(data$valence)

##################################################

#plot
#filtering data 
#to find the relationship between valance and speechiness
plot(data$duration_ms,data$loudness)
a<- data%>%
  select(valence,speechiness)%>%
  filter(valence>0.76,speechiness>0.56)
plot(a)

b<- data%>%
  select(valence,popularity)%>%
  filter(valence>0.76,popularity>0.56)
plot(b)

#data cleaning
nchar(data$track_name)
str_squish(data$album_name)
c<- select(data,-...1)
colnames(c)
