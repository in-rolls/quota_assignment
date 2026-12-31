root <- "audits/up_returns"
expected <- read.csv(file.path(root, "comparison.csv"))
columns <- c("base", "five", "all")
values <- lapply(columns, function(scenario) {
  load_table <- function(name) {
    read.csv(file.path(root, "results", scenario, paste0(name, ".csv")))
  }
  x <- subset(load_table("uttar_pradesh_transitions"), transition == "2005-2010" & level == "block")
  gap <- with(x, reserved_after_reserved_n / previous_reserved_n -
    reserved_after_unreserved_n / previous_unreserved_n)
  gap <- gap[is.finite(gap)]
  100 * sqrt(mean((gap - mean(gap))^2))
})
actual <- do.call(cbind, values)
stopifnot(identical(dim(actual), c(nrow(expected), 3L)),
          all(is.finite(actual)), max(abs(actual - as.matrix(expected[columns]))) < 1e-7)
print(expected, row.names = FALSE)
