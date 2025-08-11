#!/bin/bash

v1=( 1 80 1 1 65 35 2 )
v2=( 5 98 3 41 1 8 1 )


echo ${v1[*]}
echo ${v2[*]}
unset v1[2]
unset v1[3]
unset v2[4]
unset v2[6]
v1=(${v1[*]})
v2=(${v2[*]})

for ((i=0; i<${#v1[*]}; i++));
do
	if [ -n "${v1[i]}" ] && [ -n "${v2[i]}" ]; then
		echo "La suma de la posición $i es: $(expr ${v1[i]} + ${v2[i]})"
	else
		if [ -n "${v1[i]}" ]; then
			echo "Vector 2 vacío"
			echo "La suma de la posición $i es: ${v1[i]}"
		else
			echo "Vector 1 vacío"
			echo "La suma de la posición $i es: ${v2[i]}"
		fi
	fi
	echo
done
