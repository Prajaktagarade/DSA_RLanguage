# Load libraries
library(dplyr)
library(ggplot2)

# Load dataset
df <- read.csv("new_data.csv")

# Convert date column
df$Report_Date <- as.Date(df$Report_Date)

# ============================
# 1. Global Total Cases Trend
# ============================

df_daily <- df %>%
  filter(!is.na(Report_Date)) %>%
  group_by(Report_Date) %>%
  summarise(total_cases = sum(Total_Cases, na.rm = TRUE))

ggplot(df_daily, aes(x = Report_Date, y = total_cases)) +
  geom_line(color = "blue") +
  labs(title = "Global COVID-19 Total Cases Trend",
       x = "Date", y = "Total Cases")

# ========================================
# 2. Top 10 Countries by Total COVID Cases
# ========================================

df_country <- df %>%
  filter(!is.na(Country)) %>%
  group_by(Country) %>%
  summarise(total_cases = max(Total_Cases, na.rm = TRUE)) %>%
  arrange(desc(total_cases)) %>%
  slice(1:10)

ggplot(df_country, aes(x = reorder(Country, total_cases), 
                       y = total_cases)) +
  geom_bar(stat = "identity", fill = "red") +
  coord_flip() +
  labs(title = "Top 10 Countries by COVID-19 Cases",
       x = "Country", y = "Total Cases")

# ================================
# 3. Death Rate Distribution
# ================================

df <- df %>%
  mutate(Death_Rate = (Total_Deaths / Total_Cases) * 100) %>%
  filter(!is.na(Death_Rate), is.finite(Death_Rate))

ggplot(df, aes(x = Death_Rate)) +
  geom_histogram(bins = 30, fill = "blue") +
  labs(title = "Distribution of COVID-19 Death Rate",
       x = "Death Rate (%)", y = "Count")

# ===============================================
# 4. Population vs Total Cases (Log Scale Scatter)
# ===============================================

df_log <- df %>%
  filter(Total_Population > 0,
         Total_Cases > 0,
         !is.na(Total_Population),
         !is.na(Total_Cases))

ggplot(df_log, aes(x = Total_Population, y = Total_Cases)) +
  geom_point(alpha = 0.5) +
  scale_x_log10() +
  scale_y_log10() +
  labs(title = "Population vs Total COVID Cases (Log Scale)",
       x = "Population (log)", y = "Total Cases (log)")

# ===============================
# 5. Correlation Matrix
# ===============================

cor_data <- df %>%
  select(Total_Cases, Total_Deaths, Avg_Temp, GDP_Per_Capita, Median_Age) %>%
  na.omit()

cor(cor_data)

# ===============================
# 6. Dataset Summary
# ===============================

summary(df)
