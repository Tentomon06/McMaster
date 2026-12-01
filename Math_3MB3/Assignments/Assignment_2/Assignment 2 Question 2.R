
# MATH 3MB3 Problem 2

rp <- 0.4
alpha_qp <- 0.5
Kp <- 100
alpha_pq <- 0.25

p0 <- 20
q0 <- 10

t_obs <- c(0, 1, 2, 4, 6, 8, 10, 12)
q_obs <- c(10, 15, 21, 38, 54, 61, 63, 63)

simulate_model <- function(rq, Kq, tmax = 15) {
  
  p <- rep(NA_real_, tmax + 1)
  q <- rep(NA_real_, tmax + 1)
  
  p[1] <- p0
  q[1] <- q0
  
  for (i in 1:tmax) {
    
    p_old <- p[i]
    q_old <- q[i]
    
    p[i + 1] <- p_old + rp * p_old *
      (1 - (p_old + alpha_qp * q_old) / Kp)
    
    q[i + 1] <- q_old + rq * q_old *
      (1 - (q_old + alpha_pq * p_old) / Kq)
  }
  
  return(list(t = 0:tmax, p = p, q = q))
}

SSR <- function(par) {
  
  rq <- par[1]
  Kq <- par[2]
  
  if (rq <= 0 || Kq <= 0) {
    return(1e20)
  }
  
  result <- simulate_model(rq, Kq, max(t_obs))
  
  q_pred <- result$q[t_obs + 1]
  
  ssr <- sum((q_obs - q_pred)^2)
  
  return(ssr)
}

rq_grid <- seq(0.2, 1.0, by = 0.01)
Kq_grid <- seq(60, 100, by = 0.05)

ssr_grid <- matrix(
  NA_real_,
  nrow = length(rq_grid),
  ncol = length(Kq_grid)
)

for (i in seq_along(rq_grid)) {
  for (j in seq_along(Kq_grid)) {
    
    ssr_grid[i, j] <- SSR(
      c(rq_grid[i], Kq_grid[j])
    )
  }
}

best <- which(
  ssr_grid == min(ssr_grid),
  arr.ind = TRUE
)[1, ]

rq_grid_best <- rq_grid[best[1]]
Kq_grid_best <- Kq_grid[best[2]]

cat("GRID SEARCH RESULTS\n")
cat("rq =", rq_grid_best, "\n")
cat("Kq =", Kq_grid_best, "\n")
cat("SSR =", min(ssr_grid), "\n\n")

optim_fit <- optim(
  par = c(0.4, 70),
  fn = SSR,
  method = "Nelder-Mead",
  control = list(
    reltol = 1e-12,
    maxit = 10000
  )
)

rq_optim <- optim_fit$par[1]
Kq_optim <- optim_fit$par[2]

cat("OPTIM RESULTS\n")
cat("rq =", rq_optim, "\n")
cat("Kq =", Kq_optim, "\n")
cat("SSR =", optim_fit$value, "\n")
cat("Convergence code =", optim_fit$convergence, "\n\n")

fit_grid <- simulate_model(
  rq_grid_best, Kq_grid_best, 15
)

fit_optim <- simulate_model(
  rq_optim, Kq_optim, 15
)

plot(
  fit_grid$t,
  fit_grid$p,
  type = "l",
  col = "blue",
  lwd = 2,
  ylim = range(
    fit_grid$p, fit_grid$q,
    fit_optim$p, fit_optim$q,
    q_obs
  ),
  xlab = "Time (t)",
  ylab = "Population Size",
  main = paste0(
    "Grid: rq=", sprintf("%.2f", rq_grid_best),
    ", Kq=", sprintf("%.2f", Kq_grid_best),
    " | optim: rq=", sprintf("%.2f", rq_optim),
    ", Kq=", sprintf("%.2f", Kq_optim)
  )
)

lines(
  fit_grid$t, fit_grid$q,
  col = "red", lwd = 2
)

lines(
  fit_optim$t, fit_optim$p,
  col = "blue", lwd = 2, lty = 2
)

lines(
  fit_optim$t, fit_optim$q,
  col = "red", lwd = 2, lty = 2
)

points(
  t_obs, q_obs,
  col = "black", pch = 16
)

legend(
  "topleft",
  legend = c(
    "Species p - Grid",
    "Species q - Grid",
    "Species p - optim",
    "Species q - optim",
    "Observed q"
  ),
  col = c("blue", "red", "blue", "red", "black"),
  lty = c(1, 1, 2, 2, NA),
  pch = c(NA, NA, NA, NA, 16),
  lwd = c(2, 2, 2, 2, NA),
  bty = "n"
)

contour(
  x = rq_grid,
  y = Kq_grid,
  z = ssr_grid,
  nlevels = 30,
  xlab = "Growth Rate (rq)",
  ylab = "Carrying Capacity (Kq)",
  main = "SSR Contour Plot"
)

points(
  rq_grid_best, Kq_grid_best,
  col = "red", pch = 16, cex = 1.5
)

points(
  rq_optim, Kq_optim,
  col = "blue", pch = 4, cex = 1.5, lwd = 2
)

legend(
  "topright",
  legend = c("Grid Search", "optim()"),
  col = c("red", "blue"),
  pch = c(16, 4),
  bty = "n"
)


cat("FINAL PARAMETER ESTIMATES\n\n")

cat("Grid Search:\n")
cat("rq =", round(rq_grid_best, 2), "\n")
cat("Kq =", round(Kq_grid_best, 2), "\n\n")

cat("optim():\n")
cat("rq =", round(rq_optim, 2), "\n")
cat("Kq =", round(Kq_optim, 2), "\n")
