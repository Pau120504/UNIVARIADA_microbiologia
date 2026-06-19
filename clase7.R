#CLASE7
library(ggplot2)
library(Rmisc)
#COMPARANDO PROMEDIOS DE UNA, DOS O MÁS MUESTRAS- CLASE 21/10/2025
#JUEVES 6 EXAMEN, ANALISIS ESTADIS, TABLAS DE CONTINGENCIA, REGRESION LINEAL CUADRATICA Y MULTIPLE, p
#ANOVAS Y ARCOVAS, PARCIAL 3
#EN ESTADÍSTICA IMPORTA SI SON LAS VARIABLES CONTINUAS O CONTINUAS
#VARIABLE DEPENDIENTE SIEMPRE EN EL EJE Y, EN EL X LAS INDEPENDIENTES
#CUANDO LAS INDEPENDIENTES SON DISCRETAS SE LES LLAMA FACTORES
#CUANDO LA DPENDIENTE Y LA INDEPENDIENTE SON CONTINUAS SE HACE UNA REGRESIÓN LINEAL LINEAL, CUADRÁTICA (CURVA), MÚLTIPLE CUANDO TIENES DOS VARIABLES 
#CUANDO NUESTRA VARIABLE INDPENEDIENTE ES DISCRETA Y LA DEPENDIENTE ES CONTINUA
#PRUEBA DE HIPÓTESIS DE UNA MUESTRA: prueba t; prueba de hipótesis de dos muestras: prueba t; prueba de hipótesis de tres muestras: ANOVA
#para la prueba de t de una sola muestra #HO: mu=0
#Ho DIFERENTE DE 0   #buscar formula

#prueba con dos muestras
#ho= mu1=mu2
#Ho=mu1 es diferente de mu2

#prueba con 3 muestras
#Ho: mu1=mu2=mu3
#la hipótesis alternativa puede ser cualquier otra opción de combinación  de Ha

#PRUEBA DE t CON UNA MUESTRA
t.test(datos$height)
#al correr eso, me da el valor de t, df (grados de libertad) = el número de valores que tenemos -1
#luego el valor de p, intervalo de confianza y el promedio de valores que es diferente de 0
# el valor de t nos dice el resultado de su formula, mientras mas chico el valor de t es menos significativo, porque eso aumenta el valor de p

#pruebas de hipótesis con dos muestras (es la misma variable pero con dos datos)
#muestra 1= altura de mujeres, PUEDO CREAR UN OBJETO O USAR LA FUNCIÓN
#muestra 2= altura de mujeres


#LA PRUEBA DE t ES PARA COMPARAR LOS PORMEDIOS DE DOS MUESTRAS-2 VARIABLES
#t.test(x ~ y, data)
t.test(height ~ gender, datos) #usamos la variable continua ~ la categórica, la base de datos
t.test(Time2School ~ micro_1stChoice, datos)
names(datos)

fig3 <- ggplot(datos, aes (x=Time2School))+ #Ahora para un boxplot, lo hice con la columna de Time2School
  geom_boxplot()
print (fig3) 

fig1 <- ggplot (datos, aes(x=micro_1stChoice, y= Time2School))+
  geom_boxplot()
print(fig1)


tapply(datos$Time2School, datos$micro_1stChoice, median, na.rm = TRUE) #Esto es para sacar la mediana de ambas variables en conjunto de CH
aggregate(Time2School ~ micro_1stChoice, data = datos, median) #igual con CHATGPT

fig2 <- boxplot(datos$micro_1stChoice ~ datos$Time2School)
fig2

#BARRAS CON ERROR
resumen <- summarySE(datos, measurevar = "height", groupvars = "gender") #measurevar= variable continua, gropuvars= variable discreta
resumen
plot2 <- ggplot (resumen, aes(x= gender, y=height))+  #x= variable discreta, y=variable continua
  geom_bar(stat= "identity")+ 
  geom_errorbar(aes(ymin= height - se, ymax= height + se), width= 0.5)+ #para marcar el límite superior y el inferior, width= para cambiar el tamaño de las barras de error
  annotate ("text", x= 1, y=180, label= "*", size= 8, colour= "purple") + #ambos annotate es para modificar la posición, tamaño y color de la marca de error
  annotate ("text", x=2, y=180, label=  "*", size= 8, colour= "purple")
print(plot2)

#BARRAS CON ERROR  
resumen <- summarySE(datos, measurevar = "height", groupvars = "gender")
resumen
plot3 <- ggplot (resumen, aes(x= gender, y=height))+
  geom_bar(stat= "identity")+ 
  geom_errorbar(aes(ymin= height - se, ymax= height + se), width= 0.5)+
  annotate ("text", x= 1.5, y=180, label= "*", size= 8, colour= "grey")
print(plot3) 

  
resumen <- summarySE(datos, measurevar = "height", groupvars = "gender")
resumen
plot5 <- ggplot (resumen, aes(x= gender, y=height, fill = gender))+
  geom_bar(stat= "identity")+ 
  geom_errorbar(aes(ymin= height - se, ymax= height + se), width= 0.5)+
  annotate ("text", x= 1.5, y=180, label= "*", size= 8, colour= "darkred")+
  scale_fill_manual(values= c ("femenino"= "red", "masculino"= "lightblue"), name= "Género")+
  xlab("Género") +
  ylab("Estatura")+
  theme(axis.title.x = element_text(size= 20), axis.title.y = element_text(size=20),
        axis.text = element_text(size=16), legend.text = element_text(size=13), legend.title = element_text(size=13),
        legend.position = "right")+
  theme(panel.background = element_rect(fill="white", colour="black"),
        panel.grid.minor = element_blank (),
        panel.grid.major = element_blank (),
        plot.background = element_rect (fill= NA))

print(plot5) 


#PARA HACER UNA BASE DE DATOS MANUAL Y CORTA--------------------IMPORTANTE
absorbancia <- data.frame(
  Concentración = c(0, 0.05, 0.1, 0.2, 0.4, 0.8, 1),
  Absorbancia = c(0,0.005, 0.025, 0.102, 0.298, 0.723, 1.080))
absorbancia
#REGRESIÓN LINEA
regresion <- lm (Absorbancia ~ Concentración, data = absorbancia)
summary(absorbancia)  
print(regresion)

#------------------------
#regresión lineal para PRÁCTICA DE BIOQUÍMICA
regresion1 <- ggplot(data=absorbancia, aes (x= Concentración, y= Absorbancia))+
  geom_point(colour= "black", size= 2)+ #modificación de puntos
  geom_smooth(colour= "white",method = lm, se = FALSE, fullrange = TRUE)+ #modificar linea
  xlab ("Concentración de glucosa") +
  ylab ("Absorbancia") +
  theme (axis.title.x = element_text(size=20), axis.title.y = element_text(size=20),
         axis.text = element_text(size=16), legend.text = element_text(size=13), legend.title = element_text(size=13),
         legend.position = "right")+
  theme (panel.background = element_rect(fill="pink3", colour= "black"), #modificar fondo
         plot.background = element_rect(fill= NA))
print(regresion1)

Rcu <- lm (Absorbancia ~ Concentración, absorbancia)
summary(Rcu)
print(Rcu)

#OTRO INTENTO  

regresion2 <- ggplot(data=absorbancia, aes (x= Concentración, y= Absorbancia))+
  geom_point(colour= "black", size= 2)+
  geom_smooth(colour= "blue",method = lm, se = FALSE, fullrange = TRUE)+
  xlab ("Concentración de glucosa") +
  ylab ("Absorbancia") +
  theme (axis.title.x = element_text(size=20), axis.title.y = element_text(size=20),
         axis.text = element_text(size=16), legend.text = element_text(size=13), legend.title = element_text(size=13),
         legend.position = "right")+
  theme (panel.background = element_rect(fill="white", colour= "black"),
         panel.grid.minor = element_blank(),
         panel.grid.major = element_blank(),
         plot.background = element_rect(fill= "beige")) #para cambiar el fondo general
print(regresion2)

Rcu2 <- lm (Absorbancia ~ Concentración, absorbancia)
summary(Rcu)
print(Rcu2) #ESTO ES PARA SACAR EL VALOR DE P, R², R² AJUSTADA
  
library(ggplot2)  
library(Rmisc)  

#------------------------------------
figura1 <- ggplot(data = datos, aes(x= gender, y=height))+ #en boxplot no se hace summarySE, en una gráfica de barras necesariamente se tiene que hacer un resumen
  geom_boxplot()+
  annotate ("text", x= 1.5, y=180, label= "*", size= 8, colour= "red")#el annotate es para poner la etiqueta que dice que si hay una diferencia
print(figura1)
   names(datos)
   
#en las barras que que son varos niveles y hay diferencia es cuando se usa letra, cuando solo tienes dos barras es cuando se usa *
  
 