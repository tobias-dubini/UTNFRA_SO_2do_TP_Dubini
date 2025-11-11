cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/nginx_tp2:latest .
sudo docker run -d -p 8080:80 tobiasdubini/nginx_tp2:latest
sudo docker ps
sudo docker login -u tobiasdubini
sudo docker push tobiasdubini/nginx_tp2:latest
sudo docker-compose up -d
