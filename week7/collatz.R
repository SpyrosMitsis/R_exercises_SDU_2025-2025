# collatz <- function(n) {
# 	n <- ifelse(n %% 2 == 0, n / 2, 3 * n + 1)
# 	return(n)
# }
# 
# n <- 10
# while(n != 1 && n > 0) {
# 	n <- collatz(n)
# 	print(n)
# }

collatz_vector <- function(n) {
	seq <- n
	while(n > 1){
		n <- ifelse(n %% 2 == 0, n/2, 3 * n + 1)
		seq <- c(seq, n)
	}
	return(seq)
}

collatz_with_recursion <- function(n) {
	if(n ==1 ||  n < 0){
		return()
	}
	else {
		n <- ifelse(n %% 2 == 0, n / 2, 3 * n + 1)
		print(n)
		n <- collatz_with_recursion(n)
	}
}

print("Collatz that returns a vector")
collatz <- collatz_vector(10)
collatz

size <- length(collatz)

print(paste("Collatz done in", size))


# print("Collatz with recursion")
# collatz_with_recursion(10)
