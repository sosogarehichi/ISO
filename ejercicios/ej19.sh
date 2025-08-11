#!/bin/bash

# menu de comandos amigables.

select opcion in "03 mostrar" "12 numeritos" "12 calculadora" "13 cuadrados" "13 opciones" "13 archivos" "14 renombrar" "17 traducir" Salir
do
	case $opcion in
	"03 mostrar")
		echo "ejercicio de prueba, muestra cositas y pide stdin"
		 /home/sas/prac-shell/mostrar.sh
	;;
	"12 numeritos")
		/home/sas/prac-shell/ej12a.sh
	;;
	"12 calculadora")
		read -p "ingrese numero, operación, número: " num1 op num2
		/home/sas/prac-shell/ej12cCASE.sh $num1 $op $num2
	;;
	"13 cuadrados")
		/home/sas/prac-shell/ej13a.sh
	;;
	"13 opciones")
		/home/sas/prac-shell/ej13b.sh
	;;
	"13 archivos")
		read -p "ingrese nombre de archivo a buscar: " file
		/home/sas/prac-shell/ej13c.sh $file
	;;
	"14 renombrar")
		read -p "ingrese directorio, nombre de archivo y cadena a agregar: " dir file chain
		/home/sas/prac-shell/ej14.sh $dir $file $chain
	;;
	"17 traducir")	
		/home/sas/prac-shell/ej17.sh
	;;
	Salir)
		exit 0
	;;
	esac
done
