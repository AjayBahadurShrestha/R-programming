library(ggplot2)

df <- data.frame(
  dept = c("IT", "HR", "Reception"),
  Marks = c(100, 50, 100),
  age = c(18, 20, 45)
)
df

# Scatter Plot
ggplot(df, aes(x = dept, y = age)) +
  geom_point(size = 3) +
  labs(
    title = "Graph Scatter",
    x = "Department",
    y = "Age")+
  theme_minimal()

# Box Plot
ggplot(df, aes(y = Marks)) +
  geom_boxplot() +
  labs(
    title = "Box Plot",
    y = "Marks")+
  theme_minimal()

# line Plot
ggplot(df, aes(x = dept, y = Marks, group = 1)) +
geom_line() +
  geom_point(size = 3) +
  labs(
    title = "Line Plot",
    x = "Department",
    y = "Marks")+
  theme_minimal()


# density
ggplot(df, aes(x = Marks)) +
  geom_density(fill = "red") +
  labs(
    title = "Density Plot",
    x = "Marks",
    y = "Density"
  ) +
  theme_minimal()

search()


