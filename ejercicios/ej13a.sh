#!/bin/bash

# preguntar lo de  $(expr) = $(($i * $i))
# for (i=0; i <10; i++)
# seq 1 10



for ((i=0; i<11; i++));
do
	echo "el número es: $i"
	echo "su cuadrado es: $(expr $i \* $i)"
	echo "-----------------------"
done

