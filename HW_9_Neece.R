#### Week 9 Homework: Probability and Distributions #####
library(tidyverse)
library(Rlab)

## Objective 1 ##

## Assigning variables
alpha <- 22 ## made up alpha
beta <- -3.2 ## made up beta
x_i <- runif(100, min = 0, max = 10)

## three different values of epsilon, based on three sigma (variance) values
epsilon_i.sig1 <- rnorm(100, mean = 0, sd = 1)
epsilon_i.sig10 <- rnorm(100, mean = 0, sd = 10)
epsilon_i.sig25 <- rnorm(100, mean = 0, sd = 25)
 
## calculating y values from formula  
y_i.sig1 <- alpha+beta*x_i+epsilon_i.sig1
y_i.sig10 <- alpha+beta*x_i+epsilon_i.sig10
y_i.sig25 <- alpha+beta*x_i+epsilon_i.sig25

## putting generated y values into long-form dataframe
data <- data.frame(x = rep(x_i, 3), 
                   y = c(y_i.sig1, y_i.sig10, y_i.sig25), 
                   sigma = as.factor(c(rep(1, 100), rep(10, 100), rep(25, 100))))
## plotting data
ggplot(data) +
  geom_point(aes(x = x, y = y, color = sigma))+
  facet_wrap(~sigma)


### Objective 2 ###

## generating beta distribution probabilities 
heads <- c(1:20) -1
tails <- c(20:1) -1
p_0.55 <- pbeta(0.55, heads, tails, lower.tail = FALSE)
p_0.6 <- pbeta(0.6, heads, tails, lower.tail = FALSE)
p_0.65 <- pbeta(0.65, heads, tails, lower.tail = FALSE)

## putting generated data into dataframe
coin.data <- data.frame(x = rep(1:20, 3), 
                        y = c(p_0.55, p_0.6, p_0.65), 
                        p = as.factor(c(rep(0.55, 20), rep(0.6, 20), rep(0.65, 20))))

## plotting probabilities
ggplot(coin.data)+
  geom_line(aes(x = x, y = y, color = p))
                        