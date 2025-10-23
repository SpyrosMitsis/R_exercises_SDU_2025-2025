simpson <- function(f, a, b, n){
	h <- (b - a) / n
	x_n <- a + (0:n) * h
	f_x <- f(x_n)
	coef <- rep(c(4, 2), length.out = n - 1)
	coef <- c(1, coef, 1)
	return(sum((h / 3 * (coef * f_x))))
}
print(simpson(sin, 0, pi, 100000))


trapezoid <- function(f, a, b, n){
	h = (b - a) / n
	x_n <- a + (0:n) * h
	f_x <- f(x_n)
	coef <- rep(2, length.out = n - 1)
	coef <- c(1, coef, 1)
	return(sum((h/2) * (coef * f_x)))
}

print(trapezoid(sin, 0, pi, 1000000))
