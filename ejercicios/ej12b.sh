
#!/bin/bash

# corregido

#$1 es numero 1
#$2 es numero 2
#este script recibe 2 numeros por parametro
#muestra los resultados de su suma, resta y multiplicación
#luego muestra que número es el más grande.

if [ $# -ne 2]
then
	echo "Necesito de dos parametros para funcionar"
	exit 1
fi

echo "suma: $(expr $1 + $2)"
echo "resta: $(expr $1 - $2)"
echo "multiplicación: $(expr  $1 \* $2)"

if [ $1 -gt $2 ]
then
	echo "$1 es mayor"
else
	echo "$2 es mayor"
fi

exit 0
