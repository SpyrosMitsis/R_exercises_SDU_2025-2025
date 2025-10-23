fa <- function(n) {
	if (!is.numeric(n) || length(n) != 1 ||  n < 0 || n != floor(n)) {
		return("error")
	}
	fact <- 1
	for (i in 1:n) {
		fact <- fact * i
	}
	return(fact)
}

fa(170)
