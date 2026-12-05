library(dlnm)
library(splines)
library(mixmeta)


# Requires contiguous observations in chronological order for each city.
# Must verify calendar conventions, completeness, and any missing weeks against the original weekly aggregation code.

final_weekly_data <- final_weekly_data[order(final_weekly_data$locationID,
                                             final_weekly_data$year,
                                             final_weekly_data$week_of_year), ]

outcomes <- c('all', 'cvd', 'resp')
maxlag_list <- 4:96
n_knots_lag <- 3
df_year <- 4
df_week <- 6
df_temp <- 4
locations <- unique(final_weekly_data$locationID)
results <- list()

for (id in locations) {
  dat <- final_weekly_data[final_weekly_data$locationID == id, ]
  for (outcome in outcomes) {

    if (all(is.na(dat[[outcome]]))) next
    dat$y <- dat[[outcome]]

    for (maxlag in maxlag_list) {

      cb_x <- crossbasis(dat$pop_wt_max_inun_depth_m,
                         lag = c(0, maxlag),
                         argvar = list(fun = 'lin'),
                         arglag = list(fun = 'ns', knots = logknots(maxlag, n_knots_lag)))

      # Main model
      form <- y ~ cb_x + ns(tmean, df = df_temp) + ns(year, df = df_year) +
        year:ns(week_of_year, df = df_week)

      model <- glm(form, family = quasipoisson(), data = dat)
      key <- paste(id, outcome, maxlag, sep = '|')

      reduced <- crossreduce(cb_x, model, type = 'overall', at = 1, cen = 0)

      beta <- coef(reduced)
      V <- vcov(reduced)

      par <- c(beta, mixmeta::vechMat(V))
      names(par) <- c(paste0('coef', seq_along(beta)),
                      paste0('vcov', seq_len(length(par) - length(beta))))

      qaic <- -2 * sum(dpois(model$y, model$fitted.values, log = TRUE)) +
        2 * summary(model)$df[3] * summary(model)$dispersion

      results[[key]] <- data.frame(locationID = id, outcome = outcome, maxlag = maxlag,
                                   as.list(par), QAIC = qaic, check.names = FALSE)
    }
  }
}

location_coef <- do.call(rbind, results)
rownames(location_coef) <- NULL

