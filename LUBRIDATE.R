library(lubridate)
ls("package:lubridate")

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
dplyr::filter(employee, year(Joining_Date) > 2021)