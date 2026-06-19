#yo sé que ggplot está descargado porque al usarlo ponemos el objeto entre parentesis, el primer argumento es la base de datos, después aes que quiere decir estética en inglés, x será la variable que nosotros decidamos
#y será la frecuencia en nuestro histograma
#el signo de más (+) le indicaraá a R que seguiré con la linea de codigo, se posicionará abajo para argumentarle qué tipo de gráfico qur quiero con ggplot2
#LA SEGUNDA LÍNEA ES PARA MODIFICAR EL HISTOGRAMA E INDICAR CÓMO QUIERO MI HISTOGRAMA
fig1 <- ggplot(datos, aes (x= height))+
  geom_histogram()
print (fig1)

fig2 <- ggplot (datos, aes (x= height))+
  geom_histogram (colour="green", fill= "red")
print (fig2)

fig2 <- ggplot (datos, aes (x= height))+ #Este es otro intento pero con otros colores
  geom_histogram (colour="pink", fill= "purple")
print(fig2) #ES EL MISMO, SOLO CAMBIÉ LOS COLORES

fig2_2 <- ggplot (datos, aes (x= Time2School))+ #Este es otro intento pero con otra columna
  geom_histogram (colour="pink", fill= "purple")
print(fig2_2)

fig3 <- ggplot(datos, aes (x=Time2School))+ #Ahora para un boxplot, lo hice con la columna de Time2School
  geom_boxplot()
print (fig3)  

fig4 <- ggplot(datos, aes (x= Time2School)) +
  geom_boxplot (colour= "green", fill= "black")
print (fig4)

fig4_2 <- ggplot(datos, aes (x= height)) +
  geom_boxplot (colour= "purple", fill= "white")
print (fig4_2)
#Ahora para histogramas, podemos decirle el grueso de nuestras columnas, para se usa 
#El argumento usado es binwidth, sería el primer argumento, después color de la línea y al final color del relleno
fig7 <- ggplot(datos, aes (x=Time2School))+
  geom_histogram(binwidth = 35, colour= "orange", fill= ("green"))
print(fig7)

fig8 <- ggplot(datos, aes (x=Time2School))+
  geom_histogram(binwidth = 309, colour= "orange", fill= ("white"))
print(fig8)

#Para hacer density plots
fig5 <- ggplot (datos, aes (x= height))+
  geom_density()
print (fig5)

fig6 <- ggplot (datos, aes (x= Time2School))+
  geom_density(colour = "darkcyan", fill= "cadetblue2")
print (fig6)                          

fig9 <- ggplot (datos, aes (x= grades))+
  geom_density(colour = "darkorchid1", fill= "darkmagenta")
print (fig9)  

#Análisis de datos
#tipos de regresión (regresión lineal, regresión polinomial, regresión multiple, regresión logística) las tres primeras si las veremos, regresión logística no la haremos
#mi Y es mi variable de respuesta, X es mi variable independiente, ambas deben de ser continuas
#modelo <- lm(y ~ x, data = datos) y= variable dependiente/de respuesta, x= variable independiente/predictora
#ESTO ES PARA SABER SI HAY UN IMPACTO DE X EN Y ,Y CUÁNTO IMPACTO HAY
#hacemos un análisis de regresión 1. para describir la relación lineal entre la variable X y la variable Y
#sUPUESTOS DEL ANALISIS
#La varianza en Y es constante
#los residuales del modelo (error) se ajustan a una distribución gaussiana
#IMPORTANTE, lo que debe ajustarse a la distribución gaussiana es el residual del modelo, no a la distribución de nuestro modelo.

#CUÁL ES LA HIPÓTESIS?
#Ho= x NO ES LA CAUSA DE LA VARIACIÓN EN Y , la pendiente de nuestro modelo será 0, se verá una línea recta
#Ha= X si es la causa de la variación en Y, la pendiente será inclinada

#El método de los minimos cuadrados, porque queremos la línea de ajuste que saque los valores mínimos de error, todos los puntos de error se elevan al cuadrado paraeliminar los valores negativos
#Para saber que tanto se ajustan los valores x a y se utiliza la ordenada al origen y la pendiente
# y~ alpha + beta(X) +Error  ESA ES LA ECUACIÓN  "y=α+βx+ε"
#alpha es el intercepto y beta es el efecto de x
#ES DECIR... aplha=intercepto(el valor de y cuando x=0)
#beta= pendiente (cuánto cambia y por cada unidad que cambia x)
#Ejemplo peso= 50 + 0.70 (altura)+ Error, si x =0 automáticamente y=50
#Pendiente= cada que aumenta la altura, también aumenta en promedio el peso

#REGRESIÓN LINEAL, PARA TODO CREAR UN OBJETO, la función para una regresión lineal es lm, el primer es el argumento es la fórmula 
#función lm, primer argumento que es la variable dependiente~variable independiente, base de datos
fit1 <- lm (length_RFoot~height,datos)
summary(fit1)#esto nos da un resume de lo que le pedimos de nuestra base de datos
#el intercepto
names(datos)
library(ggplot2)
names(datos)
fit2 <- lm (length_RFoot ~ height, datos)
summary(fit2)
print(fit2) #la interpretación de este resumen de regresion lineal
#
#En la parte a partir de residual standard error, siempre tiene que ser R cuadrada (mayucusla) 
#El valor de R cuadrada ajustada explica qué tan bueno es el modelo, se espera que sea un valor alto de 0 a 1, mientras mas se acerque a 1 mejor
#en mi caso 0.56 es el valor de mi R cuadrada ajustada, se acerca un 56% a mi otra variable
#Los valores de P solo llevan 4 decimales
#los resultados de un analisis de regresion lineal se escriben asi "variable dependiente= alpha+ beta (VARIABLE INDEPENDIENTE)
#la mejor linea recta de ajuste, es aquella que minimiza la diferencia entre los valores observados y los esperados.
#la linea de juste no necesariamente tiene que ser recta, puede ser una linea curva
#La formula para ajustar la línea curveada es : y=a +B
#el signo que va adeterminar la orientación de la línea  curva es el del término cuadrático
#para la regresión cuadratica es así
fit3 <- lm (length_RFoot ~ poly (height, 2),data= datos)
print(fit3)
summary (fit3)
fit4 <- lm (gender ~ poly (grades, 2), data= datos)
  #y = largo del pie, x= altura
summary(fit5)
print(fit4)
fit5<- lm (grades~ poly (height,2), data=datos) #la x variable independiente es en el eje de las x
#la y es la variable dependiente, es en el eje de las y
# depsués de este signo ~ va la variable independiente
fit6 <- lm (grades ~ height, datos) #regresión lineal 
summary (fit6)
#el valor que con el que nos vamos a guiares con la R ajustada, mientras mas se acerque a 1 o 100% ES MEJOR
#si el valor de p es mas grande que 0.05 se tiene que aceptar Ho
#Si el valor de p es mas chico que  0.05 se rechaza Ho
#REGRESIÓN MÚLTIPLE, se usa cuando hay una variable categórica con dos variables continuas.
fit7 <- lm (length_RFoot ~ height+ gender, data= datos)
print (fit7)
summary (fit7)
#SI EL VALOR DE P ES MENOR A 0.05, SE ACEPTA Ha
#EL VALOR NO TE DICE NADA, SOBRE MAGNITUD NI NADA, SOLO TE DA INFORMACIÓN PARA ACEPTAR O RECHAZAR Ha
#NOS FIJAMOS EN EL VALOR DE R CUADRADA AJUSTADA Y EN EL VALOR DE P



