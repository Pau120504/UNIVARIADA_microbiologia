#ANALISIS DE COVARIANZA
#ANCOVA  analysis of covariance = Analaisis de covarianza
#Para fraccionar y analizar la variacion de una variable de respuesta que tiene distribución continua(igual que en anova)
#Busca examinar la contribución relativa de una o varios factores más el efecto de variables continuas que son= COVARIABLES
#covariable= Variable coninua que afecta mi variable de respuetas
#se busca lo mismo que en la anova pero ahora se quiere saber como afecta mi covariable
#modelo= A+Z+Error,    generalemnte x, y, z= letras que representan variables continuas      A= VARIABLE DISCRETA   z= COVARIABLE
# Y= VARIABLE DE RESPUESTA , X= COVARIABLE(CONTINUA)
#EN LA COVARIANZA TENEMO X VS Y CORREGIDO POR LA COVARIABLE QUE ESTÁ EN X.
#EN LA REGRESIÓN MULTIPLE, TENEMOS X VS Y PERO CORREGIDO,(AFECTA) UNA VARIABLE CONTINUA
#SUPUESTOS: LOS MISMO DE LA ANOVA+ lOS FACTORES(tratamientos)NO AFECTAN A LA COVARIABLE

#
fit18 <- aov (peso_seco ~ suelo*frijol + peso_semilla, frijoles_2023)#se hace una anova como inicio: aov(variable continua)
summary(fit18)  #variable de respuesta 
#el efecto de la interaccion del suelo y tipo de suelo, y la combinación
plot(fit18)
summary.lm(fit18) #esto me da 
