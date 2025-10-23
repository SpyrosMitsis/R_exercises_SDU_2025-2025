su <- function(n) {
	sum <- 1
	for(i in 1:n){
		sum <- sum + i
	}
	return(sum)
}

su(10)
