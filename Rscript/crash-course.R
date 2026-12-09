## ----------------------------------------------------------
print("Hello World")
## ----------------------------------------------------------
2 + 2
2 - 2
4 * 3
10 / 2


## ----------------------------------------------------------
2 + 2 *3
2 + (2 * 3)
(2 + 2) * 3


## ----------------------------------------------------------
pi
sin(pi/2)
cos(pi)
tan(2)
log(1)




## ----------------------------------------------------------
x <- 10
x <- 12
myNumber <- 25
x
myNumber


## ----------------------------------------------------------
sqrt(myNumber)


## ----------------------------------------------------------
x + myNumber


## ----------------------------------------------------------
x <- 21
x


## ----------------------------------------------------------
x <- myNumber
x

y <- x + myNumber;
y
myNumber <- myNumber + sqrt(16)
myNumber
sin(x)


## ----------------------------------------------------------
seq(from = 3, to = 20, by = 4)
haha <- seq(3, 20, 4)


## ----------------------------------------------------------
## this will produce a random set of numbers, so everyone will get a different set of numbers
rnorm(n=100)
?rnorm

## ----------------------------------------------------------
?rnorm


## ----------------------------------------------------------
rnorm(n=10, mean=2,sd=3)
rnorm(10, 2, 3)


## ----------------------------------------------------------




## ----------------------------------------------------------
x <- c(3,4,5,6)
x
class(x)

## ----------------------------------------------------------
x <- 3:6
x


## ----------------------------------------------------------
x[1]
x[4]


## ----------------------------------------------------------
x <- 1:10
y <- x*2
y
z <- x^2
z
x + y
hehe <- x + y
hehe
## ----------------------------------------------------------
x <- c("A","B","C","D")
x

## ----eval=FALSE--------------------------------------------
## ##try and ignore the eval=FALSE on the line above...we'll explain what this means later
## x <- c(A, B, C, D)


## ----echo=FALSE--------------------------------------------
### you don't need to run this code
tt <- try(x <- c(A, B, C, D),silent = TRUE)
cat(tt)


## ----------------------------------------------------------
x <- c(TRUE,TRUE,FALSE)


## ----------------------------------------------------------
x <- c("A","A", "B","B","C")
x == "A"
x != "A"
x <- rnorm(10)
x > 0


## ----------------------------------------------------------
x <- c(1, 2, "three")
x


## ----eval=FALSE--------------------------------------------
## ## RColorBrewer is a package for making nice colours
## library(RColorBrewer)


## ----eval=FALSE--------------------------------------------
#install.packages("RColorBrewer")
library(RColorBrewer)

## ----eval=FALSE--------------------------------------------
getwd()


## ----------------------------------------------------------
file.exists("gapminder.csv")


## ----eval=FALSE--------------------------------------------
## file.choose()


## ----------------------------------------------------------
gapminder <- read.csv("gapminder.csv")
class(gapminder)

## ----------------------------------------------------------





## ----eval=FALSE--------------------------------------------
View(gapminder)
dim(gapminder)

## ----------------------------------------------------------
test <- read.delim("gapminder.csv")
head(test)
dim(test)


## ----eval=FALSE--------------------------------------------
## gapminder$country
## 
## 


## ---- echo=FALSE-------------------------------------------
countries <- gapminder$country
countries[100]

## ----------------------------------------------------------
summary(gapminder)


## ----------------------------------------------------------



## ----eval=FALSE--------------------------------------------
## gapminder[1,2]
## gapminder[2,1]
## gapminder[c(1,2,3),1]
## gapminder[c(1,2,3),c(1,2,3)]


## ----eval=FALSE--------------------------------------------
## gapminder


## ----eval=FALSE--------------------------------------------
## gapminder[1,]
## gapminder[,1]


## ----eval=FALSE--------------------------------------------
## gapminder[1:3,1:2]
## gapminder[seq(1,1704,length.out = 10),1:4]


## ----------------------------------------------------------
head(gapminder)


## ----eval=FALSE--------------------------------------------
## gapminder[1:3]


## ----eval=FALSE--------------------------------------------
gapminder$lifeExp < 40


## ----eval=FALSE--------------------------------------------
gapminder[gapminder$lifeExp < 40, ]


## ----eval=FALSE--------------------------------------------
gapminder[gapminder$lifeExp < 40, 1:4]


## ----------------------------------------------------------
gapminder[gapminder$country == "Zambia",]



## ----eval=FALSE--------------------------------------------
## gapminder[grep("land", gapminder$country),]


## ----eval=FALSE--------------------------------------------
gapminder[gapminder$country == "Zambia" | gapminder$country == "Zimbabwe",]
gapminder[gapminder$country %in% c("Zambia","Zimbabwe"),]


## ----echo=FALSE--------------------------------------------
head(gapminder[gapminder$country == "Zambia" | gapminder$country == "Zimbabwe",])


## ----------------------------------------------------------
gapminder[gapminder$country == "Zambia" & gapminder$lifeExp < 40,]


## ----------------------------------------------------------
gapminder[gapminder$continent != "Europe",]


## ----------------------------------------------------------
tmp <- gapminder
tmp$pop[1:10] <- NA
tmp[tmp$pop < 1e6,]
tmp[which(tmp$pop < 1e6),]


## ----------------------------------------------------------




## ----------------------------------------------------------
gapminder_extra <- gapminder
gapminder_extra$PopInMillions <- gapminder_extra$pop / 1000000
gapminder_extra$lifeExp <- round(gapminder_extra$lifeExp)
gapminder_extra


## ----eval=FALSE--------------------------------------------
## sort(countries)
## sort(countries,decreasing = TRUE)


## ----------------------------------------------------------
leastPop <- gapminder[order(gapminder$pop),]
head(leastPop)


## ----eval=FALSE--------------------------------------------
## gapminder[order(gapminder$year, gapminder$country),]


## ----echo=FALSE--------------------------------------------
head(gapminder[order(gapminder$year, gapminder$lifeExp),])


## ----------------------------------------------------------
byWealth <- gapminder[order(gapminder$gdpPercap,decreasing = TRUE),]
head(byWealth)
write.csv(byWealth, file="dataOrderedByWealth.csv")


## ----echo=FALSE--------------------------------------------

par(mfrow=c(2,2))
barplot(VADeaths, beside = TRUE,
        col = c("lightblue", "mistyrose", "lightcyan",
                "lavender", "cornsilk"), ylim = c(0, 100))
boxplot(len ~ dose, data = ToothGrowth,
        boxwex = 0.25, at = 1:3 - 0.2,
        subset = supp == "VC", col = "yellow",
        main = "Guinea Pigs' Tooth Growth",
        xlab = "Vitamin C dose mg",
        ylab = "tooth length",
        xlim = c(0.5, 3.5), ylim = c(0, 35), yaxs = "i")
boxplot(len ~ dose, data = ToothGrowth, add = TRUE,boxwex = 0.25, at = 1:3 + 0.2,subset = supp == "OJ", col = "orange")
legend(2, 9, c("Ascorbic acid", "Orange juice"),fill = c("yellow", "orange"))
set.seed(14)
x <- rchisq(100, df = 4)
## if you really insist on using hist() ... :
hist(x, freq = FALSE, ylim = c(0, 0.2))
curve(dchisq(x, df = 4), col = 2, lty = 2, lwd = 2, add = TRUE)
pie(c(Sky = 78, "Sunny side of pyramid" = 17, "Shady side of pyramid" = 5),
    init.angle = 315, col = c("deepskyblue", "yellow", "yellow3"), border = FALSE)

par(mfrow=c(1,1))
## ----------------------------------------------------------
hist(gapminder$lifeExp)


## ----------------------------------------------------------
plot(gapminder$pop,gapminder$lifeExp)


## ----------------------------------------------------------
barplot(table(gapminder$continent))


## ----------------------------------------------------------
boxplot(gapminder$gdpPercap ~ gapminder$continent)


## ----echo=FALSE--------------------------------------------
par(mar=c(0.1,0.1,0.1,0.1))
i <- 0:24

x <- floor(i /5) + 1
y <- i %%5

plot(1:10, type="n", xlim = c(1,5), ylim=c(-1,5),axes=F,xlab="",ylab="")
points(x,y,pch=i+1, cex=2)
text(x,y-0.3,i+1)


## ----------------------------------------------------------
plot(gapminder$pop,gapminder$lifeExp,pch=16,
     col="red",ylab="Life Expectancy",
     xlab="Population",main="Life Expectancy trend with population")


## ----------------------------------------------------------
boxplot(gapminder$gdpPercap ~ gapminder$continent,
        col=c("red","orange","green","blue","purple"),
        main="GDP per-continent",
        xlab="Continent",
        ylab="GDP")


## ----------------------------------------------------------
pdf("myLittlePlot.pdf")
barplot(table(gapminder$continent))
dev.off()


## ----------------------------------------------------------
euroData <- gapminder[gapminder$continent == "Europe" & gapminder$year == 2002,]
dim(euroData)


## ----------------------------------------------------------
afrData <- gapminder[gapminder$continent == "Africa" & gapminder$year == 2002,]
dim(afrData)


## ----------------------------------------------------------
plot(euroData$pop, euroData$lifeExp,col="red",
     pch=16,
     xlab="Population",
     ylab="Life Expectancy")


## ----eval=FALSE--------------------------------------------
## points(afrData$pop, afrData$lifeExp,col="blue",pch=16)


## ----echo=FALSE--------------------------------------------
plot(euroData$pop, euroData$lifeExp,col="red",
     pch=16,
     xlab="Population",
     ylab="Life Expectancy")
points(afrData$pop, afrData$lifeExp,col="blue",pch=16)


## ----------------------------------------------------------
nrow(afrData)


## ----------------------------------------------------------
plot(euroData$pop, euroData$lifeExp,col="red",
     pch=16,
     xlab="Population",
     ylab="Life Expectancy",
     xlim=c(0,8e7),ylim=c(30,90))
points(afrData$pop, afrData$lifeExp,col="blue",pch=16)


## ----------------------------------------------------------
library(RColorBrewer)
display.brewer.all(colorblindFriendly = TRUE)



## ----------------------------------------------------------
boxplot(gapminder$gdpPercap ~ gapminder$continent,col=brewer.pal(5,"Set2"),
        main="GDP per-continent",
        xlab="Continent",
        ylab="GDP")


## ----------------------------------------------------------




## ----------------------------------------------------------
subset_afr_eur <- gapminder[gapminder$continent %in% c("Europe", "Africa") & gapminder$year == 2002,]
mycol <- rep("red",nrow(subset_afr_eur))

plot(subset_afr_eur$pop, subset_afr_eur$lifeExp,
     col=mycol,
     pch=16)



## ----------------------------------------------------------
mycol[which(subset_afr_eur$continent == "Africa")] <- "blue"
plot(subset_afr_eur$pop, subset_afr_eur$lifeExp,
     col=mycol,
     pch=16,
     xlab="Population",
     ylab="Life Expenctancy")


## ----------------------------------------------------------
par(mfrow=c(1,2))

plot(euroData$pop, euroData$lifeExp,col="red",
     pch=16,
     xlab="Population",
     ylab="Life Expectancy",
     main="European Countries",
    xlim=c(0,8e7),ylim=c(30,90))

plot(afrData$pop, afrData$lifeExp,col="blue",
     pch=16,
     xlab="Population",
     ylab="Life Expectancy",
     main="African Countries",
    xlim=c(0,8e7),ylim=c(30,90))




## ----------------------------------------------------------
boxplot(gapminder$lifeExp ~ gapminder$continent)


## ----------------------------------------------------------
t.test(euroData$lifeExp,afrData$lifeExp)


## ----------------------------------------------------------
plot(euroData$gdpPercap,euroData$lifeExp)


## ----------------------------------------------------------
cor(euroData$gdpPercap,euroData$lifeExp)
cor(euroData$gdpPercap,euroData$lifeExp)^2


## ----------------------------------------------------------
model <- lm(euroData$lifeExp~euroData$gdpPercap)
plot(euroData$gdpPercap,euroData$lifeExp)
abline(model)
model$coefficients


