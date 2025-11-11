#!/bin/bash
# Ejercicio B 

cat animales.txt

> Terrestres.txt
> Topos.txt
> Aquaticos.txt

grep "^TM" animales.txt >> Terrestres.txt
grep "^TO" animales.txt >> Topos.txt
grep "^AG" animales.txt >> Aquaticos.txt

cat Terrestres.txt

cat Topos.txt

cat Aquaticos.txt
