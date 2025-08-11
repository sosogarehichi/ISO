#!/bin/bash

select opcion in Listar DondeEstoy QuienEsta Salir
do
case $opcion in
	Listar)
		echo "Listando contenido actual..."
		echo "$(ls)"
	;;
	DondeEstoy)
		echo "Buscando directorio..."
		echo "$(pwd)"
	;;
	QuienEsta)
		echo "Mostrando usuarios conectados..."
		echo "$(who)"
	;;
	Salir)
		echo "Saliendo..."
		exit 0
	;;
	*)
		echo "Elija alguna de las opciones"
	;;
esac
done
