library(cmdstanr)
library(rstan)
library(brms)
library(posterior)
library(dplyr)


bivariate_pooled_fit <- readRDS("fits/bivariate_pooled_fit.rds")

bivariate_pooled_refit <- update(bivariate_pooled_fit,
                      control = list(adapt_delta = 0.99, max_treedepth = 12),
                      iter = 4000, warmup = 1000, backend = "rstan")
saveRDS(bivariate_pooled_refit, "fits/bivariate_pooled_refit.rds")

