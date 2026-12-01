r_vals <- seq(-3, 3, by = 0.01)

t_vals <- seq(0, 1000, by = 1)


p_vals <- matrix(
  NA,
  nrow = length(r_vals),
  ncol = length(t_vals)
)


p_0 <- 0.2


p_vals[, 1] <- p_0


for (r_index in 1:length(r_vals)) {
  for (t in 1:(length(t_vals) - 1)) {
    p_vals[r_index, t + 1] <-p_vals[r_index, t] + r_vals[r_index] *(1 - p_vals[r_index, t]) *p_vals[r_index, t]
  }
}

iterations_kept <- 50

plot(
  rep(r_vals[1], iterations_kept),
  tail(p_vals[1, ], iterations_kept),
  xlim = c(-3, 3),
  ylim = c(-0.4, 1.4),
  type = "p",
  xlab = "r",
  ylab = "p"
)

for (r_index in 2:length(r_vals)) {
  points(rep(r_vals[r_index], iterations_kept),tail(p_vals[r_index, ], iterations_kept)
  )
}