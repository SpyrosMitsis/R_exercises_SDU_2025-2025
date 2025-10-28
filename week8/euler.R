euler <- function(dy_dt, y0, t0, num_of_steps , step_size) {
  
  t <- numeric(num_of_steps + 1)
  y <- numeric(num_of_steps + 1)
  
  t[1] <- t0
  y[1] <- y0
  
  # Euler iteration
  for (i in 1:num_of_steps) {
    y[i + 1] <- y[i] + step_size * dy_dt(y[i], t[i])
    t[i + 1] <- t[i] + step_size
  }
  
  return(data.frame(time = t, y = y))
}

dy_dt <- function(y, t) {
  return(y)
}

y0 <- 1
t0 <- 0
num_of_steps <- 100
step_size <- 0.01

result <- euler(dy_dt, y0, t0, num_of_steps, step_size)

tail(result$y)
plot(result$time, result$y)

