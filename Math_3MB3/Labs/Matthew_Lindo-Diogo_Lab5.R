
b <- 0.005
beta <- 0.75
gamma <- 0.10
N <- 500


I1 <- 45
S1 <- N - I1


t_vals <- 1:200


popn <- matrix(NA, nrow = 2, ncol = length(t_vals))
popn[,1] <- c(S1, I1)


sus_ind <- 1
inf_ind <- 2


for (t in 2:length(t_vals)) {
  
  updated_sus <- (1 - b - (beta/N)*popn[inf_ind,t-1]) *
    popn[sus_ind,t-1] + b*N
  
  updated_inf <- (1 - b - gamma)*popn[inf_ind,t-1] +
    (beta/N)*popn[inf_ind,t-1]*popn[sus_ind,t-1]
  
  popn[,t] <- c(updated_sus, updated_inf)
}


plot(t_vals, popn[sus_ind,], type = "o",
     col = "red", xlab = "Time step",
     ylab = "Number of Individuals",
     main = "SIR simulation",
     ylim = c(0,N))

points(t_vals, popn[inf_ind,], type = "o", col = "blue")

legend("topright",
       legend = c("susceptible", "infected"),
       col = c("red", "blue"),
       lty = 1, pch = 1)



beta <- 0.05


popn <- matrix(NA, nrow = 2, ncol = length(t_vals))
popn[,1] <- c(N - I1, I1)


for (t in 2:length(t_vals)) {
  
  updated_sus <- (1 - b - (beta/N)*popn[inf_ind,t-1]) *
    popn[sus_ind,t-1] + b*N
  
  updated_inf <- (1 - b - gamma)*popn[inf_ind,t-1] +
    (beta/N)*popn[inf_ind,t-1]*popn[sus_ind,t-1]
  
  popn[,t] <- c(updated_sus, updated_inf)
}


plot(t_vals, popn[sus_ind,], type = "o",
     col = "red", xlab = "Time step",
     ylab = "Number of Individuals",
     main = "SIR simulation - Disease-Free",
     ylim = c(0,N))

points(t_vals, popn[inf_ind,], type = "o", col = "blue")

legend("right",
       legend = c("susceptible", "infected"),
       col = c("red", "blue"),
       lty = 1, pch = 1)



Kp <- 1000
rp <- 0.5
p1 <- 400

Kq <- 700
rq <- 0.2
q1 <- 810


alpha_pq <- 0.2
alpha_qp <- -1.3


t_vals <- 1:200


species <- matrix(NA, nrow = 2, ncol = length(t_vals))


species[,1] <- c(p1, q1)


p_ind <- 1
q_ind <- 2


for (t in 2:length(t_vals)) {
  
  p_prev <- species[p_ind,t-1]
  q_prev <- species[q_ind,t-1]
  
  updated_p <- p_prev + rp*p_prev *
    (1 - (p_prev + alpha_qp*q_prev)/Kp)
  
  updated_q <- q_prev + rq*q_prev *
    (1 - (q_prev + alpha_pq*p_prev)/Kq)
  
  species[,t] <- c(updated_p, updated_q)
}


plot(t_vals, species[p_ind,], type = "o",
     col = "red",
     xlab = "Time step",
     ylab = "Number of Individuals",
     main = "Two-species interaction model",
     ylim = c(0,2000))

points(t_vals, species[q_ind,], type = "o", col = "blue")

legend("topright",
       legend = c("species p", "species q"),
       col = c("red", "blue"),
       lty = 1, pch = 1)




cat("Final population of species p:", species[1,200], "\n")
cat("Final population of species q:", species[2,200], "\n")
