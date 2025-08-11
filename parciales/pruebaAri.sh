#!/bin/bash

if (( $# < 1 )); then
	echo "no recibi nada"
	exit 1
else
	echo "recibí al menos un parametro, yay!"
	exit 0
fi
