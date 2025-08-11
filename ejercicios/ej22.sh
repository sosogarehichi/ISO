#!/bin/bash

num=(10 3 5 7 9 5 4)
r=1

for i in ${num[*]}
do
	r=$(expr $r \* $i)
	echo $r
done
