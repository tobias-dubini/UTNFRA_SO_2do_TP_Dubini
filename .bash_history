cat > /tmp/comandos_paso1.txt <<'EOF'
sudo adduser dubini
sudo passwd dubini
sudo su
ls
cat vagrant
cat << EOF > dubini
EOF

cat /tmp/comandos_paso1.txt
cat /tmp/comandos_paso1.txt ~/.bash_history
history -a
tail -n 10 ~/bash_history
tail -n 10 ~/.bash_history
FECHA=$(date +%Y%m%d)
mkdir -p ~/RTA_Examen_${FECHA}/historial
cp /tmp/comandos_paso1.txt ~/RTA_Examen_${FECHA}/historial/
ls -l ~/RTA_Examen_${FECHA}/historial/
sudo apt update&&install git
sudo apt install git
git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git 
sudo apt update
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update && sudo apt install ansible
ansible --version
sudo fdisk -l
sudo fdisk /dev/sdd
sudo fdisk /dev/sdc
# Add Docker's official GPG key:
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo fdisk -l
sudo pvcreate /dev/sdc1 /dev/sdc2 dev/sdd1 dev/sdd2
sudo pvcreate /dev/sdd1 /dev/sdd2
sudo vgcreate vg_ssd /dev/sdc1 /dev/sdc2 /dev/sdd1 /dev/ssd2
sudo vgcreate vg_ssd /dev/sdc1 /dev/sdc2 /dev/sdd1 /dev/sdd2
sudo vgs
sudo lvcreate -L 5M vg_ssd -n lv_imgdocker
sudo lvs
sudo vgs
sudo lvcreate -L 1.5GB vg_datos -n lv_workareas
sudo lvcreate -L 512M vg_temp -n lv_swap
sudo lvcreate -L 1.5GB vg_ssd -n lv_workareas
sudo lvcreate -L 512M vg_ssd -n lv_swap
sudo lvs
sudo fdisk -l
sudo mkswap /dev/mapper/vg_ssd-lv_swap
free -h
sudo swapon /dev/mapper/vg_ssd-lv_swap
free -h
sudo mkfs.ext4 /dev/mapper/vg_ssd-lv-workareas
sudo moun /dev/mapper/vg_ssd-lv_imgdocker /var/lib/docker/
sudo mount /dev/mapper/vg_ssd-lv_imgdocker /var/lib/docker/
sudo mkfs.ext4 /dev/mapper/vg_ssd-lv_workareas
sudo mount /dev/mapper/vg_ssd-lv_imgdocker /var/lib/docker/
sudo mkdir -p /var/lib/docker
sudo mount /dev/mapper/vg_ssd-lv_imgdocker /var/lib/docker
sudo mkfs.ext4 /dev/mapper/vg_ssd-lv_imgdocker
sudo mount /dev/mapper/vg_ssd-lv_imgdocker /var/lib/docker
df -h
ls -l
sudo mkdir /Rwork
ls -l/
sudo mount /dev/mapper/vg_ssd-lv_workareas /Rwork/
df -h
sudo systemctl restart docker
sudo systemctl status docker
sudo systemctl list-unit-files | grep -i docker
sudo systemctl restart docker
sudo systemctl status docker
sudo apt update
sudo systemctl list-unit-files | grep -i docker
sudo systemctl start docker
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo systemctl list-unit-files | grep -i docker
sudo systemctl status docker
sudo apt install ca-certificates curl gnupg lsb-release -y
sudo mkdir -m 0755 -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo apt install ca-certificates curl gnupg lsb-release -y
sudo mkdir -m 0755 -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo systemctl status docker
q
sudo blkid /dev/mapper/vg_ssd-lv_imgdocker
sudo mount -a
q
sudo nano /etc/fstab
sudo mount -a
df -h
sudo usermod -aG docker $USER
sudo shutdown now
cd ~/RTA_Examen_20251110
mkdir -p scripts
ls -l
drwxrwxr-x 2 dubini dubini 4096 Nov 11 01:40 scripts
nano scripts/Punto_B.sh
sudo nano /usr/local/bin/dubiniAltaUser-Groups.sh
sudo chmod +x /usr/local/bin/dubiniAltaUser-Groups.sh
ls -l /usr/local/bin/dubiniAltaUser-Groups.sh
ls -l ~/RTA_Examen_20251110/scripts/Punto_B.sh
sudo /usr/local/bin/dubiniAltaUser-Groups.sh
getent group grupoTP
getent passwd juan
getent passwd sofi
getent passwd carlos
ls -l /home
tail -n 10 ~/.bash_history
history -a
sudo docker system prune -a -f
mount | grep docker
sudo lvextend -L +300M /dev/vg_datos/lv_docker
df -h | grep docker
cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/tp2:latest .
sudo docker run tobiasdubini/tp2:latest
sudo lvextend -L 2G /dev/mapper/vg_ssd-lv_imgdocker
sudo umount /Rwork
sudo e2fsck -f /dev/mapper/vg_ssd-lv_workareas
sudo resize2fs /dev/mapper/vg_ssd-lv_workareas 500M
sudo lvreduce -L 512M /dev/mapper/vg_ssd-lv_workareas
sudo e2fsck -f /dev/mapper/vg_ssd-lv_workareas
sudo resize2fs /dev/mapper/vg_ssd-lv_workareas 500M
sudo lvreduce -L 512M /dev/mapper/vg_ssd-lv_workareas
cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/tp2:latest .
sudo e2fsck -f /dev/mapper/vg_ssd-lv_workareas
sudo resize2fs /dev/mapper/vg_ssd-lv_workareas 500M
sudo lvreduce -L 512M /dev/mapper/vg_ssd-lv_workareas
sudo lvextend -L 2G /dev/mapper/vg_ssd-lv_imgdocker
sudo resize2fs /dev/mapper/vg_ssd-lv_imgdocker
cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/tp2:latest .
sudo e2fsck -f /dev/mapper/vg_ssd-lv_workareas
sudo resize2fs /dev/mapper/vg_ssd-lv_workareas 500M
sudo lvreduce -L 512M /dev/mapper/vg_ssd-lv_workareas
sudo lvextend -L 2G /dev/mapper/vg_ssd-lv_imgdocker
sudo swapoff /dev/mapper/vg_ssd-lv_swap
sudo lvreduce -L 256M /dev/mapper/vg_ssd-lv_swap
sudo lvextend -L 2G /dev/mapper/vg_ssd-lv_imgdocker
sudo lvextend -l +100%FREE /dev/mapper/vg_ssd-lv_imgdocker
sudo resize2fs /dev/mapper/vg_ssd-lv_imgdocker
sudo swapon /dev/mapper/vg_ssd-lv_swap
sudo mkswap /dev/mapper/vg_ssd-lv_swap  # Recrea el área de swap
cd ~/RTA_Examen_20251110/202406/docker
sudo docker build -t tobiasdubini/tp2:latest .
sudo docker run tobiasdubini/tp2:latest
sudo docker login -u tobiasdubini
docker login -u tobiasdubini
sudo docker push tobiasdubini/tp2:latest
sudo docker login -u tobiasdubini
sudo docker push tobiasdubini/tp2:latest
sudo docker pull tobiasdubini/tp2:latest
mkdir -p ~/RTA_Examen_20251110/202406/ansible
cd ~/RTA_Examen_20251110/202406/ansible
nano hosts
nano playbook.yml
ansible-playbook -i hosts playbook.yml
nano ~/RTA_Examen_20251110/scripts/Punto_D.sh
chmod +x ~/RTA_Examen_20251110/scripts/Punto_D.sh
ls -l /tmp/ansible_dubini
cat /tmp/ansible_dubini/info.txt
cd ~/UTNFRA_SO_2do_TP_Dubini
ls -l ~
sudo find / -name "UTNFRA_SO_2do_TP_Dubini"
cd ~/UTN-FRA_SO_Examenes
ls -l
cd 202406
ls -l
cd ~/UTNFRA_SO_2do_TP_Dubini
cd ~
git clone https://github.com/tobiasdubini/UTNFRA_SO_2do_TP_Dubini.git
git clone https://github.com/tobias-dubini/UTNFRA_SO_2do_TP_Dubini.git
cd UTNFRA_SO_2do_TP_Dubini
cp -r ~/UTN-FRA_SO_Examenes/202406 ./
cp -r ~/RTA_Examen_20251110 ./
history -a
cp ~/.bash_history ./
ls -l
ls -la | grep bash_history
cp ~/.bash_history ./
git status
git add 202406 RTA_Examen_20251110 .bash_history
git commit -m "Entrega 2do Parcial 2025 - Tobias Dubini"
git config --global user.email "tobias.dubini@ejemplo.com"
git config --global user.name "Tobias Dubini"
git commit -m "Entrega 2do Parcial 2025 - Tobias Dubini"
git push
git push origin main
whoami
nano ~/.bash_history
history -a
