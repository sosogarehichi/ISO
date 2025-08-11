
#!/bin/bash


array=($(ls /home | grep '\.doc$'))
echo "${array[*]}"

verArchivo(){
	if [ $# -lt 1 ]; then
		echo "por favor, enviar nombre de archivo"
		return 1
	fi

	for ((i=0; i<${#array[@]}; i++));
	do
		if [ "$1" = "${array[$i]}" ]; then
			echo "archivo: ${array[$i]}"
			return 0
		fi
	done
	echo "Archivo no encontrado"
	return 5
}

cantidadArchivos() {
	echo "cantidad de archivos: ${#array[@]}"
	return 0
}

borrarArchivo() {
	if [ $# -lt 1 ]; then
		echo "por favor, enviar nombre de archivo"
		return 1
	fi

	pos=-1
	for ((i=0; i<${#array[@]}; i++));
	do
		if [ "$1" = "${array[$i]}" ]; then
			echo "existe"
			pos=$i
			break
		fi
	done

	echo $i

	if [ $pos -eq -1 ]; then
		echo "el elemento no existe"
		return 1
	fi

	read -p "desea borrar el elemento de manera lógica? s/n" borrar

	if [ "$borrar" = "s" ]; then
		echo "borrando..."
		unset array[$pos]
		array=(${array[@]})
		echo "el elemento se borró de manera lógica"
	elif [ "$borrar" = "n" ]; then
		echo "borrando..."
		rm /home/${array[$pos]}
		unset array[$pos]
		array=(${array[@]})
	fi
}

select opcion in verArchivo cantidadArchivos borrarArchivo Salir
do
	case $opcion in
		verArchivo)
			read -p "ingrese nombre de archivo" file
			verArchivo $file
		;;
		cantidadArchivos)
			cantidadArchivos
		;;
		borrarArchivo)
			read -p "ingrese nombre de archivo" file
			borrarArchivo $file
		;;
		Salir)
			echo "chao"
			exit 0
		;;
	esac
done
