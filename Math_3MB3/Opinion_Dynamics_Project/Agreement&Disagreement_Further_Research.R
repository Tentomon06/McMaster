# MATH 3MB3 - Future Research
# 10-Person Opinion Dynamics with Changing Weights

# Parameters
n <- 10
t_vals <- 0:100
s <- 0.25
anger_strength <- 0.05
partner_share <- 0.98

# Initial Opinions
x0 <- c(-0.95, 0.90, -0.80, 0.75, -0.65,
        0.60, -0.50, 0.85, -0.70, 0.95)

# Changing Interaction Weight Function
make_weights <- function(opinions, time) {
  
  # Change discussion partner every 6 rounds
  shifts <- c(1, 5, 2, 9)
  
  shift <- shifts[
    (floor(time / 6) %% length(shifts)) + 1
  ]
  
  W <- matrix(0, nrow = n, ncol = n)
  
  for (i in 1:n) {
    
    partner <- ((i - 1 + shift) %% n) + 1
    
    # Periodic changes in self-weight
    base_self <- 0.02 + 0.08 *
      (1 + sin(2 * pi * time / 12 +
                 2 * pi * (i - 1) / n)) / 2
    
    # Disagreement between individuals
    disagreement <- abs(
      opinions[i] - opinions[partner]
    ) / 2
    
    # Greater disagreement increases self-weight
    self_weight <- min(
      0.95,
      base_self + anger_strength * disagreement
    )
    
    # Distribute weight among other individuals
    W[i, ] <- (1 - self_weight) *
      (1 - partner_share) / (n - 1)
    
    # Greater influence from the dominant partner
    W[i, partner] <- W[i, partner] +
      (1 - self_weight) * partner_share
    
    # Weight assigned to own opinion
    W[i, i] <- self_weight
  }
  
  # Verify matrix weights
  stopifnot(all(W >= 0),
            all(abs(rowSums(W) - 1) < 1e-12))
  
  return(W)
}

# Initialize Models
DeGroot <- matrix(
  0, nrow = length(t_vals), ncol = n
)

Friedkin_Johnsen <- matrix(
  0, nrow = length(t_vals), ncol = n
)

DeGroot[1, ] <- x0
Friedkin_Johnsen[1, ] <- x0

# Record Changing Self-Weights
DG_weights <- matrix(
  0, nrow = length(t_vals) - 1, ncol = n
)

FJ_weights <- matrix(
  0, nrow = length(t_vals) - 1, ncol = n
)

# Model Simulations
for (t in 1:(length(t_vals) - 1)) {
  
  time <- t_vals[t]
  
  # Calculate changing weight matrices
  W_DG <- make_weights(DeGroot[t, ], time)
  
  W_FJ <- make_weights(Friedkin_Johnsen[t, ], time)
  
  # Store changing self-weights
  DG_weights[t, ] <- diag(W_DG)
  FJ_weights[t, ] <- diag(W_FJ)
  
  # DeGroot Model
  DeGroot[t + 1, ] <-
    W_DG %*% DeGroot[t, ]
  
  # Friedkin-Johnsen Model
  Friedkin_Johnsen[t + 1, ] <-
    (1 - s) * (W_FJ %*% Friedkin_Johnsen[t, ]) +
    s * x0
}

# Plotting Setup
cols <- rainbow(n)
person_names <- paste("Person", 1:n)

par(mfrow = c(1, 1))

# DeGroot Model Plot
matplot(t_vals, DeGroot,
        type = "l",
        lty = 1,
        lwd = 2,
        col = cols,
        ylim = c(-1, 1),
        xlab = "Time",
        ylab = "Opinion",
        main = "Ten-Person DeGroot Model: Changing Weights")

legend("topright",
       legend = person_names,
       col = cols,
       lty = 1,
       lwd = 2,
       ncol = 2,
       cex = 0.7,
       bty = "n")

# Friedkin-Johnsen Model Plot
matplot(t_vals, Friedkin_Johnsen,
        type = "l",
        lty = 1,
        lwd = 2,
        col = cols,
        ylim = c(-1, 1),
        xlab = "Time",
        ylab = "Opinion",
        main = "Ten-Person Friedkin-Johnsen: Changing Weights")

legend("topright",
       legend = person_names,
       col = cols,
       lty = 1,
       lwd = 2,
       ncol = 2,
       cex = 0.7,
       bty = "n")

# Changing Self-Weight Plot
weight_times <- head(t_vals, -1)

plot(weight_times, DG_weights[, 1],
     type = "l",
     col = "blue",
     lwd = 2,
     ylim = range(c(0, DG_weights[, 1], FJ_weights[, 1])),
     xlab = "Time",
     ylab = "Self-Weight",
     main = "Changing Self-Weight of Person 1")

lines(weight_times, FJ_weights[, 1],
      col = "red", lwd = 2)
 
legend("topright",
       legend = c("DeGroot", "Friedkin-Johnsen"),
       col = c("blue", "red"),
       lty = 1,
       lwd = 2,
       bty = "n")

# Final Results
Results <- data.frame(
  Person = person_names,
  Initial = round(x0, 4),
  DeGroot = round(DeGroot[nrow(DeGroot), ], 4),
  Friedkin_Johnsen = round(
    Friedkin_Johnsen[nrow(Friedkin_Johnsen), ], 4)
)

print(Results)
