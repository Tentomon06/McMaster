# Graciously provided by my friend and peer Safik Piché
# MATH 3MB3 Final Project
# Part 2 - Adding Attachment to Initial Opinions

# Set parameter values
a_2 <- 0.2
b_2 <- 0.4
u <- -0.8
v <- 0.6
T_max <- 30
t <- 0:T_max

# Attachment values: 0, 0.05, 0.25, 0.75
s <- 0

# Initialize vectors
x_2 <- numeric(length(t))
y_2 <- numeric(length(t))

x_2[1] <- u
y_2[1] <- v

# Recursion relation
for (i in 1:T_max) {
  x_2[i+1] <- (1 - s) * ((1 - a_2) * x_2[i] + a_2 * y_2[i]) + s * u
  y_2[i+1] <- (1 - s) * (b_2 * x_2[i] + (1 - b_2) * y_2[i]) + s * v
}

# Calculate disagreement
d_2 <- x_2 - y_2

# Plot opinions and disagreement
plot(t, x_2, type = "l", col = "blue", lwd = 2,
     ylim = c(-1.5, 1.5),
     xlab = "Time (t)",
     ylab = "Opinion / Disagreement Value",
     main = paste0("Friedkin-Johnsen Model (s = ", s, ")"))

lines(t, y_2, col = "red", lwd = 2, lty = 2)
lines(t, d_2, col = "darkgreen", lwd = 2, lty = 3)
abline(h = 0, col = "gray", lty = 4)

legend("topright",
       legend = c(expression(x[t] ~ "(Person 1)"),
                  expression(y[t] ~ "(Person 2)"),
                  expression(d[t] ~ "(Disagreement)")),
       col = c("blue", "red", "darkgreen"),
       lwd = 2, lty = c(1, 2, 3), cex = 0.8)


# ==========================================================
# Part 2 - Final Disagreement Magnitude vs. s
# ==========================================================

# Parameters and initial conditions
a_2 <- 0.2
b_2 <- 0.4
u <- -0.8
v <- 0.6

T_steady <- 100
s_vals <- seq(0, 1, by = 0.02)
num_abs_d <- numeric(length(s_vals))

# Simulate for each attachment value
for (k in seq_along(s_vals)) {
  
  s <- s_vals[k]
  
  x_sim <- numeric(T_steady + 1)
  y_sim <- numeric(T_steady + 1)
  
  x_sim[1] <- u
  y_sim[1] <- v
  
  for (i in 1:T_steady) {
    x_sim[i+1] <- (1 - s) * ((1 - a_2) * x_sim[i] + a_2 * y_sim[i]) + s * u
    y_sim[i+1] <- (1 - s) * (b_2 * x_sim[i] + (1 - b_2) * y_sim[i]) + s * v
  }
  
  # Final numerical disagreement magnitude
  num_abs_d[k] <- abs(x_sim[T_steady + 1] - y_sim[T_steady + 1])
}

# Theoretical disagreement magnitude
theo_abs_d <- abs(
  (s_vals * (u - v)) /
    (1 - (1 - s_vals) * (1 - a_2 - b_2))
)

# Maximum difference between simulation and theoretical formula
max_diff <- max(abs(num_abs_d - theo_abs_d))

print(paste0(
  "Max difference between numerical and theoretical |d*|: ",
  signif(max_diff, 4)
))

# Plot numerical simulation vs. theoretical disagreement
plot(s_vals, num_abs_d, pch = 16, col = "blue",
     xlab = "Attachment to Initial Opinions (s)",
     ylab = "Final Disagreement Magnitude |d*|",
     main = "Final Numerical |d| vs. Theoretical |d*|")

lines(s_vals, theo_abs_d, col = "red", lwd = 2)

legend("topleft",
       legend = c("Numerical Simulation", "Theoretical |d*|"),
       col = c("blue", "red"),
       pch = c(16, NA),
       lty = c(NA, 1),
       lwd = c(NA, 2),
       bty = "n")