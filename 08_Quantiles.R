# Quantiles: we start from a probability level (p0) and look for the value x0 that leaves exactly the share of distribution below it. 

heights <- c(seq(5.1, 9.9, length.out = 10), # 5-10 m
seq(10.1, 14.9, length.out = 20), # 10-15 m
seq(15.1, 19.9, length.out = 40), # 15-20 m
seq(20.1, 24.9, length.out = 20), # 20-25 m
seq(25.1, 29.9, length.out = 10)) # 25-30 m

length(heights)

hist(heights, breaks = seq(5, 30, 5),
main = "Empirical distribution of 100 tree heights",
xlab = "Height (m)")

#computing quantiles
quantile(heights, probs = c(0.25, 0.50, 0.75))

m <- mean(heights)
s <- sd(heights)
m
s


#The theoretical quantiles
qnorm(c(0.25, 0.50, 0.75), mean = m, sd = s)
# These values come from the bell-shaped curve. they derwcribe where % of the trees in the whole forest would fall if the normal model were correct

$ How to determine which value of X has exactly 90.9% of the distribution below it?
qnorm(0.908789, mean  = 100, sd = 15)

# all the variable X such that all the values of X that are higher than 2.5% wualtile and lowe than 97.5% quantile = central 95% interval 

## Confidence intervals 

# confidence interval is an expression of uncertainty. A range of plausible values for the unknown parameter. 95% confidence = if we repeated the sampling, about 95% of those intervals would contain the true value of the parameter. 


## Random numbers from a distribution

# to extract samples from a theoretical distribution: rnorm and rbinorm
set.seed (123)
rnorm(10)

# 10 random values from a normal distribution
rnorm(10, mean=7, sd=5)

# 10 random values from a binomial distribution
rbinorm(10, size=20, prob=0.5)


# Exercise 4: 
# A
set.seed (10)
extract <- rnorm(50, mean=175, sd=7)
m <- mean(extract)
s <- sd(extract)

# 172.6109, 6.064853

# B
hist(extract)

#C
set.seed (10)
extract <- rnorm(5000, mean=175, sd=7)
m <- mean(extract)
s <- sd(extract)
hist(extract)


# Exercise 1
# 1 
# parameters = 120, probability of success is 0.05
n=120
p=0.05
e=120*0.05   # this is what we expect 

#2
x=0:30
prob=dbinom(x, size=n, prob=p)
plot(x, prob, type="h")
#Most probable value is 6, which corresponds with the expected value. for a binormal distirbution, most probable values always correspond with the expected value 
#IF he asks us to find the most probable value without looking at a plot, just do what you did in part 1

#3
x15=0:15
exactly=dbinom(x15, size=n, prob=p)
AtMost=pbinom(x15, size=n, prob=p)

infectoins=data.frame(Infections=x15, Exactly=exactly, AtMost=AtMost)
infectoins
# the probability to have at most 3 infections in a month is 0.14
pbinom(3, size=n, prob=p)
pbinom(8, size=n, prob=p) - pbinom(4, size=n, prob=p)

#4
plot(x, prob, type="h")
abline(v=12, col="red")
1 - pbinom(11, size=n, prob=p)  # at least 12
0.0173026*120 # the first number is the solution to above 
# observing a month like this is very unlikely but not impossible 

#5 
pnew=0.10
exactly2=dbinom(x, size=n, prob=pnew)

plot(x, prob, type="h")
plot(x, exactly2, type="h")

sd1=sqrt(n*p*(1-p))
sd2=sqrt(n*pnew*(1-pnew))
#more variabilioty in the distribution with a higher sd 

1 - pbinom(11, size=n, prob=pnew)  # at least 12




## Exercise 2

# 1
x=seq(40, 250, by=0.5)
y=dnorm(x, mean=90, sd=10)
y2=dnorm(x, mean=150, sd=25)

plot(x, y, type="l", col="blue")
lines(x, y2, col="darkorange")
#no, you cannot chose a value that distinguishes the two groups in the right way 

#2 
abline(v=126, col="red")
1-pnorm(126, mean=90, sd=10) # probability of healthy wrongly classified 
pnorm(126, mean=150, sd=25)  # probability of unhealthy wrongly classified 

#3
cut5=qnorm(0.05, mean=150, sd=25)
# the answer is your new cutoff, means at 108, you will miss at most 5% of people with diabetes. 
abline(v=108.8787, col="green")

#4 
# the cost is that we haver a proportoinal false positive higher than before 
1-pnorm(cut5, mean=90, sd=10)
fp = 1-pnorm(cut5, mean=90, sd=10) 

#5 
9000*fp  # the number of people who would be called back wrongly 
1000*(1-fp)  # correctly tested 


## Exercise 3

# 1
stay <- c(1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 7, 7, 8, 9, 10, 11, 13, 15, 18, 24)
hist(stay, main="Length of stay of 30 patients",
     xlab="Days")

#2 
m=mean(stay)
s=sd(stay)
quantile(stay, probs= c(0.25, 0.5, 0.75))
qnorm(c(0.25, 0.5, 0.75), mean=m, sd=s)

#3
pnorm(0, mean=m, sd=s)
# this is a prpbability for a phenominom that is impossible. The theoretical model cannot be applied completely to this scenerio 

#4
sum(stay<14)/length(stay) 
1-pnorm(14, mean=m, sd=s)  # for theoretical model

#5
# no, it does taccurately describe the scenerio



## Exercise 4
# 1
#binomial distribution, because it is counted by numbers of success 
n=190
p=0.92
e=n*p
k=0:190
prob=dbinom(k, size=n, prob=p)
plot(k, prob, type="h")
abline(v=180, col="red")

#2
1-pbinorm(180, size=n, prob=p)

#3
1-pbinorm(180, size=195, prob=p)
# the manager is wrong because they are only considering the probability of getting exactly 195 people showing up, not the probability of more than 180 showing up 

#4
n_tickets=180:200
pover=1-pbinom(180, size=n_tickets, prob=p)
over=data.frame(tickets=n_tickets, p_overbooking=pover)
view(over)

#5
n*p
n*(1-p)
# the answer is yes 
mu=n*p
sigma=sqrt(n*p*(1-p))

1-pnorm(180, mean=mu, sd=sigma)
# we can approximate 


## Exercise 5
#1
set.seed(1)
sim1=rbinom(120, size=20, prob=0.6)
sim1/20

sim2=rbinom(120, size=200, prob=0.6)



