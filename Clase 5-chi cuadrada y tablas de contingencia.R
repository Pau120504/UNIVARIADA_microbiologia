#clase 5 Bioestadística

#cada vez que lo guardes verifica que si estén guardados los cambios
getwd()
setwd("C: /Users/Paulina/")
#Analisis de datos y visualización de datos
#Analisis de variables discretas, tipos de análisis
#tablas de contingencia
#frecuencias(proporciones)
#porcentajes

#caracteristicas de los experimentos con datos categóricos
#1. el experimento consta de n ensayos idénticos
#los valores de n1, n2, n3 (conteos) son los que queremos analizar y comparar (esta es la mas importante)
#cuál es la hipótesis?
#Ho: el efecto de las variables es independiente
#Ha. es el efecto de las variables NO es independiente
#cómo se hace el analisis? Através de una tabla de contingencia
#ejemplo: género, sexo: tipo de comida preferida y se hacen los conteos n1, n2, n3
#los observados ya lostenemos, los esperados los tenemos que calcular, suponiendo que todo es al azar, 50%, 50%
#Las tablas de contingencia es un análisis estadístico muy simple "chafa", poco poder estadístico
#tiene poder estadístico porque es sensible al numero de decimales y a valores esperados menores a 5.0
#si nuestro valor es mayo a 5.0 seguramente

#CHI-CUADRADO  Función: chisq.test
#chisq.test{stats} para la x cuadrada (xi cuadrada)
#Crosstbale{gmodels} ese se instala

chisq.test(datos$born_QroCity, datos$like_BioStat)# (data$variable discreta, data$variable discreta2)
names(datos)
print(chisq.test)

install.packages("gmodels")
library (gmodels)# importante, cargarlo en la librería

#tablas de contingencia
CrossTable(datos$born_QroCity, datos$like_BioStat, digits = 10, expected = TRUE, chisq = TRUE)
#crossTable(data$variablecategórica, data$variable categórica, digits= número de decimales que queremos)
#Expected=esperados, ponemos TRUE si queremo que los arroje en la tabla
#chisq= chi-cuadrada, ponemos TRUE si queremos que la calcule

CrossTable(datos$born_QroCity, datos$micro_1stChoice, digits = 10, expected = TRUE, chisq = TRUE)
#los valores encontrados entre los observados y os esperados es casi insignificante de la tabla de contingencia
#lo anterior nos dice que no es dependiente el hecho de que hayan nacido o no en queretaro y que microbiología haya sido su primera opción
#el valor total, la parte del decimal es el resultado el total entre los observados

