#!/bin/bash

if [ $# -lt 1 ]; then
	echo "necesito al menos un parámetro para ejecutarme"
	exit 1
fi

# a través de funciones hacer las funciones básicas de arreglos
echo $1
echo $2

inicializar(){
	array_vacio=()
	echo "inicializado"
	return 0
}

agregarElem() {
	echo $1
	array_vacio=(${array_vacio[*]} "$1")
	echo "se agregó un elemento"
	return 0
}

eliminarElem() {
	if [ $1 -lt ${#array_vacio[*]} ]; then
		echo "la posición es válida"
		unset array_vacio[$1]
		array_vacio=(${array_vacio[*]})
		echo "elemento borrado, array fixeado"
		return 0
	else
		echo "posición invalida, boludito"
		return 1
	fi
}

longitud() {
	echo "longitud: ${#array_vacio[*]}"
}

imprimir() {
	echo "elementos: ${array_vacio[*]}"
}

inicializarConValores() {
	if [ $# -eq 2 ]; then
		array_vacio=()
		for ((i=0; i<$1; i++));
		do
			array_vacio+=("$2")
		done
	else
		echo "se necesitan 2 parametros"
		return 1
	fi
	echo "se creo el vector de tamaño $1, con $2 en todas sus posiciones"
	return 0
}


select opcion in inicializar agregarElem eliminarElem longitud imprimir inicializarConValores Salir
do
	case $opcion in
		inicializar)
			inicializar
		;;
		agregarElem)
			agregarElem $1
		;;
		eliminarElem)
			eliminarElem $1
		;;
		longitud)
			longitud
		;;
		imprimir)
			imprimir
		;;
		inicializarConValores)
			inicializarConValores $1 $2
		;;
		Salir)
			break
		;;
	esac
done

exit 0
