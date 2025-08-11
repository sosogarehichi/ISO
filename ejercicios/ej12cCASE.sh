#!/bin/bash

# ejercicio 12 pero con case

if [ $# -ne 3 ];
then
	echo "Necesito de 3 parametros, numero, operación, numero"
	exit 1
fi

operacion=$2

case $2 in
	+)
	echo "operación suma: $(expr $1 + $3)"
	;;
	-)
	echo "operación resta: $(expr $1 - $3)"
	;;
	/)
	echo "operación división: $(expr $1 / $3)"
	;;
	x)
	echo "operación multiplicación: $(expr $1 \* $3)"
	;;
esac

exit 0
