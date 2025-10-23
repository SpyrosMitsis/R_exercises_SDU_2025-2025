myVar <- 42
print(myVar)
myVar2 <- 2

myVar3 <- c(4, 1, 2, 45)
test <- myVar3[2]

res <- mean(c(1, 2, 3))

my_mean <- function(x) {
  tmp <- sum(x)
  tmp <- tmp / length(x)
  return(tmp)
}

list1 <- c(1, 2, 3, 4, 5)
list2 <- c(6, 7, 8, 9)

res1 <- my_mean(list1)
res2 <- mean(list1)

res1
res2


x <- list(y = 1:10)
x <- new.env()
x1