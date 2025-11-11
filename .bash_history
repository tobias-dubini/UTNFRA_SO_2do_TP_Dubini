sudo su
cd /etc/sudoers.d
exit
sudo su
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
source ~/.bashrc && history -a
ls -ld ~/RTA_Examen_20251111/
sudo apt update
sudo apt install tree -y
sudo apt update
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update && sudo apt install ansible
ansible --version
# Add Docker's official GPG key:
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl status docker
# 1. Instala requisitos
sudo apt update
echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
# Limpia la clave anterior y descarga la nueva para el sistema
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 7EA0A9C3F273FCD8
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo usermod -aG docker dubini
exit
sudo systemctl status docker
sudo fdisk /dev/sdc
sudo fdisk /dev/sdd
sudo pvcreate /dev/sdc2 /dev/sdd1
sudo vgcreate vg_datos /dev/sdc2 /dev/sdd1
sudo lvcreate -L 10MB vg_datos -n lv_docker
sudo lvcreate -L 1.5GB vg_datos -n lv_multimedia
sudo mkswap /dev/sdc1
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkdir -p /var/lib/docker
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
sudo blkid /dev/mapper/vg_datos-lv_docker /dev/mapper/vg_datos-lv_multimedia /dev/sdc1
sudo nano /etc/fstab
sudo systemctl restart docker
sudo systemctl status docker
sudo blkid /dev/mapper/vg_datos-lv_docker /dev/mapper/vg_datos-lv_multimedia /dev/sdc1
sudo nano /etc/fstab
sudo mount -a
sudo blkid /dev/mapper/vg_datos-lv_docker /dev/mapper/vg_datos-lv_multimedia /dev/sdc1
sudo nano /etc/fstab
sudo blkid
sudo blkid /dev/mapper/vg_datos-lv_multimedia
sudo blkid /dev/vg_datos/lv_multimedia
sudo mkfs.ext4 -F /dev/mapper/vg_datos-lv_multimedia
sudo nano /etc/fstab
sudo mount -a
sudo mkdir -p /Multimedia
sudo mount -a
FECHA_ENTREGA=$(date +%Y%m%d)
RUTA_ENTREGA="$HOME/RTA_Examen_$FECHA_ENTREGA"
nano "$RUTA_ENTREGA/Punto_A.sh"
cd /tmp
sudo nano /usr/local/bin/dubini_clasif_animales.sh
cd
mkdir -p ~/RTA_Examen_20251110/scripts
cd ~/RTA_Examen_20251110/scripts
cat > animales.txt <<EOF
TM001
AG002
TO003
TM004
AG005
TO006
EOF

nano ~/RTA_Examen_20251110/scripts/Punto_B.sh
chmod +x ~/RTA_Examen_20251110/scripts/Punto_B.sh
bash ~/RTA_Examen_20251110/scripts/Punto_B.sh
history -a
# Navega al directorio de scripts (si no estás ahí)
# cd ~/RTA_Examen_20251110/scripts 
# Crear y abrir el archivo de script
sudo nano /usr/local/bin/dubini_clasif_animales.sh
sudo chmod +x /usr/local/bin/dubini_clasif_animales.sh
FECHA_ENTREGA=$(date +%Y%m%d)
RUTA_LISTA="$HOME/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt"
RUTA_PUNTO_B="$HOME/RTA_Examen_$FECHA_ENTREGA/Punto_B.sh"
# Ejecuta el script de entrega
sudo "$RUTA_PUNTO_B"
RUTA_SCRIPT_PRINCIPAL="/usr/local/bin/dubini_clasif_animales.sh"
echo "sudo $RUTA_SCRIPT_PRINCIPAL $RUTA_LISTA" | sudo tee -a "$RUTA_PUNTO_B"
sudo chmod +x "$RUTA_PUNTO_B"
sudo "$RUTA_PUNTO_B"
sudo nano /usr/local/bin/dubini_clasif_animales.sh
sudo "$RUTA_PUNTO_B"
tree "$HOME/RTA_Examen_$FECHA_ENTREGA"
sudo nano /usr/local/bin/dubini_clasif_animales.sh
sudo "$RUTA_PUNTO_B"
tree /tmp/Animales
cd ~/UTN-FRA_SO_Examenes/202411/docker/
nano Dockerfile
mkdir -p ~/RTA_Examen_20251110/202406/docker
cd ~/RTA_Examen_20251110/202406/docker
pwd
cat > index.html <<EOF
<html>
  <head><title>TP Recuperatorio - Tobias Dubini</title></head>
  <body>
    <h1>2do TP Recuperatorio 2025</h1>
    <p>Alumno: Tobias Dubini</p>
    <p>Materia: Arquitectura y Sistemas Operativos</p>
  </body>
</html>
EOF

cat > Dockerfile <<EOF
FROM nginx:latest
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
EOF

cat Dockerfile
cat > docker-compose.yml <<EOF
version: '3'
services:
  web:
    image: tobiasdubini/nginx_tp2:latest
    build: .
    ports:
      - "8080:80"
EOF

cat > ~/RTA_Examen_20251110/scripts/Punto_C.sh <<EOF
cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/nginx_tp2:latest .
sudo docker run -d -p 8080:80 tobiasdubini/nginx_tp2:latest
sudo docker ps
sudo docker login -u tobiasdubini
sudo docker push tobiasdubini/nginx_tp2:latest
sudo docker-compose up -d
EOF

chmod +x ~/RTA_Examen_20251110/scripts/Punto_C.sh
bash ~/RTA_Examen_20251110/scripts/Punto_C.sh
sudo docker compose up -d
history -a
~/RTA_Examen_20251110/202406/docker/
sudo docker ps
sudo docker ps -a
sudo docker stop $(sudo docker ps -aq)
mkdir -p ~/RTA_Examen_20251110/202406/docker/web/file
echo "Archivo dentro del volumen montado - Tobias Dubini" > ~/RTA_Examen_20251110/202406/docker/web/file/prueba.txt
sudo docker run -d   -p 81:80   -v ~/RTA_Examen_20251110/202406/docker/web/file:/usr/share/nginx/html/file   --name nginx_recu   tobiasdubini/nginx_tp2:latest
sudo docker ps
cat ~/RTA_Examen_20251110/202406/docker/web/file/prueba.txt
nano ~/RTA_Examen_20251110/scripts/Punto_C_recu.sh
chmod +x ~/RTA_Examen_20251110/scripts/Punto_C_recu.sh
cat ~/RTA_Examen_20251110/scripts/Punto_C_recu.sh
bash ~/RTA_Examen_20251110/scripts/Punto_C_recu.sh
mkdir -p ~/RTA_Examen_20251110/202406/ansible/roles/{usuarios,carpetas,permisos,sudoers}/tasks
cd ~/RTA_Examen_20251110/202406/ansible
cat > hosts <<EOF
[local]
localhost ansible_connection=local
EOF

cat > site.yml <<EOF
---
- name: Playbook Recuperatorio TP2 - Tobias Dubini
  hosts: local
  become: yes

  roles:
    - usuarios
    - carpetas
    - permisos
    - sudoers
EOF

cat > roles/usuarios/tasks/main.yml <<EOF
---
- name: Crear grupo recuperatorio
  group:
    name: grupo_recu
    state: present

- name: Crear usuarios del TP2
  user:
    name: "{{ item }}"
    groups: grupo_recu
    create_home: yes
    shell: /bin/bash
  loop:
    - juan
    - sofi
    - carlos
EOF

cat > roles/carpetas/tasks/main.yml <<EOF
---
- name: Crear carpeta compartida para el grupo
  file:
    path: /TP2_Compartido
    state: directory
    mode: '2775'
    owner: root
    group: grupo_recu
EOF

cat > roles/permisos/tasks/main.yml <<EOF
---
- name: Asignar permisos a las carpetas de los usuarios
  file:
    path: "/home/{{ item }}"
    owner: "{{ item }}"
    group: grupo_recu
    mode: '0750'
  loop:
    - juan
    - sofi
    - carlos
EOF

cat > roles/sudoers/tasks/main.yml <<EOF
---
- name: Agregar grupo_recu al archivo sudoers
  lineinfile:
    path: /etc/sudoers
    state: present
    regexp: '^%grupo_recu'
    line: '%grupo_recu ALL=(ALL) NOPASSWD:ALL'
    validate: 'visudo -cf %s'
EOF

cd ~/RTA_Examen_20251110/202406/ansible
ansible-playbook -i hosts site.yml
cat > ~/RTA_Examen_20251110/scripts/Punto_D_recu.sh <<EOF
#!/bin/bashcd ~/RTA_Examen_20251110/202406/ansible
ansible-playbook -i hosts site.yml
EOF

# Navega al directorio de scripts de tu examen
cd ~/RTA_Examen_20251110/scripts
# 1. Crear el script de ejecución (Punto_D.sh) correctamente
cat > Punto_D.sh <<EOF
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202411/ansible
sudo ansible-playbook playbook.yml
EOF

# 2. Hacerlo ejecutable
chmod +x Punto_D.sh
# 3. Ejecutar el Playbook
sudo ./Punto_D.sh
cat > Punto_D.sh <<EOF
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202411/ansible
sudo ansible-playbook playbook.yml
EOF

chmod +x Punto_D.sh
sudo ./Punto_D.sh
dubini@Recu:~/RTA_Examen_20251110/scripts$ cat > Punto_D.sh <<EOF
> #!/bin/bash
> cd ~/UTN-FRA_SO_Examenes/202411/ansible
> sudo ansible-playbook playbook.yml
> EOF
dubini@Recu:~/RTA_Examen_20251110/scripts$
dubini@Recu:~/RTA_Examen_20251110/scripts$ # 2. Hacerlo ejecutable
dubini@Recu:~/RTA_Examen_20251110/scripts$ chmod +x Punto_D.sh
dubini@Recu:~/RTA_Examen_20251110/scripts$
dubini@Recu:~/RTA_Examen_20251110/scripts$ # 3. Ejecutar el Playbook
dubini@Recu:~/RTA_Examen_20251110/scripts$ sudo ./Punto_D.sh
./Punto_D.sh: line 2: cd: /root/UTN-FRA_SO_Examenes/202411/ansible: No such file or directory
ERROR! the playbook: playbook.yml could not be found
dubini@Recu:~/RTA_Examen_20251110/scripts$
dubini@Recu:~/RTA_Examen_20251110/scripts$ cat > Punto_D.sh <<EOF
> #!/bin/bash
> cd ~/UTN-FRA_SO_Examenes/202411/ansible
> sudo ansible-playbook playbook.yml
> EOF
dubini@Recu:~/RTA_Examen_20251110/scripts$ chmod +x Punto_D.sh
dubini@Recu:~/RTA_Examen_20251110/scripts$ sudo ./Punto_D.sh
./Punto_D.sh: line 2: cd: /root/UTN-FRA_SO_Examenes/202411/ansible: No such file or directory
ERROR! the playbook: playbook.yml could not be found
quit
EOF

nano ~/RTA_Examen_20251110/scripts/Punto_D.sh
nano Punto_D.sh
chmod +x ~/RTA_Examen_20251110/scripts/Punto_D.sh
bash ~/RTA_Examen_20251110/scripts/Punto_D.sh
getent group grupo_recu
getent passwd juan sofi carlos
ls -ld /TP2_Compartido
ls -ld /home/juan /home/sofi /home/carlos
drwxr-x--- 2 juan   grupo_recu 4096 Nov 11 12:01 /home/juan
drwxr-x--- 2 sofi   grupo_recu 4096 Nov 11 12:01 /home/sofi
drwxr-x--- 2 carlos grupo_recu 4096 Nov 11 12:01 /home/carlos
ls -ld /home/juan /home/sofi /home/carlos
ls -ld /TP2_Compartido
sudo grep grupo_recu /etc/sudoers
cat > ~/RTA_Examen_20251110/scripts/Punto_D_completo.sh <<EOF
#!/bin/bash
# Punto D - Recuperatorio TP2 2025 - Tobias Dubini
# Contiene los comandos ejecutados y de verificación del playbook con roles

# Ejecutar el playbook con roles
bash ~/RTA_Examen_20251110/scripts/Punto_D.sh

# Verificaciones
echo "===== Verificando grupo creado ====="
getent group grupo_recu

echo "===== Verificando usuarios ====="
getent passwd juan sofi carlos

echo "===== Verificando carpeta compartida ====="
ls -ld /TP2_Compartido

echo "===== Verificando permisos en los home ====="
ls -ld /home/juan /home/sofi /home/carlos

echo "===== Verificando sudoers ====="
sudo grep grupo_recu /etc/sudoers
EOF

chmod +x ~/RTA_Examen_20251110/scripts/Punto_D_completo.sh
bash ~/RTA_Examen_20251110/scripts/Punto_D_completo.sh | tee ~/RTA_Examen_20251110/scripts/Punto_D_salida.txt
ls -l ~/RTA_Examen_20251110/scripts/
nano ~/RTA_Examen_20251110/scripts/Punto_D_completo.sh
cd ~
mkdir -p ~/UTNFRA_SO_2do_TP_Dubini
cp -r ~/RTA_Examen_20251110 ~/UTNFRA_SO_2do_TP_Dubini/
cp -r ~/UTN-FRA_SO_Examenes/202406 ~/UTNFRA_SO_2do_TP_Dubini/
