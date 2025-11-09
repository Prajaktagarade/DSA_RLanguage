# Part A
data(mtcars)

# A1
mean(mtcars$mpg); median(mtcars$mpg)
as.numeric(names(sort(table(mtcars$mpg), decreasing=TRUE)[1]))
var(mtcars$mpg); sd(mtcars$mpg); range(mtcars$mpg)

# A2
table(mtcars$cyl)

# A3
hist(mtcars$mpg, freq=FALSE, col="lightblue")
lines(density(mtcars$mpg), col="red")

# A4
boxplot(mpg ~ cyl, data=mtcars)

# A5
summary(mtcars)

# Part B
data(iris)

# B1
x <- seq(mean(iris$Sepal.Length)-4*sd(iris$Sepal.Length),
         mean(iris$Sepal.Length)+4*sd(iris$Sepal.Length), length=100)
y <- dnorm(x, mean=mean(iris$Sepal.Length), sd=sd(iris$Sepal.Length))
plot(x, y, type="l")

# B2
shapiro.test(iris$Sepal.Length)

# B3
set.seed(1)
x <- rbinom(1000, 10, 0.5)
hist(x, col="gray")

# B4
mean(x); var(x); 10*0.5; 10*0.5*0.5

# Part C
t.test(mtcars$mpg, conf.level=0.95)

library(boot)
f <- function(d,i) mean(d[i])
b <- boot(mtcars$hp, f, R=1000)
boot.ci(b, type="bca")

t.test(mpg ~ am, data=mtcars, conf.level=0.95)

# Part D
t.test(iris$Sepal.Length, mu=5.5)
t.test(mpg ~ am, data=mtcars)

titanic <- read.csv("Titanic.csv")
chisq.test(table(titanic$Sex, titanic$Survived))

a <- aov(Sepal.Length ~ Species, data=iris)
summary(a)
TukeyHSD(a)

# Part E
cor(mtcars$mpg, mtcars$hp)
plot(mtcars$hp, mtcars$mpg)
abline(lm(mpg ~ hp, data=mtcars))

cor(mtcars)
cor(iris$Sepal.Length, iris$Petal.Length, method="spearman")

library(arules)
data("Groceries")
rules <- apriori(Groceries, parameter=list(supp=0.01, conf=0.3))
inspect(head(sort(rules, by="lift"), 5))

# Part F
titanic$Sex <- factor(titanic$Sex, levels=c("male","female"))
m1 <- glm(Survived ~ Age + Sex + Pclass, data=titanic, family=binomial)
summary(m1); exp(coef(m1))

m2 <- lm(Petal.Length ~ Sepal.Length, data=iris)
summary(m2)
plot(iris$Sepal.Length, iris$Petal.Length)
abline(m2, col="red")
plot(m2, which=1)

set.seed(1)
k <- kmeans(scale(mtcars[,c("mpg","hp","wt")]), 3)
plot(mtcars$mpg, mtcars$hp, col=k$cluster, pch=19)
