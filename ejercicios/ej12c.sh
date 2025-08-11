#!/bin/bash

# $1 --> numero 1
# $2 --> operación
# $3 --> numero 2

#DEBERIA HACERSE CON UN CASE?


if [ $# -ne 3 ]
then
	echo "Necesito de 3 parametros para funcionar"
	exit 1
fi 

if [ $2 = "+" ]
then
	echo "operación $2 (suma): $(expr $1 + $3)"
elif [ $2 = "-" ];
then
	echo "operación $2 (resta): $(expr $1 - $3)"
elif [ $2 = "x" ];
then
	echo "operación $2 (multiplicación): $(expr $1 \* $3)"
else
	echo "operación $2 (división): $(expr  $1 / $3)"
fi

exit 0

