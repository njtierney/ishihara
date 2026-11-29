# Do circles intersect the polygon described by (x, y) contours?
# A circle intersects when its centre is inside the polygon, or the polygon
# boundary passes within the circle's radius of the centre.
circles_intersect_polygon <- function(cx, cy, r, x, y, contour) {
  distance <- point_boundary_distance(cx, cy, x, y, contour)
  inside <- points_in_polygon(cx, cy, x, y, contour)
  distance <= r | inside
}

# Minimum distance from each point to the polygon boundary
point_boundary_distance <- function(px, py, x, y, contour) {
  segments <- contour_segments(x, y, contour)
  x1 <- segments$x1
  y1 <- segments$y1
  dx <- segments$x2 - x1
  dy <- segments$y2 - y1

  dist2 <- rep(Inf, length(px))
  for (i in seq_along(x1)) {
    len2 <- dx[i]^2 + dy[i]^2
    if (len2 == 0) {
      d2 <- (px - x1[i])^2 + (py - y1[i])^2
    } else {
      t <- ((px - x1[i]) * dx[i] + (py - y1[i]) * dy[i]) / len2
      t <- pmin(pmax(t, 0), 1)
      d2 <- (px - x1[i] - t * dx[i])^2 + (py - y1[i] - t * dy[i])^2
    }
    dist2 <- pmin(dist2, d2)
  }
  sqrt(dist2)
}

# Is each point inside the polygon? A point is inside when an odd number of
# contours contain it, so holes (like the centre of "o") are excluded.
points_in_polygon <- function(px, py, x, y, contour) {
  crossings <- integer(length(px))
  for (idx in split(seq_along(x), contour)) {
    crossings <- crossings + ray_cast_crossings(px, py, x[idx], y[idx])
  }
  crossings %% 2 == 1
}

# For each point, does a ray extending to the right cross the polygon an odd
# number of times?
ray_cast_crossings <- function(px, py, x, y) {
  n <- length(x)
  inside <- logical(length(px))
  j <- n
  for (i in seq_len(n)) {
    crosses <- (y[i] > py) != (y[j] > py) &
      px < (x[j] - x[i]) * (py - y[i]) / (y[j] - y[i]) + x[i]
    inside <- xor(inside, crosses)
    j <- i
  }
  as.integer(inside)
}

# Edges of each contour, closing each ring back to its first point
contour_segments <- function(x, y, contour) {
  pieces <- split(data.frame(x, y), contour)
  segments <- lapply(pieces, function(piece) {
    n <- nrow(piece)
    next_i <- c(2:n, 1)
    data.frame(
      x1 = piece$x,
      y1 = piece$y,
      x2 = piece$x[next_i],
      y2 = piece$y[next_i]
    )
  })
  do.call(rbind, segments)
}
