check_size <- function(...) {
  x <- c(...)
  if (!is.numeric(x) || any(!is.finite(x)) || any(x <= 0)) stop("sizes must be above zero", call. = FALSE)
  invisible(TRUE)
}

bed_volume <- function(length_m, width_m, depth_cm) {
  check_size(length_m, width_m, depth_cm)
  length_m * width_m * depth_cm * 10
}

round_bed_volume <- function(diameter_m, depth_cm) {
  check_size(diameter_m, depth_cm)
  pi * (diameter_m / 2)^2 * depth_cm * 10
}

pot_volume <- function(top_cm, bottom_cm, height_cm) {
  check_size(top_cm, bottom_cm, height_cm)
  a <- top_cm / 2
  b <- bottom_cm / 2
  pi * height_cm / 3 * (a^2 + a * b + b^2) / 1000
}

bags_needed <- function(litres, bag_litres) {
  check_size(litres, bag_litres)
  ceiling(round(litres / bag_litres, 9))
}

area_covered <- function(litres, depth_cm) {
  check_size(litres, depth_cm)
  litres / (depth_cm * 10)
}
