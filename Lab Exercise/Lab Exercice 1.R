#Variables & Data Types 
# 1. Create variables
name <- "Prajakta Garade"   # character
age <- 20                   # numeric
is_student <- TRUE          # logical

# Display values
print(name)
print(age)
print(is_student)

# 2. Vector containing numbers 1 to 10
v1 <- 1:10
print(v1)

# 3. Sequence from 5 to 50 with step size 5
seq_vec <- seq(5, 50, by = 5)
print(seq_vec)

#4. Character vector of 5 fruits
fruits <- c("Apple", "Banana", "Cherry", "Mango", "Orange")
fruits[c(2,4)]   # Display 2nd and 4th fruit

# 5. Numeric vector of 10 random numbers between 1 and 100
nums <- sample(1:100, 10)
print(nums)
cat("Max:", max(nums), "\n")
cat("Min:", min(nums), "\n")
cat("Mean:", mean(nums), "\n")

# 6. Create a data frame
students <- data.frame(
  Name = c("Amit", "Riya", "Kunal", "Prajakta", "Sneha"),
  Age = c(20, 21, 19, 20, 22),
  Marks = c(85, 78, 92, 88, 76)
)
print(students)

# 7. Sort data frame by Marks (descending)
sorted_students <- students[order(-students$Marks), ]
print(sorted_students)


#Operators in R
# 1. Arithmetic Operations
10 + 5      
10 - 5      
10 * 5      
10 / 5      
10 %% 3     
10 %/% 3    

# 2. Comparison Operations
15 > 10     
7 == 7    

# 3. Vector Operations
a <- c(2, 4, 6, 8)     
b <- c(1, 3, 5, 7)     

a + b       
a - b       
a * b   

# 4. Logical Operations
a > 5       
b <= 4      

# 5. Membership Operator
5 %in% a    

# 6. Logical Vectors
x <- c(TRUE, FALSE, TRUE, FALSE)
y <- c(TRUE, TRUE, FALSE, FALSE)

x & y       
x | y       
!x          


#Loops in R
# 1
for (i in 1:10) {
  print(i)
}

# 2
i <- 1
sum <- 0
while (i <= 100) {
  sum <- sum + i
  i <- i + 1
}
print(sum)

# 3
for (i in 1:50) {
  if (i %% 2 == 0) {
    print(i)
  }
}

# 4
for (i in 1:10) {
  print(paste("7 x", i, "=", 7 * i))
}

# 5
n <- 5
fact <- 1
for (i in 1:n) {
  fact <- fact * i
}
print(paste("Factorial of", n, "is", fact))

# 6
for (i in 1:4) {
  stars <- ""
  for (j in 1:i) {
    stars <- paste0(stars, "*")
  }
  print(stars)
}


#Conditionals in R
# 1
num <- -5
if (num > 0) {
  print("Positive")
} else {
  print("Negative")
}

# 2
n <- 7
if (n %% 2 == 0) {
  print("Even")
} else {
  print("Odd")
}

# 3
year <- 2024
if ((year %% 4 == 0 && year %% 100 != 0) || (year %% 400 == 0)) {
  print("Leap year")
} else {
  print("Not a leap year")
}

# 4
marks <- 55
if (marks >= 40) {
  print("Pass")
} else {
  print("Fail")
}

# 5
marks <- 82
if (marks >= 90) {
  print("A")
} else if (marks >= 75) {
  print("B")
} else if (marks >= 60) {
  print("C")
} else {
  print("Fail")
}


#Functions in R
# 1
add_numbers <- function(a, b) {
  return(a + b)
}
add_numbers(5, 3)

# 2
square <- function(n) {
  return(n * n)
}
square(4)

# 3
factorial_recursive <- function(n) {
  if (n == 0) {
    return(1)
  } else {
    return(n * factorial_recursive(n - 1))
  }
}
factorial_recursive(5)

# 4
is_prime <- function(n) {
  if (n <= 1) {
    return(FALSE)
  }
  for (i in 2:sqrt(n)) {
    if (n %% i == 0) {
      return(FALSE)
    }
  }
  return(TRUE)
}
is_prime(7)

# 5
vector_stats <- function(v) {
  mean_val <- mean(v)
  median_val <- median(v)
  sd_val <- sd(v)
  return(list(Mean = mean_val, Median = median_val, SD = sd_val))
}
vector_stats(c(10, 20, 30, 40, 50))

# 6
top5_values <- function(df, column_name) {
  return(head(df[order(df[[column_name]], decreasing = TRUE), ], 5))
}
data <- data.frame(Name = c("A", "B", "C", "D", "E", "F"),
                   Marks = c(78, 92, 65, 88, 90, 73))
top5_values(data, "Marks")


#Data Analysis – Adult Census Dataset (adult-data.txt)
# 1
adult <- read.csv("adult-data.txt", header = TRUE, sep = ",")

# 2
head(adult, 10)

# 3
str(adult)

# 4
mean(adult$age, na.rm = TRUE)

# 5
table(adult$income)

# 6
names(sort(table(adult$occupation), decreasing = TRUE))[1]

# 7
aggregate(hours.per.week ~ income, data = adult, FUN = mean)

# 8
barplot(table(adult$education),
        main = "Distribution of Education Levels",
        xlab = "Education",
        ylab = "Count",
        las = 2,
        col = "lightblue")

# 9
library(dplyr)
adult %>%
  group_by(native.country, income) %>%
  summarise(count = n()) %>%
  mutate(percentage = count / sum(count) * 100) %>%
  filter(income == ">50K") %>%
  arrange(desc(percentage)) %>%
  head(1)


#Data Analysis – IPL Dataset (batting_bowling_ipl_bat.csv)
# 1
ipl <- read.csv("batting_bowling_ipl_bat.csv", header = TRUE, sep = ",")

# 2
head(ipl, 10)

# 3
ipl_top_runs <- ipl[order(ipl$Runs, decreasing = TRUE), ]
head(ipl_top_runs[, c("Player", "Runs")], 5)

# 4
ipl[which.max(ipl$Average), c("Player", "Average")]

# 5
top10_strike <- ipl[order(ipl$StrikeRate, decreasing = TRUE), ][1:10, ]
barplot(top10_strike$StrikeRate,
        names.arg = top10_strike$Player,
        las = 2,
        col = "lightgreen",
        main = "Top 10 Players by Strike Rate",
        ylab = "Strike Rate")

# 6
cor(ipl$Matches, ipl$Runs, use = "complete.obs")


