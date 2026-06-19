#CLASE CON LIBRO DE COCINA PARA R
library(ggplot2)

#1
# Standard error of the mean,,,, #PRIMERO SE DEBE CREAR UN OBJETO QUE INDIQUE MI BASE DE DATOS
tg <- ToothGrowth
head(tg)

tgc <- summarySE(tg, measurevar="len", groupvars=c("supp","dose"))# LUEGO TENEMOS QUE HACER UN RESUME CON summarySE
tgc    #resumen: (objeto creado que indique la base de datos, measurvare= "variable dependiente", groupvars= c (varible continua 1, variable continua 2, entre comillas)
library(Rmisc)

# Standard error of the mean   #GRÁFICA UNO
ggplot(tgc, aes(x=dose, y=len, colour=supp)) +  #primero pongo la libreria ggplot, luego el resumen, aes(x= variable dsicreta1, y=variable continua, colour=variablediscreta2)
  geom_errorbar(aes(ymin=len-se, ymax=len+se), width=.1) +  #PARA AGREGAR barras de error, se modifica la estética aes, se indican las barras de error  usando ymin y ymax, =len - error estandar (se)
  geom_line() +  #PARA AGREGAR LINEAS
  geom_point() #PARA AGREGAR PUNTOS, punto

#GRÁFICA 2
# The errorbars overlapped, so use position_dodge to move them horizontally
pd <- position_dodge(0.1) # Esto crea un objeto de posición que mueve cada elemento un poco a la izquierda o derecha en el gráfico, para que no se encimen.

ggplot(tgc, aes(x=dose, y=len, colour=supp)) + 
  geom_errorbar(aes(ymin=len-se, ymax=len+se), width=.1, position=pd) +
  geom_line(position=pd) + #esto es para modificar las lineas
  geom_point(position=pd)
pd

#GRÁFICA 3
# Use 95% confidence interval instead of SEM
ggplot(tgc, aes(x=dose, y=len, colour=supp)) + 
  geom_errorbar(aes(ymin=len-ci, ymax=len+ci), width=.1, position=pd) +
  geom_line(position=pd) +
  geom_point(position=pd)

#GRÁFICA 4
# Black error bars - notice the mapping of 'group=supp' -- without it, the error
# bars won't be dodged!
ggplot(tgc, aes(x=dose, y=len, colour=supp, group=supp)) + 
  geom_errorbar(aes(ymin=len-ci, ymax=len+ci), colour="black", width=.1, position=pd) +
  geom_line(position=pd) +
  geom_point(position=pd, size=3)

#CÓDIGO MODIFICADO 

tg <- ToothGrowth
head(tg)

# summarySE provides the standard deviation, standard error of the mean, and a (default 95%) confidence interval
tgc <- summarySE(tg, measurevar="len", groupvars=c("supp","dose"))
tgc

# Standard error of the mean
tgc$dose <- as.factor(tgc$dose)

ggplot(tgc, aes(x = len, y = dose, colour = supp, group = supp)) +
  geom_errorbarh(aes(xmin = len - se, xmax = len + se), height = .1) +
  geom_line() +
  geom_point()
#+++++++++++++++++++++++++++++++++++++
#grafica 2
ggplot(tgc, aes(x = len, y = dose, colour = supp, group = supp)) +
  geom_errorbarh(aes(xmin = len - se, xmax = len + se),
                 height = .1, position = pd) +
  geom_line(position = pd) +
  geom_point(position = pd)
  
#grafica 3
ggplot(tgc, aes(x = len, y = dose, colour = supp, group = supp)) +
  geom_errorbarh(aes(xmin = len - ci, xmax = len + ci),
                 height = .1, position = pd) +
  geom_line(position = pd) +
  geom_point(position = pd)
#grafica 4
ggplot(tgc, aes(x = len, y = dose, colour = supp, group = supp)) +
  geom_errorbarh(aes(xmin = len - ci, xmax = len + ci),
                 colour = "black", height = .1, position = pd) +
  geom_line(position = pd) +
  geom_point(position = pd, size = 3)
