#para sacar medidas de tendencia central (media y mediana)
numeros <- c (25, 12, 7, 4, 6, 6, 2, 1, 6, 0, 2)
mean(numeros) #pasar sacar la moda
median(numeros) #para sacar la mediana de un vector,un grupo de valores, etc
range(numeros) #para sacar el rango de un vector
min(numeros) #para sacar el valor minimo de un rango de valores/vector
max(numeros) #para sacar el valor máximo de un rango de valores/vector
sum (numeros) #para sumar los valores de mi vector/objeto
#para sacar medidas de tendencia central (media y mediana)
numeros <- c (25, 12, 7, 4, 6, 6, 2, 1, 6, 0, 2)
mean(numeros) #pasar sacar la moda
median(numeros) #para sacar la mediana de un vector,un grupo de valores, etc
range(numeros) #para sacar el rango de un vector
min(numeros) #para sacar el valor minimo de un rango de valores/vector
max(numeros) #para sacar el valor máximo de un rango de valores/vector
sum (numeros) #para sumar los valores de mi vector/objeto
var(numeros)
install.packages("Rmisc") #paquete para 
library(Rmisc)
#deviación estándar, error estándar e intervalo de confianza
#no hay ninguna función para sacar la moda
sd(numeros) #para sacar la desviación estándar
#para sacar el stand error es buscarlo, leer la respuesta y entenderle en lenguaje R
error_estandar <- function (numeros) sd (numeros) / sqrt (length (numeros))
error_estandar (numeros) #función sin código específico
#No existía un código específico para esta función, tuve que buscar la formula en internet y usarla con mi objeto
#para sacar las medidas de tendencia central de una columa de mi base de datos "datos"
mean(height) #error, no lo encuentra porque le estoy pidiendo información de una base de datos que no sabe, no sabe que es una columna y menos en dónde está.
#para eso ponemos el nombre de nuestra base de datos, después $ y luego la columa que queremos que ubique
mean (datos$height)
var (datos$height)
sd (datos$height)
error_estandar <- sd (datos$height) / sqrt (length (datos$height))
print(error_estandar)
# para usar la función summarySE y saber cómo escribirla apoyarnos de ayuda y copiar la información que nos pide
#summarySE(data = NULL, measurevar, groupvars = NULL,na.rm = FALSE, conf.interval = 0.95, .drop = TRUE)
#data, primer argumento el nombre de tu objeto. Measurevar, segundo argumento que es el nombre de la columna
#toda la info está en el help "summarySE"
resumen <- summarySE(data=datos, measurevar = "height",  groupvars = "gender")
print (resumen)
#imprimiendo ese argumento se obtiene N= número de hombres y mujeres, sd= desviación estandar de cada uno
# se= error estandar, ci=intervalo de confinza de cada uno, depués de N nos da el promedio de la columna que elejimos
#en este caso fue height
error_estandar <- sd (datos$height) / sqrt (length (datos$height))
print (error_estandar) #intento 2
