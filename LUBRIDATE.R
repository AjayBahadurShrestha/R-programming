library(lubridate)
ls("package:lubridate")
library(dplyr)
employee <- data.frame(
  ID = c(1, 2, 3, 4),
  Name = c("Ram", "Shyam", "Rijan", "Shreya"),
  Joining_Date = c(
    "2020-01-15",
    "2021-05-25",
    "2023-06-30",
    "2026-06-11"
  ))


employee
str(employee)
employee$Joining_Date <- ymd(employee$Joining_Date)
employee
str(employee)

# Extract years
print(year(employee$Joining_Date))
#Extract month
print(month(employee$Joining_Date))
#Extract day
print(day(employee$Joining_Date))


#filter date greater than
employee %>%
  filter(
    year(Joining_Date) > 2020 &
      month(Joining_Date) > 6 &
      day(Joining_Date) > 22
  )


filter(employee, Joining_Date > as.Date("2020-06-15"))


format(employee$Joining_Date, "%d-%m-%y")

format(employee$Joining_Date, "%d/%m/%y")
today()
