quadrant <- function(x, y){
  if(missing(x)) stop("Argument x is required")
  if(missing(y)) stop("Argument y is required")
  
# check for type
  if(!is.numeric(x)){
    stop("Argument x is not a number")
  }
  else if(!is.numeric(y)){
    stop("Argument y is not a number")
  }
  # check if the inputs are scalar
  if (length(x) != 1 || length(y) != 1) {
    stop("Input must be a scalar")
    }

  # check for NA values
  if (is.na(x) || is.na(y)) {
    stop("Input cannot be NA or non-numeric")
  }
  
  # check for origin or just numbers in the axis
  if (y == 0 && x == 0)  {
    stop("The selected output is the origin")
  }
  else if (x == 0) {
    stop("The selected point lies in the x-axis")
  }
  else if (y == 0)  {
    stop("The selected point lies in the y-axis")
  }

  # check the actual quadrant
  if (x > 0 && y > 0) return(1)
  else if (x < 0 && y > 0) return(2)
  else if (x < 0 && y < 0) return(3)
  else if (x > 0 && y < 0) return(4)
}
args <- commandArgs(trailingOnly = TRUE)
x <- as.numeric(args[1])
y <- as.numeric(args[2])

quadrant(x, y)
