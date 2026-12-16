library(ggplot2)

# Initial Conditions
x0 <- 0.1
y0 <- 1

# Simulation Settings
h <- 0.005
Tmax <- 300

Time <- seq(0, Tmax, by = h)
n <- length(Time)

# Results Matrix
Results <- matrix(0, nrow = n, ncol = 2)
colnames(Results) <- c("x", "y")

Results[1, ] <- c(x0, y0)

# Euler's Method
for (i in 1:(n - 1)) {
  
  x <- Results[i, 1]
  y <- Results[i, 2]
  
  dx <- x - x^3 / 3 - y
  dy <- 0.01 * x
  
  Results[i + 1, 1] <- x + h * dx
  Results[i + 1, 2] <- y + h * dy
}

# Convert Results to Data Frame
Results <- as.data.frame(Results)
Results$Time <- Time

# Time-Series Plot
ggplot(Results, aes(x = Time)) +
  geom_line(aes(y = x, colour = "x")) +
  geom_line(aes(y = y, colour = "y")) +
  labs(
    x = "Time",
    y = "State",
    colour = "State",
    title = "Time-series"
  ) +
  theme_bw()