#!/bin/bash

arreglo=(12 1 22 7 14 3 90 77)

for i in ${arreglo[*]}
do
	if (( $i % 2 == 0 )); then
		echo "$i es par"
	else
		echo "$i es impar"
	fi
done
