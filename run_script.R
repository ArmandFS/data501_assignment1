# run the main program 
library(ggplot2)
source("fit_nonlinear.R")
source("predict_model_A.R")
source("predict_model_B.R")
source("plot_model.R")
source("pipeline.R")


# load the data
my_data <-read.csv("DATA501_Assignment1_data.csv", row.names = NULL)
head(my_data)
x <- my_data$x
y <- my_data$y

# set initial parameters
start_par <- data.frame(a = c(0.001), b=c(0.0001), c=c(0.1),A=c(0.1),B= c(0.1), freq=c(4.5), model_type=c("B") ) 


# execute the code
#temp <- run_analysis(x,y,start_par)

# visualize the data and the model
#print(temp$plot)

#print out
#print(paste("model B. BIC=",round(temp$bic,3) ," AIC=",round(temp$aic,3)))

# execute the code
seq <- c("A", "B")
for (v in seq)
{
  start_par[7] <- v
  temp <- run_analysis(x,y,start_par)
  # visualize the data and the model
  print(temp$plot)
  #print out
  print(paste("model ",v, " BIC=",round(temp$bic,3) ,
              " AIC=",round(temp$aic,3)))
}