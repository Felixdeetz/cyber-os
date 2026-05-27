#!/data/data/com.termux/files/usr/bin/bash

echo "Installing CYBER OS..."

pkg install curl jq -y

mkdir -p $HOME/.cyberapps
mkdir -p $HOME/.cyberbin

curl -sSL https://raw.githubusercontent.com/Felixdeetz/cyber-os/main/cyber -o $HOME/.cyberapps/cyber
curl -sSL https://raw.githubusercontent.com/Felixdeetz/cyber-os/main/ai -o $HOME/.cyberbin/ai

chmod +x $HOME/.cyberapps/cyber
chmod +x $HOME/.cyberbin/ai

echo 'export PATH=$HOME/.cyberbin:$PATH' >> ~/.bashrc
source ~/.bashrc

echo "Installed. Run: cyber"
