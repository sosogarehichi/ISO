#!/bin/bash

#reinicio de lista
echo "" > $(pwd)/listado.txt

array=($(getent group users | cut -d':' -f 4 | tr ',' ' '))
echo "${array[*]}"

for i in ${array[*]}
do
	echo "$i"

	if [ $(ls /home/$i | grep 'mailDir' | wc -l) -eq 1 ]; then
		echo "TIENE MAIL"
		if [ $(getent passwd $i | cut -d':' -f 7) = "/bin/bash" ]; then
			echo "USA BASH"
			echo "$i" >> $(pwd)/listado.txt
		else
			echo "no usa bash alto tonto"
		fi
	else
		echo "no tiene mail"
	fi
done
exit 0
