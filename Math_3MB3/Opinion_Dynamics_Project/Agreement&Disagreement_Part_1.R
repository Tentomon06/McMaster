# MATH 3MB3 - Part 1
# Two Person Opinion Model

# Assigning Variables
t_vals <- 0:30

a <- 0.1
b <- 0.15

x0 <- -0.8
y0 <- 0.6

# Defining Vectors
Opinion_1 <- numeric(length(t_vals))
Opinion_2 <- numeric(length(t_vals))
Disagreement <- numeric(length(t_vals))

# Variable assignment
Opinion_1[1] <- x0
Opinion_2[1] <- y0

# Functions
for (t in 1:(length(t_vals) - 1)) {
  
  Opinion_1[t+1] <- (1-a)*Opinion_1[t] + a*Opinion_2[t]
  
  Opinion_2[t+1] <- b*Opinion_1[t] + (1-b)*Opinion_2[t]
  
}

Disagreement <- Opinion_1 - Opinion_2


# Ploting

plot(t_vals, Opinion_1, type = "l", col = "blue", 
     lwd = 2, ylim = c(-1.5, 1),
     xlab = "Time (t)", 
     ylab = "Opinion / Disagreement Value",
     main = paste0("Model Simulation (Case A: a=", a, ", b=", b, ")"))

lines(t_vals, Opinion_2, col = "red", lwd = 2, lty = 2) 



lines(t_vals, Disagreement, col = "darkgreen", lwd = 2, lty = 3) 


abline(h = 0, col = "gray", lty = 4) 

legend("topright",     legend = c(expression(x[t] ~ "(Person 1)"),               expression(y[t] ~ "(Person 2)"),               expression(d[t] ~ "(Disagreement)")),   col = c("blue", "red", "darkgreen"),    lwd = 2, lty = c(1, 2, 3)) 

