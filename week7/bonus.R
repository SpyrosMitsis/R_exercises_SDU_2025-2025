sum_of_natural_numbers <- function(number_range){
	n <- 1:number_range 
	return(sum(n[(n %% 3 == 0) | (n %% 5 == 0)]))
}

print(sum_of_natural_numbers(999))

difference_sum_of_squares_square_of_sum <- function(number_range){
	n <- 1:number_range
	return(sum(n) ** 2 - sum(n ** 2))
}

print(difference_sum_of_squares_square_of_sum(100))
