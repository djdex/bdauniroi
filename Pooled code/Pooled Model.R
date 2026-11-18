library(cmdstanr)
library(rstan)
library(brms)
library(posterior)
library(dplyr)


bivariate_pooled_fit <- readRDS("C:/Users/An/Downloads/bivariate_pooled_fit.rds")

bivariate_pooled_fit2 <- update(bivariate_pooled_fit,
                      control = list(adapt_delta = 0.99, max_treedepth = 12),
                      iter = 4000, warmup = 1000, backend = "rstan")
saveRDS(bivariate_pooled_fit2, "C:/Users/An/Downloads/bivariate_pooled_fit2.rds")

