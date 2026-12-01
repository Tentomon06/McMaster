# MATH 3MB3 - Part 3
# Option A - Three Person Opinion Model

# Constant Variables
t_vals <- 0:100

a <- 0.2
b <- 0.4

# Case Dependent Variables
eta_vals <- c(0.05, 0.30)
r_vals <- c(0, 0.50)

# Initial Opinion Values
x0 <- -0.8
y0 <- 0.6
z0_vals <- c(0, 0.90)

# Ploting setup
Results <- data.frame()

par(mfrow = c(1, 1))
par(mar = c(5, 4, 4, 2) + 0.1)

# Case number
Case <- 1

# Loops to Plot
for (eta in eta_vals) {
  for (r in r_vals) {
    for (z0 in z0_vals) {
      
      Opinion_1 <- numeric(length(t_vals))
      Opinion_2 <- numeric(length(t_vals))
      Opinion_3 <- numeric(length(t_vals))
      
      Opinion_1[1] <- x0
      Opinion_2[1] <- y0
      Opinion_3[1] <- z0
      
      # Algorithmic Calculation
      for (t in 1:(length(t_vals) - 1)) {
        
        Opinion_1[t+1] <- (1-eta) *
          ((1-a)*Opinion_1[t] + a*Opinion_2[t]) +
          eta*Opinion_3[t]
        
        Opinion_2[t+1] <- (1-eta) *
          (b*Opinion_1[t] + (1-b)*Opinion_2[t]) +
          eta*Opinion_3[t]
        
        Opinion_3[t+1] <- (1-r)*Opinion_3[t] +
          (r/2)*(Opinion_1[t] + Opinion_2[t])
      }
      
      # Ploting
      plot(t_vals, Opinion_1, type = "l",
           col = "blue", lwd = 2,
           ylim = c(-1, 1),
           xlab = "Time (t)",
           ylab = "Opinion Value",
           main = sprintf(
             "Case %d: eta=%.2f, r=%.2f, z0=%.2f",
             Case, eta, r, z0))
      
      lines(t_vals, Opinion_2,
            col = "red", lwd = 2, lty = 2)
      
      lines(t_vals, Opinion_3,
            col = "darkgreen", lwd = 2, lty = 3)
      
      abline(h = 0, col = "gray", lty = 4)
      
      legend("topright",
             legend = c(
               expression(x[t] ~ "(Person 1)"),
               expression(y[t] ~ "(Person 2)"),
               expression(z[t] ~ "(Person 3)")
             ),
             col = c("blue", "red", "darkgreen"),
             lwd = 2,
             lty = c(1, 2, 3))
      
      # Final opinions
      Results <- rbind(Results, data.frame(
        Case = Case,
        eta = eta,
        r = r,
        z0 = z0,
        Final_x = tail(Opinion_1, 1),
        Final_y = tail(Opinion_2, 1),
        Final_z = tail(Opinion_3, 1)
      ))
      
      Case <- Case + 1
    }
  }
}

print(Results, digits = 5)

par(mfrow = c(1, 1))