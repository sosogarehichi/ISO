#!/bin/bash

pila=()

push() {
	pila=(${pila[*]} $push1)
	return 0
}

pop() {
	if [ ${#pila[*]} -eq 0 ]; then
		echo "no se puede hacer un pop, la pila esta vacía"
		return 1
	fi
	local ult=$(( ${#pila[*]} - 1 )) #obtener el indice del ultimo elemento
	popeado=${pila[$ult]}	#guardar ultimo elemento
	unset pila[$ult] #unseteamos el último elemento y disminuimos longitud
	pila=(${pila[*]}) #areglar la posición del arreglo
return 0
}

print() {
	echo "elementos de la pila: ${pila[*]}"
}

length() {
	echo "cantidad de elementos: ${#pila[*]}"
}


select opcion in push pop print length salir
do
	case $opcion in
		push)
			read -p "ingrese valor a pushear: " push1
			push
		;;
		pop)
			echo "popeando..."
			pop
			if [ $? -eq 0 ]; then
				echo "elemento popeado: $popeado"
			fi
		;;
		print)
			echo "imprimiendo..."
			print
		;;
		length)
			length
		;;
		salir)
			exit 0
		;;
	esac
done
