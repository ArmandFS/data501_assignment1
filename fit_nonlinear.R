fit_nonlinear <- function(x, y, start_par) {
  
  n <- length(y)
  
  model_type <- start_par$model_type 
  
  print(paste("Model type", model_type))
  
  if (model_type == 'C')
  {
     # initialize
     init_par <- c(start_par$a, start_par$c, start_par$A, start_par$B, start_par$freq)
     
     # number of parameters
     k <- length(init_par)
     
     # objective function
     objective_function <- function(par) {
      y_pred <- predict_model_C(x, par)
      sum((y - y_pred)^2)
      }
    
     # optimize
     result <- optim(init_par, objective_function)
   
     # get model
     result$model <- predict_model_C(x, result$par) 
     
     # AIC
     result$aic <- sum((y - result$model)^2) + 2*k
     
     # BIC
     result$bic <- sum((y - result$model)^2) + k*log(n)    
  }
  result
  
}




