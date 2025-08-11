#!/bin/bash

# $1 --> nombre de un archivo que debe confirmarse su existencia
# si existe, se debe indicar si es un archivo o directorio.
# si no existe, debe crearse un directorio con ese nombre.

if [ $# -ne 1 ];
then
	echo "Se necesita el nombre del archivo como parámetro"
	exit 1
fi

# desde donde busca?
echo $*
echo $@

if [ -e $1 ]; then
	if [ -f $1 ]; then
		echo "$1 existe, es un archivo"
	else
		echo "$1 existe, es un directorio"
	fi
else
	echo "se creará el directorio $1"
	mkdir $1
	echo "directorio creado"
fi

exit 0
