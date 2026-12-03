sudo apt update
sudo apt upgrade
sudo apt install vlc
sudo apt remove vlc
sudo apt purge vlc

sudo dpkg -i vscode.deb
sudo dpkg -r code
dpkg -l

# cron
crontab -e
# 30 9 * * * echo "Good Morning"
# 0 8 * * * echo "Good Morning"
crontab -l
crontab -r

# at
at 5:00 PM
atq
atrm 2
