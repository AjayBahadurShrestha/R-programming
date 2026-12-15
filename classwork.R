library(stringr)

text <- "HELLO WORLD WORLD"
email <- "student@gmail.com"
phone <- "98-1234-5678"

# sub() and str_replace() - replaces the FIRST match
sub("WORLD", "R", text)
str_replace(text, "WORLD", "R")

# gsub() and str_replace_all() - replaces ALL matches
gsub("WORLD", "R", text)
str_replace_all(text, "WORLD", "R")

# grep() and str_which() - returns index positions of matches
names <- c("Ram", "Sita", "Hari", "Ram Kumar")
grep("Ram", names)
str_which(names, "Ram")

# grepl() and str_detect() - returns TRUE or FALSE
grepl("gmail", email)
str_detect(email, "gmail")

# regexpr() and str_locate() - finds start and end position of a match
regexpr("gmail", email)
str_locate(email, "gmail")

# gregexpr() and str_locate_all()
gregexpr("a", "banana")
str_locate_all("banana", "a")

# regmatches() and str_extract()
match <- regexpr("[0-9]+", phone)
regmatches(phone, match)
str_extract(phone, "[0-9]+")

name <- " Hello  World "
str_squish(name)
str_trim(name)