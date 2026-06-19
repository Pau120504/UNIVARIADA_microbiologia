#clase 3 bioestadística
#clase 3 bioestadística
#En esta clase aprendimos a hacer gráficas, histogramas, etc
#Eploración gráfica
#a) histograma

#GRÁFICAS FÁCILES SIN TANTAS LÍENAS DE CÓDIGO Y SIN PERSONALIZAR
#Histograma forma fácil hist (adentro del paréntesis van los argumentos)
hist (datos$height) #(Data $ Columna que se quiere analizar)
print (hist)# imprimir el histograma
hist (datos$length_RFoot)
hist (datos$gender)#no me da un histograma y me marca error porque no es una variable numérica
hist(datos$grades)
hist(datos$like_BioStat) #no me da un histograma y me marca error porque no es una variable numérica

#b)graficar boxplot
boxplot (datos$height)
#se llama  de caja y bigotes porque está un cuadrado y unas líneas que son los bigotes
#la rayaen la caja representa la mediana de la muestra
#la caja se grafica en cuartiles (divida en 4 partes iguales) cada cuartil 
#el espacio entre el primer bigote y el último es el rango de mis datos
boxplot (datos$height, horizontal= TRUE)
#para que lo haga horizontal y no verticales es lo mismo pero boxplot (argumento), horizontal= TRUE)
#EL PRIMER BIGOTE EN EL BOXPLOT HORIZONTAL INDICA EL MÍNIMO Y SI DESPUÉS DE EL ÚLTIMO BIGOTE HAY PUNTOS (REPRESENTAN LOS OUTLAYERS)
#LOS OUTLAYERS REPRESENTAN LOS ÚNICOS VALORES QUE SE SALEN DEL RANGO "NORMAL" DE DATOS LOS CUAL NOS DICE QUE SON VALORES ATÍPICOS, VAN MÍNIMO MÁS ESAS VECES DE LA DESVIACIÓN ESTANDAR, CUANDO SALEN MUCHOS HAY QUE AJUSTAR)

#FORMA DIFÍCIL DE HISTOGRAMAS Y BOXPLOTS (PORQUE SON MÁS LINEAS DE CÓDIGo, usando ggplot2, todas la gráficas que haremos serán en ggplot2)
library (ggplot2)# para ello se tiene que cargar en la libreria ggplot
#12345
#SCRIPT CONTINUA EN CLASE 4 DE ggplot
