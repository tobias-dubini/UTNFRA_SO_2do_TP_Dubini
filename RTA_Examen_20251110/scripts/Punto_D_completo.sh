#!/bin/bash
# Punto D
bash ~/RTA_Examen_20251110/scripts/Punto_D.sh

getent group grupo_recu

getent passwd juan sofi carlos

ls -ld /TP2_Compartido

ls -ld /home/juan /home/sofi /home/carlos

sudo grep grupo_recu /etc/sudoers
