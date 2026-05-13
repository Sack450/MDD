# a) Cargar datos desde el archivo .txt
ausencias <- scan("ausencias.txt")  # Reemplaza "ausencias.txt" con tu ruta exacta si es necesario

# Ver datos cargados
print("Datos originales:")
print(ausencias)

# b) Ordenar de menor a mayor
ausencias_ordenadas <- sort(ausencias)
print("Datos ordenados:")
print(ausencias_ordenadas)

# c) Distribución de frecuencias simple
frecuencias <- table(ausencias)
distribucion <- as.data.frame(frecuencias)
colnames(distribucion) <- c("Ausencias", "Frecuencia")

# Mostrar la distribución
print("Distribución de frecuencias:")
print(distribucion)

# Opcional: Guardar resultados en un archivo
write.table(distribucion, "distribucion_frecuencias.txt", row.names = FALSE)