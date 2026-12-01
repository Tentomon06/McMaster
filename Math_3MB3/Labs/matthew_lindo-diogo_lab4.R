A <- matrix(c(0, 0.5, 4, 0), nrow = 2, ncol = 2)
            
t_vals <- seq(1, 10, by = 1)

popn <- matrix(rep(NA, times = 2*length(t_vals)), nrow = 2, ncol = length(t_vals))

popn[,1] <- c(4, 2)

for (t in 2:length(t_vals)) {
  popn[,t] <- A%*%popn[,t-1]
}

plot(t_vals, popn[1,], type = "o", col = "red", xlab = "Time step",
       ylab = "Population size", main = "Population of Rabbits")

points(t_vals, popn[2,], type = "o", col = "blue")

legend("topleft", legend = c("juvenile rabbits", "adult rabbits"),
       col = c("red", "blue"), lty = 1, pch = 1