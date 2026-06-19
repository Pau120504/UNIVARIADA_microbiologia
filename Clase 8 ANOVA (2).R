#clase 8
#ANOVAS
#NÚMERO DE VÍAS QUE TIENE UNA ANOVA
#FACTOR: VARIABLE INDEPENDIENTE CATEGÓRICA 
#ANOVA DE UNA VÍA  Y~ A + Error , A= variable categórica que puede ser de 2,3, 4 o más niveles
#ANOVA de una vía: MIDE UNA SOLA VARIABLE
#cuando solo tiene dos niveles da igual hacer una prueba de t o ANOVA es lo mismo 

#ANOVA DE DOS VÍAS: MIDE DOS VARIABLES= 2 FACTORES LOS FACTORES ÚNICAMENTE PUEDEN SER DISCRETOS
# Y~A+B + ERROR CUANDO HACES UNA ANOVA DE DOS VÍAS AUTOMÁTICAMENTE ES FACTORIAL COMPLETO. 

#ANOVA DE INTERACCIÓN 
# Y ~ A+B + A*B + ERROR, A*B INDICA  EL PODUCTO DE LA INTERACCIÓN ENTRE A Y B

#ANOVA DE UNA VÍA 
#TABLITA, PRIMERA COLUMNA(SOURCE): FUENTE DE VARIEACIÓN
#SEGUNDA COLUMNA(GRADOS DE LIBERTAD): NÚMERO DE FACTORES-1, EL TOTAL DEBE SER LO QUE SE TIENEN +1 DEL QUE SE QUITÓ
#QUINTA COLUMNA (F)
#Sexta columna (P)= P TIENE QUE SER MENOR O IGUAL A 0.05, SI ES ASÍ SE RECHAZA HIPÓTESIS NULA

#ANOVA DE INTERACCIÓN Y ~ A+B + A*B + ERROR
#LA N= REPLICAS EXPERIMENTALES
#SE HACE EL ANÁLISIS DE VARIANZA
#TABLITA, PRIMERA COLUMNA(SOURCE): FUENTE DE VARIEACIÓN
#SEGUNDA COLUMNA(GRADOS DE LIBERTAD): NÚMERO DE FACTORES-1, EL TOTAL DE RÉPLICAS DEBE SER LO QUE SE TIENEN +1 DEL QUE SE QUITÓ
#TERCERA COLUMNA (MS)
#CUARTA COLUMNA (F)
#QUINTA COLUMNA (F)
#Sexta columna (P)= P TIENE QUE SER MENOR O IGUAL A 0.05, SI ES ASÍ SE RECHAZA HIPÓTESIS NULA
#EL PROMEDIO DE LA FECUNDIDAD ES EL MISMO ENTRE LA DENSIDAD

#LA RAZÓN BIOLÓGICA DE QUE SE HAYA DADO UNA VARIACIÓN ES POR LA PENDIENTE DE LAS RECTAs, para saber si un modelo cumple con los supuestos a fuerza se tiene que graficar
#supuestos: distribución gaussiana, homogeneidad de varianzas, no hay ningún valor que se acerce a la linea de cook
# gráfica normal: los residuales se ajustan a distribución gausiana
#homogeneidad de varianzas   (sacle-location (escala cambiada), residuals vs filted)
#supuestos de la ANOVA:  (NOMAL Q-Q,  scale-location (se cambia la escala de los residuales), residuals vs filted, residuals vs leverage (observaciones que tienen un peso )).
#la distribución de los residuales es homogenea en negativos y positivos, teniendo en cuenta que tenemos pediente de 0
#residuals vs leverage (observaciones que tienen un peso)
#cook distance: valores que jalan el resultado del analisis auellos que se acerca a la linea punteada (linea punteada indica algo raro)

#GRAFICAS  3 O MÁS PROMEDIOS
#ANOVA DE UNA VÍA (UN FACTOR) DATA= CHICKWEIGHT
names(ChickWeight)
ChickWeight
#un factor= (dieta) con cuatro niveles Ho= no hay diferencia de los pesos respecto a las dietas función : aov( variable de respuesta~ Diet)
#se corre el objeto, se hace el summary y el plot del objeto
#si algunpo de los supuestos no se cumple es mejor descartar

fit1 <- aov (weight ~ Diet, ChickWeight )  #Fución: aov
fit1
summary(fit1)
plot(fit1)
names(datos) #la variable de respuesta tienen que ser continuas, el factor tiene que ser 

fit2 <- aov (length_RFoot ~ like_BioStat, datos)
fit2
summary(fit2)
plot(fit2)
#SE TOMA COMO DISTRIBUCIÓN GAUSSIANA  SI SE SALE LIGERAMENTE, SI SE TOMA EN CUENTA Y SE ACEPTA

fit2 <- aov (length_RFoot ~ like_BioStat, datos)
fit2
summary(fit2)
plot(fit2)

names(maiz_datos)

fit4 <- aov (longitud.prom ~ num.hoja, maiz_datos)
fit4
summary(fit4)
plot(fit4)
#Ho= no existe variación entre las medias de los numeros de hoja que influyan en el promedio

fit5 <- aov (d.estomatica ~ corte, maiz_datos)
fit5
summary(fit5)
plot(fit5)

#ANOVA DE DOS VÍAS, MISMA FUNCIÓN: aov (variable continua ~ corte+ num. hoja (se ponen las vias categóticas))
fit6 <- aov (longitud.prom ~ corte + num.hoja , maiz_datos)
fit6
summary(fit6)
plot(fit6)

#ANOVA DE MULTIPLES VIAS- forma de escribir más
fit7 <- aov (longitud.prom ~ corte + num.hoja + corte*num.hoja , maiz_datos)
fit7
summary(fit7)
plot(fit7)

#FORMA DE ESCRIBIR MENOS- ESCRIBIR SIMPLEMENTE LA INTERACCIÓN MULTIPLICADA POR TODOS LOS NIVELES
fit8 <- aov (longitud.prom ~  corte*num.hoja , maiz_datos)
fit8
summary(fit8)
plot(fit8)

##
#ANOVA DE UNA VÍA
iris #GENERO DE FLOR CON VARIAS ESPECIES, EN ESTE CASO 3 ESPECIES
#150 FLORES DEL GENERO IRIS DE TRES ESPCIES DISTINTAS, 50 DE CADA ESPECIE
#SE MIDIÓ EL LARGO Y ACHO DEL LOS PÉTALOS Y CÉPALOS
#SE HACE UNA ANALISIS DE VARIANZA PORQUE TENEMOS CUATRO VARIABLES CONTINUAS Y UNA CATEGÓRICA CON TRES NIVELES
#CREAR UN OBJETO <- FUCIÓN: aov (argumento: variable de  respuesta ~ variable independiente, argumento: base de datos)
fit1 <- aov (Sepal.Length ~ Species, iris)
summary(fit1) #para poder imprimir algo de la anova tenemos que hacer un summary
#cuando uno obtiene el valor de F muy grande hay mas probailidad de que sea significativo. mientras más grande sea F, más chico es el valor de P
# TODO LO QUE NO ES EXPLICADO POR LA ESPECIE SE VA A LOS RESIDUAL
summary.lm (fit1) #esto es para sacra el resumen de una regresion linael para conocer la distribución de los residuales#
#R cuadrada nos dice que tan bueno es mi modelo
#al correr esto vemos que los residuales si se ajustan a una distribución gaussiana
plot(fit1) #el scale location solo cambia la esacala sacando raiz, nos dice si hay homogeneidad de varianzas
#el constant levarge nos dice que datos son jalados por la linea punteada, si no hay ninguna linea punteada, se acepta el supuesto
#HO= mu1=mu2=mu3 las nmedias de la longitud del petalo de las tres especies es igual
#Ha= son varias y nos dice que al menos una media difiere

#solo cuando hay un punto atipico por error se puede quitar pero se tiene que reportar
#cómo se cual Ha debo aceptar? con una prueba a posteriori
#LA ANOVA SOLO ME SIRVE PARA RECHAZAR O ACEPTAR Ho
#prueba a posteriori: TukeyHSD (objeto de mi analisis de una vía) VÍA= LA ESPECIE
TukeyHSD (fit1)
#AL CORRER ESTO NOS DA: las combinaciones de las especies, 
#las diferencias entre la media de una con la otra en las distintas combinaciones
#lwr lower value la diferencia más chiquita 
#upr diferencia mas grande 
#con esta prueba podemos decidir nuestra hipótesis altenativa

#ANOVA DE UNA VÍA
iris #GENERO DE FLOR CON VARIAS ESPECIES, EN ESTE CASO 3 ESPECIES
#150 FLORES DEL GENERO IRIS DE TRES ESPCIES DISTINTAS, 50 DE CADA ESPECIE
#SE MIDIÓ EL LARGO Y ACHO DEL LOS PÉTALOS Y CÉPALOS

#BOXPLOT
fig4 <- ggplot(iris, aes (x= Species, y= Sepal.Length)) +
  geom_boxplot (colour= "black", fill= "pink")+
  annotate ("text", x=1, y=6, label= "a", size=6) +
  annotate ("text", x=2, y=7.2, label= "b", size=6)+
  annotate ("text", x=3, y=8.1, label= "c", size=6)

print (fig4)
names(iris)

aov(mpg ~ model, data)

