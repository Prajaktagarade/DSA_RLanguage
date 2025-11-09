#Accessing Various File Types
# 1
fb <- read.csv("dataset_Facebook.csv")
lung <- readxl::read_excel("LungCap_Dataset.xls")
text_data <- read.table("text_data.txt", sep = ",", header = TRUE)

# 2
head(fb, 10)
head(lung, 10)
head(text_data, 10)

# 3
str(Titanic)

# 4
titanic <- as.data.frame(Titanic)
survived <- subset(titanic, Survived == "Yes")
write.csv(survived, "titanic_survived.csv", row.names = FALSE)
 

#Data Selection & Manipulation
# 1
subset_data <- titanic[, c("Name", "Sex", "Age", "Survived")]
older_50 <- subset(titanic, Age > 50)
table(titanic$Pclass, titanic$Survived)

# 2
fb[which.max(fb$like), ]
mean(fb$share, na.rm = TRUE)
fb$Engagement <- fb$like + fb$comment + fb$share

# 3
lung_children <- subset(lung, Age < 12)
aggregate(LungCap ~ Gender, data = lung, mean)
lung[which.max(lung$LungCap), ]


#Data Manipulation (Using dplyr / Base R)
library(dplyr)

# 1
titanic <- rename_with(titanic, tolower)

# 2
titanic <- titanic[order(-titanic$age), ]

# 3
titanic$AgeGroup <- ifelse(titanic$age < 12, "Child",
                           ifelse(titanic$age <= 18, "Teen",
                                  ifelse(titanic$age <= 59, "Adult", "Senior")))

# 4
aggregate(Fare ~ Pclass + Survived, data = titanic, mean)

# 5
fb %>% group_by(Type) %>% summarise(avg_likes = mean(like, na.rm = TRUE))


#Handling Missing Values
# 1
colSums(is.na(titanic))

# 2
titanic$Age[is.na(titanic$Age)] <- median(titanic$Age, na.rm = TRUE)

# 3
titanic <- titanic[!is.na(titanic$Embarked), ]

# 4
lung$LungCap[is.na(lung$LungCap)] <- mean(lung$LungCap, na.rm = TRUE)

# 5
# Listwise deletion – remove entire row with any missing value
# Pairwise deletion – use available data for each calculation
# Mean/Median imputation – replace missing values with mean or median


#Exploratory Data Analysis (EDA)
# 1
hist(titanic$Age, main = "Histogram of Age", col = "lightblue")

# 2
barplot(table(titanic$Pclass), main = "Passenger Count by Class", col = "orange")

# 3
boxplot(LungCap ~ Gender, data = lung, main = "Lung Capacity by Gender", col = "pink")

# 4
plot(fb$like, fb$comment, main = "Likes vs Comments", xlab = "Likes", ylab = "Comments")
hist(fb$share, main = "Histogram of Shares", col = "lightgreen")

# 5
pie(table(titanic$Survived), main = "Survivors vs Non-Survivors")


#Detecting and Handling Outliers
# 1
boxplot(titanic$Fare, main = "Fare Boxplot")
boxplot(Age ~ Survived, data = titanic, main = "Age by Survival")
# Observation: Compare spread visually

# 2
boxplot(fb$like, main = "Facebook Likes Boxplot")
boxplot(fb[, c("like", "share", "comment")], main = "Likes, Shares, Comments Comparison")
# Observation: Identify metric with highest variation


#IQR Method
# 3
Q1 <- quantile(titanic$Fare, 0.25, na.rm = TRUE)
Q3 <- quantile(titanic$Fare, 0.75, na.rm = TRUE)
IQR_val <- Q3 - Q1
lower <- Q1 - 1.5 * IQR_val
upper <- Q3 + 1.5 * IQR_val
sum(titanic$Fare < lower | titanic$Fare > upper, na.rm = TRUE)

# 4
Q1_age <- quantile(titanic$Age, 0.25, na.rm = TRUE)
Q3_age <- quantile(titanic$Age, 0.75, na.rm = TRUE)
IQR_age <- Q3_age - Q1_age
lower_age <- Q1_age - 1.5 * IQR_age
upper_age <- Q3_age + 1.5 * IQR_age
sum(titanic$Age < lower_age | titanic$Age > upper_age, na.rm = TRUE)

# Replace outliers (capping)
titanic$Age[titanic$Age < lower_age] <- lower_age
titanic$Age[titanic$Age > upper_age] <- upper_age

# 5
Q1_lung <- quantile(lung$LungCap, 0.25)
Q3_lung <- quantile(lung$LungCap, 0.75)
IQR_lung <- Q3_lung - Q1_lung
lower_lung <- Q1_lung - 1.5 * IQR_lung
upper_lung <- Q3_lung + 1.5 * IQR_lung

before_mean <- mean(lung$LungCap)
lung_clean <- subset(lung, LungCap >= lower_lung & LungCap <= upper_lung)
after_mean <- mean(lung_clean$LungCap)
before_mean; after_mean

# 6
# Boxplot = visual method (quick and simple)
# IQR method = numeric approach (precise outlier detection)
# Remove outliers – when they are errors
# Cap outliers – when they are extreme but valid values
