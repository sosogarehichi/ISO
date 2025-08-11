#!/bin/bash
# corregido

read -p "Ingrese dos números: " num1 num2

echo "multiplicación: $(expr $num1 \* $num2)"
echo "suma: $(expr $num1 + $num2)"
echo "resta: $(expr $num1 - $num2)"

if [ $num1 -gt $num2 ]
then
	echo "$num1 es mayor"
else
	echo "$num2 es mayor"
fi
