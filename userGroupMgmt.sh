sudo useradd -m ali
sudo passwd ali
sudo usermod -l ahmad ali
sudo userdel ali

sudo groupadd students
sudo groupdel students
sudo groupmod -n CSE students
groups ali

# group
sudo groupadd CSE
sudo useradd -m ali
sudo useradd -m ahmad
sudo passwd ali
sudo passwd ahmad
sudo usermod -aG CSE ali
sudo usermod -aG CSE ahmad
groups ali
groups ahmad

cat /etc/passwd
cat /etc/group
sudo cat /etc/shadow
