#!/bin/bash

vector=($(getent group users | cut -d ':' -f 4 | tr ',' ' '))

# getent group users imprimer: users:x:GID:user1,user2,user3
# el delimitador es : para separar cada campo
# nos quedamos con el último campo: el número 4
# para que entren en el vector traducimos las comas a espacios

if [ $# -eq 0 ]; then
	echo "vector existe"
	exit 0
fi


case $1 in
	-b)
		if [ $# -ne 2 ]; then
			echo "para usar esta opción se debe enviar posición"
			exit 1
		fi
		pos=$(($2 - 1))
		if [ -n "${vector[pos]}" ]; then
			echo "${vector[pos]}"
		else
			echo "posición $pos vacía"
		fi
	;;
	-l)
		echo "longitud del arreglo: ${#vector[*]}"
	;;
	-i)
		echo "elementos del arreglo: ${vector[*]}"
	;;
	*)
		echo "seleccione alguna de las opciones válidas: -b, -l, -i"
		exit 1
	;;
esac

exit 0
