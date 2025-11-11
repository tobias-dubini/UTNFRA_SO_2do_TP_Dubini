#!/bin/bash
# Punto_C.sh - Creación y publicación de imagen Docker - TP2 Dubini

# Entrar a la carpeta docker
cd ~/RTA_Examen_20251110/202406/docker

# Construir la imagen
sudo docker build -t tobiasdubini/tp2:latest .

# Probar localmente
sudo docker run tobiasdubini/tp2:latest

# Loguearse en Docker Hub (te pedirá usuario y contraseña)
sudo docker login

# Subir (push) la imagen a Docker Hub
sudo docker push tobiasdubini/tp2:latest

