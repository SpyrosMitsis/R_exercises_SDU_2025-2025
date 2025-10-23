pf <- function(f, a, b, n){
	step_size <- (b - a) / n
	x <- a + ((1:n)-1) * step_size
	y <- f(x)
	return 
}

