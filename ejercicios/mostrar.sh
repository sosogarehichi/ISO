#!/bin/bash
#este scri pide datos como nombre y apellido, muestra la hora actual
# barras barras barras
#imprime apellido y nombre
#muestra el usuario
#y el directorio

echo "Introduzca su nombre y apellido: "
read nombre apellido
echo "Fecha y hora actual: "
date
usuario=$(whoami)
echo
echo "Su nombre y apellido es: "
echo "$nombre $apellido"
echo "su usuario es: $usuario"


echo
echo "----------------------------"

echo "su directorio personal es $HOME"
echo "como estas?"
read estado
echo "tu respuesta fue $estado"
echo
echo "-------------------------------"





echo "su directorio actual es: $(pwd)"
echo
echo "contenido: "
echo "`ls`" 
echo
echo "espacio en disco: "
echo "`df`"
echo "el status de exit es $?" 
