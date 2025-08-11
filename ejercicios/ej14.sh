#!/bin/bash

#renombre SOLO ARCHIVOS de un dir pasado por parámetro
#agregandole una cadena, opciones a contemplar:
# -a CADENA: renombra el fichero concatenando CADENA al final
# -b CADENA: renombra el fichero concatenando CADENA al principio

# $1 --> nombre del directorio (comprobar existencia)
# $2 --> nombre del archivo
# $3 --> cadena a agregar


if [ $# -ne 3 ]; 
then
	echo "Necesito de 3 parámetros: directorio, archivo y cadena"
	exit 1
fi

# que pasa si el directorio se repite?
# se puede asumir que pasan una ruta

if [ ! -d $1 ];
then
	echo "El directorio no existe"
	exit 2
fi

echo "El directorio existe"
cd $1
echo "Archivo: $2"
 
if [ -f $2 ]; 
then
	echo "Archivo encontrado!"
	select opcion in "Agregar al final" "Agregar al principio"
	do
		case $opcion in
			"Agregar al final")
				echo "Agregando al final..."
				nuevo_nombre=${2}${3}
				mv "$2" "$nuevo_nombre"
				echo "Saliendo..."
				exit 0
			;;
			"Agregar al principio")
				echo "Agregando al principio..."
				nuevo_nombre=${3}${2}
				mv "$2" "$nuevo_nombre"
				echo "Saliendo..."
				exit 0
			;;
			# no se puede ejecutar 2 veces pq si se cambia el nombre del archivo, $2 es diferente
		esac
	done
else
	echo "el archivo no existe"
	exit 3
fi
exit 0
