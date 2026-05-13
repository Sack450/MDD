datos <- read.table("MATE.txt", header = TRUE) 

head(datos)  

media_mate <- aggregate(MATE ~ GENERO, data = datos, FUN = mean)
desv_mate <- aggregate(MATE ~ GENERO, data = datos, FUN = sd)

media_score <- aggregate(SCORE ~ GENERO, data = datos, FUN = mean)
desv_score <- aggregate(SCORE ~ GENERO, data = datos, FUN = sd)

print("Media de MATE por género:")
print(media_mate)

print("Desviación estándar de MATE por género:")
print(desv_mate)

print("Media de SCORE por género:")
print(media_score)

print("Desviación estándar de SCORE por género:")
print(desv_score)

boxplot(MATE ~ GENERO, data = datos, main = "Calificación MATE por género", col = c("pink", "lightblue"))
boxplot(SCORE ~ GENERO, data = datos, main = "SCORE por género", col = c("pink", "lightblue"))
