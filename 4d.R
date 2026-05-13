datos <- read.table("MATE.txt", header = TRUE)

correlacion <- cor(datos$MATE, datos$SCORE)

if (abs(correlacion) > 0.5) {
  modelo <- lm(SCORE ~ MATE, data = datos)
  
  cat("---\n")
  cat(" Modelo de ajuste lineal:\n")
  cat(paste("SCORE =", round(coef(modelo)[1], 2), "+", round(coef(modelo)[2], 2), "* MATE\n"))
  
  X_minimo <- (679 - coef(modelo)[1]) / coef(modelo)[2]
  cat("---\n")
  cat(" Valor requerido de MATE para SCORE = 679:\n")
  cat(paste("X =", round(X_minimo, 2), "\n"))
} else {
  cat("La correlación es débil (|r| ≤ 0.5). No se realiza ajuste lineal.\n")
}

