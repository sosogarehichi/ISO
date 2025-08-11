#!/bin/bash

if [ $# -lt 1 ]; then
	echo "Se necesita al menos un parámetro"
	exit 1
fi

# cada parámetro = ruta a un archivo/directorio
# iterar por todos, para parámetros en pos impar (1, 3, 5, etc)
# verificar si el archivo/directorio existe, imprimiendo que es
# informar la cant de archivos inexistentes

cont=0
array=("$@")
echo ""
echo "elementos: ${array[@]}"

for ((i=0; i<${#array[@]}; i++));
do
	echo "----------------------------------"
	echo "índice: $i"
	echo "elemento: ${array[i]}"

	if [ $((i % 2)) -ne 0 ]; then
		if [ -e ${array[$i]} ]; then
			echo "existe, es..."
			if [ -f ${array[$i]} ]; then
				echo "un archivo!"
			else
				echo "un directorio!"
			fi
		else
			echo "no existe"
			((cont++))
		fi
	else
		echo "no es impar, seguimoss"
		continue
	fi
done

echo "cantidad de elementos inexistentes: $cont"
exit 0
