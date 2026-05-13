# 1. Cargar el dataset
# R buscará en tu "Directorio de Trabajo" (Working Directory)
df <- read.csv("SOCR-HeightWeight.csv")

# IMPORTANTE: R suele cambiar los paréntesis o espacios en los nombres de las columnas por puntos.
# Si tu columna se llamaba "Height(Inches)", en R probablemente se llame "Height..Inches."
# Puedes quitar el '#' de la siguiente línea para imprimir los nombres y verificarlo:
# print(colnames(df))

# Cambia df$Height por el nombre exacto que te arroje colnames(df)
columna_pulgadas <- df$Height

# 2. Conversión de Pulgadas a Centímetros
# 1 pulgada = 2.54 cm
df$Altura_cm <- columna_pulgadas * 2.54

# 3. Calcular la probabilidad base (p)
total_personas <- nrow(df)

# sum() con una condición cuenta cuántos valores cumplen la regla (TRUE)
personas_en_rango <- sum(df$Altura_cm >= 170 & df$Altura_cm <= 180, na.rm = TRUE)

# Probabilidad de éxito (p)
p <- personas_en_rango / total_personas

cat("--- ANÁLISIS DEL DATASET ---\n")
cat("Total de registros:", total_personas, "\n")
cat("Personas entre 1.70m y 1.80m:", personas_en_rango, "\n")
cat(sprintf("Probabilidad de éxito (p): %.4f (o %.2f%%)\n", p, p*100))
cat("----------------------------\n")

# 4. Uso de la Distribución Binomial para 1 persona
n <- 1  # Tamaño de la muestra
k <- 1  # Éxitos deseados

# dbinom() es la función en R para calcular la probabilidad binomial exacta P(X=k)
probabilidad_binomial <- dbinom(x = k, size = n, prob = p)

cat("--- DISTRIBUCIÓN BINOMIAL ---\n")
cat(sprintf("La probabilidad binomial de que mida entre 1.70m y 1.80m es: %.4f (o %.2f%%)\n", probabilidad_binomial, probabilidad_binomial*100))