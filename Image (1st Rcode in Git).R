x <- y <- seq(-2, 2, length.out = 1200)
c <- outer(x, y, function(a, b) complex(real = a, imaginary = b))
z <- c
nM <- matrix(0, length(x), length(y))

for (i in 1:60) {
  z <- z^2 + c
  nM[nM == 0 & abs(z) > 2] <- i
}

image(x, y, nM, col = hcl.colors(50, "Inferno"), useRaster = TRUE)
