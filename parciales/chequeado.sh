#!/bin/bash

#chequeo de parámetros
array=($(ls $1/*.* | cut -d'/' -f 5))
echo "${array[*]}"

if [ $# -lt 2 ]; then
	echo "Necesito de un directorio y uno o más archivos para funcionar"
	exit 1
fi



if [[ -e $1 && -d $1 ]]; then
	echo "existe y es un directorio"
	pushd $1
	for ((i=2; i<=$#; i++))
	do
		if [ -e ${!i} ]; then
			echo "existe, es..."
			if [ -f ${!i} ]; then
				#debería ser archivo=${!i}
				#no funcionó
				echo "un archivo!"
				if [  -x ${!i} ]; then
					echo "se tiene permisos de ejecución sobre el archivo"
				else
					echo "no se tiene permiso"
				fi
			else
				echo "un directorio!"
				if [ -w ${!i} ]; then
					echo "se tiene permisos de escritura sobre el directorio"
				else
					echo "no se tiene permiso"
				fi
			fi
		else 
			echo "no existe el archivo/directorio"
		fi
	done
	popd
else
	echo "no existe o no es un directorio padre"
	exit 2
fi

exit 0
