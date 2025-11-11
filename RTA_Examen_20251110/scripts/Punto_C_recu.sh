#!/bin/bash

cd ~/RTA_Examen_20251110/202406/docker

sudo docker build -t tobiasdubini/nginx_tp2:latest .

sudo docker run -d -p 8080:80 tobiasdubini/nginx_tp2:latest

sudo docker ps

sudo docker login -u tobiasdubini
sudo docker push tobiasdubini/nginx_tp2:latest

mkdir -p ~/RTA_Examen_20251110/202406/docker/web/file
echo "Archivo dentro del volumen montado - Tobias Dubini" > ~/RTA_Examen_20251110/202406/docker/web/file/prueba.txt

sudo docker run -d \
  -p 81:80 \
  -v ~/RTA_Examen_20251110/202406/docker/web/file:/usr/share/nginx/html/file \
  --name nginx_recu \
  tobiasdubini/nginx_tp2:latest

sudo docker ps
