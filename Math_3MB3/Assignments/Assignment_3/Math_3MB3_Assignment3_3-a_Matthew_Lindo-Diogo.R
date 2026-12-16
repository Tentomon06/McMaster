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

# Phase-Plane Plot
ggplot(Results, aes(x = x, y = y)) +
  geom_point(size = 0.4) +
  labs(
    x = "x",
    y = "y",
    title = paste0(
      "Trajectory corresponding to the initial condition (",
      x0, ",", y0, ")"
    )
  ) +
  theme_bw() +
  theme(plot.title = element_text(size = 10))