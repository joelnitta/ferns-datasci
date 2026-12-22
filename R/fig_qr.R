# QR code linking to the rendered slides (title slide) -> images/qr-slides.png
# (same approach as joelnitta/ftol_v2_talk R/fig_qr.R)
# Run from the project folder: Rscript R/fig_qr.R
library(qrcode)

url <- "https://joelnitta.github.io/ferns-datasci/"

# Error correction "M" keeps the code small; dark modules on white with a
# quiet zone so it scans well against the photo background
qr <- qr_code(url, ecl = "M")
png("images/qr-slides.png", width = 600, height = 600, bg = "white")
par(mar = rep(0, 4))
plot(qr)
dev.off()
