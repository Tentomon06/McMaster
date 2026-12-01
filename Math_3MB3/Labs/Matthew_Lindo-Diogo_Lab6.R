t_obs <- c(0, 1, 2, 3, 4)
p_obs <- c(2, 4, 9, 14, 17)

SSR <- function(r, K, p_0, t_pred, p_obs) {
  t_sim <- seq(from = 0, to = max(t_pred), by = 1)
  p_sim <- rep(NA_real_, length(t_sim))
  p_sim[1] <- p_0
  
  for (i in seq_len(length(p_sim) - 1)) {
    p_sim[i + 1] <- p_sim[i] +
      r * (1 - p_sim[i] / K) * p_sim[i]
  }
  
  p_pred <- p_sim[t_pred + 1]
  ssr <- sum((p_obs - p_pred)^2)
  return(ssr)
}

Kvec <- seq(from = 14.5, to = 20, by = 0.05)
rvec <- seq(from = 1, to = 2, by = 0.01)

res <- matrix(
  NA,
  nrow = length(rvec) * length(Kvec),
  ncol = 3,
  dimnames = list(NULL, c("K", "r", "SSR"))
)

for (i in seq_along(Kvec)) {
  for (j in seq_along(rvec)) {
    r <- rvec[j]
    K <- Kvec[i]
    
    ssr <- SSR(r, K,
               p_0 = p_obs[1],
               t_pred = t_obs,
               p_obs = p_obs)
    
    res[length(rvec)*(i-1) + j,
        c("K", "r", "SSR")] <- c(K, r, ssr)
  }
}

indx <- which.min(res[, "SSR"])
print(res[indx, "SSR"])

best_par <- res[indx, c("K", "r")]
best_K <- best_par["K"]
best_r <- best_par["r"]

print(best_K)
print(best_r)

t_vals <- seq(0, 6, by = 1)
p_vals <- rep(NA, length(t_vals))
p_vals[1] <- p_obs[1]

for (i in 1:(length(p_vals) - 1)) {
  p_vals[i + 1] <- p_vals[i] +
    best_r * (1 - p_vals[i]/best_K) * p_vals[i]
}

plot(t_vals, p_vals,
     type = "o",
     xlab = "Time step",
     ylab = "Population")

points(t_obs, p_obs, pch = 16, col = "red")

z <- matrix(
  res[, "SSR"],
  nrow = length(rvec),
  ncol = length(Kvec)
)

contour(
  x = rvec,
  y = Kvec,
  z = z,
  nlevels = 30,
  xlab = "Growth factor r",
  ylab = "Carrying capacity K"
)

points(best_r, best_K, pch = 19, col = "red")


wrapped_SSR <- function(par, p_0, t_pred, p_obs) {
  SSR(
    r = par["r"],
    K = par["K"],
    p_0 = p_0,
    t_pred = t_pred,
    p_obs = p_obs
  )
}

optim_fit <- optim(
  par = c(r = 0.5, K = 10),
  fn = wrapped_SSR,
  p_0 = p_obs[1],
  t_pred = t_obs,
  p_obs = p_obs
)

print(optim_fit$par)

r_fit <- optim_fit$par[1]
K_fit <- optim_fit$par[2]

print(r_fit)
print(K_fit)
