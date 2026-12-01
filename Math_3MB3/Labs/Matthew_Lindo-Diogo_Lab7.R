
K <- 3
r <- 1
p_0 <- 0.2
h <- 2
tfinal <- 10

exact_sol <- function(time, p_0, r, K) {
  K * p_0 / (p_0 + (K - p_0) * exp(-r * time))
}

t_vals <- seq(0, tfinal, by = h)

exact_vals <- exact_sol(
  time = t_vals,
  p_0 = p_0,
  r = r,
  K = K
)

fp_vals <- rep(NA, times = length(t_vals))
fp_vals[1] <- p_0

for (n in 2:length(t_vals)) {
  fp_vals[n] <- fp_vals[n - 1] +
    h * r * fp_vals[n - 1] *
    (1 - fp_vals[n - 1] / K)
}

plot(t_vals, fp_vals,
     type = "l",
     col = "blue",
     xlab = "Time",
     ylab = "Population Density",
     main = "Forward Euler: Logistic Growth")

lines(t_vals, exact_vals, col = "red")

legend("topleft",
       legend = c("Approximate solution",
                  "Exact solution"),
       col = c("blue", "red"),
       lty = 1,
       lwd = 1)

pop_finder <- function(p_next, p_current, r, K, h) {
  p_next -
    (p_current + h * r * p_next *
       (1 - p_next / K))
}

bp_vals <- rep(NA, times = length(t_vals))
bp_vals[1] <- p_0

for (n in 2:length(t_vals)) {
  
  Res <- uniroot(
    pop_finder,
    interval = c(0, K),
    p_current = bp_vals[n - 1],
    r = r,
    K = K,
    h = h
  )
  
  bp_vals[n] <- Res$root
}

plot(t_vals, bp_vals,
     type = "l",
     col = "blue",
     xlab = "Time",
     ylab = "Population Density",
     main = "Backward Euler: Logistic Growth")

lines(t_vals, exact_vals, col = "red")

legend("topleft",
       legend = c("Approximate solution",
                  "Exact solution"),
       col = c("blue", "red"),
       lty = 1,
       lwd = 1)


h <- 0.1

t_vals <- seq(0, tfinal, by = h)

exact_vals <- exact_sol(
  time = t_vals,
  p_0 = p_0,
  r = r,
  K = K
)

fp_vals <- rep(NA, times = length(t_vals))
fp_vals[1] <- p_0

for (n in 2:length(t_vals)) {
  fp_vals[n] <- fp_vals[n - 1] +
    h * r * fp_vals[n - 1] *
    (1 - fp_vals[n - 1] / K)
}

bp_vals <- rep(NA, times = length(t_vals))
bp_vals[1] <- p_0

for (n in 2:length(t_vals)) {
  
  Res <- uniroot(
    pop_finder,
    interval = c(0, K),
    p_current = bp_vals[n - 1],
    r = r,
    K = K,
    h = h
  )
  
  bp_vals[n] <- Res$root
}

plot(t_vals, fp_vals,
     type = "l",
     col = "blue",
     xlab = "Time",
     ylab = "Population Density",
     main = "Logistic Growth: Euler Methods",
     ylim = c(0, 3.1))

lines(t_vals, exact_vals, col = "red")

lines(t_vals, bp_vals, col = "orange")

legend("topleft",
       legend = c("F Euler",
                  "Exact solution",
                  "B Euler"),
       col = c("blue", "red", "orange"),
       lty = 1,
       lwd = 1)
