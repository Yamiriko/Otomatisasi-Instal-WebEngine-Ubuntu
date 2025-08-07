#!/bin/bash

# Update repository
echo "Persiapan instalasi..."
sudo apt update -y

# Install Apache 2
echo "Install Apache 2..."
sudo apt-get install -y apache2
echo "✅ Instalasi Apache 2 selesai."

# Install PHP 7.4
echo "Install PHP 7.4..."
sudo apt install -y software-properties-common
sudo add-apt-repository -y ppa:ondrej/php
sudo apt update -y
sudo apt install -y php7.4 php7.4-cli php7.4-common php7.4-fpm php7.4-mysql php7.4-curl php7.4-gd php7.4-xml php7.4-tidy php7.4-intl php7.4-mbstring

# Install PHP 8.1
echo "Install PHP 8.1..."
sudo apt install -y php8.1 php8.1-cli php8.1-common php8.1-fpm php8.1-mysql php8.1-curl php8.1-gd php8.1-xml php8.1-tidy php8.1-intl php8.1-mbstring
sudo a2enmod proxy proxy_fcgi proxy_http setenvif ssl rewrite headers
sudo a2enconf php7.4-fpm
sudo a2enconf php8.1-fpm
echo "✅ Instalasi PHP 7.4 dan 8.1 selesai."

# Install MariaDB
echo "Install MariaDB..."
sudo curl -LsS https://downloads.mariadb.com/MariaDB/mariadb_repo_setup
sudo apt update -y
sudo apt install -y mariadb-server mariadb-client

# Konfigurasi MariaDB
sudo mysql_secure_installation

# Restart Apache
sudo systemctl restart apache2

# Cek versi PHP
php7.4 -v
php8.1 -v

# Cek versi MariaDB
mysql --version

# Aktifkan MariaDB untuk autostart
sudo systemctl enable mariadb

# Restart MariaDB
sudo systemctl restart mariadb
echo "✅ Instalasi MariaDB selesai."

# Install NodeJS
echo "Install Node JS..."
sudo apt-get update -y
sudo apt-get install -y ca-certificates gnupg

# Tambahkan kunci GPG Node.js
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg

# Tambahkan repository Node.js
NODE_MAJOR=20
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" | sudo tee /etc/apt/sources.list.d/nodesource.list

# Update dan instal Node.js
sudo apt-get update -y
sudo apt-get install -y nodejs
node -v
echo "✅ Instalasi Node JS selesai."

# Instal PM2
echo "Install pm2..."
sudo npm install pm2 -g
pm2 -v
sudo pm2 startup systemd
sudo pm2 save
echo "✅ Instalasi pm2 selesai."

# Instal Git
echo "Install Git..."
sudo apt-get update -y
sudo apt-get install -y git
git --version
echo "✅ Instalasi Git selesai."

# Instal 7zip
echo "Install p7zip..."
sudo apt-get update -y
sudo apt-get install -y p7zip-full
7z --version
echo "✅ Instalasi p7zip selesai."

# Instal Certbot
echo "Install Certbot..."
sudo apt-get update -y
sudo apt-get install -y certbot python3-certbot-apache
echo "✅ Instalasi Certbot selesai."

# Instal Net Tool
echo "Install net-tools..."
sudo apt install net-tools
echo "✅ Instalasi net-tools selesai."

# Install Python
echo "Persiapan install python..."
set -e

sudo apt install -y software-properties-common build-essential libssl-dev zlib1g-dev libbz2-dev libreadline-dev libsqlite3-dev llvm libncurses5-dev libncursesw5-dev xz-utils tk-dev libffi-dev liblzma-dev python-openssl

curl https://pyenv.run | bash

# Tambahkan ke .bashrc jika belum ada
if ! grep -q 'pyenv init' ~/.bashrc; then
cat <<'EOF' >> ~/.bashrc

# pyenv setup
export PATH="$HOME/.pyenv/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"
EOF
fi

# Terapkan pyenv di shell sekarang
export PATH="$HOME/.pyenv/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

echo "Cek Versi Python Terbaru..."
LATEST_VERSION=$(pyenv install --list | grep -E '^\s*3\.[0-9]+\.[0-9]+$' | grep -v - | tail -1 | xargs)

echo "🔍 Versi terbaru Python terdeteksi: $LATEST_VERSION"

echo "Install Python $LATEST_VERSION"
pyenv install "$LATEST_VERSION"
pyenv global "$LATEST_VERSION"

echo "Cek versi Python dan pip"
python --version
pip --version

echo "✅ Selesai! Python $LATEST_VERSION telah berhasil diinstal via pyenv."
echo "Silakan buka shell baru atau jalankan: source ~/.bashrc"

echo "✅ Instalasi Engine Web Beres !"
echo "Present By Riko Software"