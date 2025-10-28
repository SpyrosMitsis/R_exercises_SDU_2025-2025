newton <- function(f, df, x_0){
     k <- 100
     x <-numeric(k + 1)
     x[1] <- x_0

     for(i in 1:k){
	x[i + 1] <- x[i] - (f(x[i]) /  df(x[i])) 
	if(abs(f(x[i + 1])) <= 1e-8){
		x <- x[1:(i + 1)]
		break
		}
	}
	return(x)
}
f <- function(x){
	f_x <- x ^ 4 - 2 * x
	return(f_x)
}
df <- function(x){
	df_x <- 4 * x ^ 3 - 2
	return(df_x)
}

x_0 <- 4

result <- newton(f, df, x_0)
result
plot(result)
