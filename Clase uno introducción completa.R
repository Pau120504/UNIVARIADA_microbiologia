.#NOTITAS comentarios depues de las funciones
plot()
citation() #para saber como citar R
objeto1 <- 0:120 #para poner un objeto se pone el nombre del objeto la flechita y los valores de los cuales va el objeto : es para indicar el intervalo
#despues de poner el onjeto hay que imprimirlo
print(objeto1) #EL TITULO DEL OBJETO SIEMBRE DEBE DESCRIBIR LO QUE ES NUESTRO OBJETO
nombres <- "Emiliano" #un solo nombre entre paréntesis
#para poner caracteres/letras se usan "
nombres_hombres <- c ("Emiliano", "Alberto", "Victor", "Samuel")#un grupo de nombres
nombres_amigas <- c ("Maru","Liz","Melanie")#
#objetos numéricos (nombre del objeto, flecha y el rango númerico entre puntos :)
#objetos de letras como nombres (objeto,flecha, c, parentesis y entre comillas los nombres
#para remover objetos de utiliza rm se pone entre paréntesis lo que se requiere remover ejemplo: rm(paulina)
comida <- c (3, 37, 86, 70, 99.4) #creando un vector y se puede imprimir 
letritas <- c ("a", "b", "c","d")
print(letritas)
print(comida)
#para dar la longitud de un objeto se uriliza length y entre paréntesis el objeto del que se quiere saber la longitud 
#para sabe rel tipo de elementos que contiene un objeto ejemplo "letritas" 
#para saber 
#coercion para forzar /manipular la lectura de alguna variable se escribe así as.character de manera explícita is.character de manera implícita
#es decir, para forzar que abra y lei una variable como discreat aunque en la base de datos sea continua
#para instalar paquetes
install.packages("ggplot2")
#los argumentos de una función está separada por comas y van en orden
#para cargar un paquete se pone library(el paquete deseado)#siempre que se inicie sesión en R se deben cargar la librerías que se quieren usar
library(ggplot2)
#para tener una base de datos de R, simpre vamos a utlizar chickweight
library(help="datasets")#para utilizar chickweight se pone chickweight y se corre
ChickWeight
#para saber más información de la estructura de la base de datos se uttiliza  str y entre paréntesis los datos a usar
str(ChickWeight)#las observaciones son los renglones y las variables las columnas, el signo $ significa ubicar que dentro de esa columna hay diferentes columnas con valores
#en el caso de chickweight hay categorías que ubican como  discretas en lugar de  continua como el caso de las dietas
head(ChickWeight)#me da el encabezado las primeras 6 líneas de datos
tail (ChickWeight)#me da la cola de los datos, lo últimos 6 datos
names (ChickWeight)#da los nombres de las categorías de tu BASE DE DATOS
head(`datos_bioest_2025...Hoja.1.(1)`)
tail(`datos_bioest_2025...Hoja.1.(1)`)
#las comillas son para palabras/caracteres, es decir si se corre esa palabra se va a poner
head(datos)
str(datos)#me da la estructura de mi base de datos
class(datos)# ME DICE EL TIPO DE "FUENTE" DE MIS DATOS
familia <-c("Lucia","Emmanuel","Pablo", "Paola")
colores <-c("rojo", "azul","rosa","amarillo")
edadesfamilia<-c(62,29,30,19)
materiasfavoritas<-c("simbiosis microbiana","Biología celular")
#se utliza lenght para conocer el numero de elementos 
length(familia)

