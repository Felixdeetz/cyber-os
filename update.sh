#!/data/data/com.termux/files/usr/bin/bash

echo "Updating CYBER OS..."

curl -sSL https://raw.githubusercontent.com/Felixdeetz/cyber-os/main/cyber -o $HOME/.cyberapps/cyber
curl -sSL https://raw.githubusercontent.com/Felixdeetz/cyber-os/main/ai -o $HOME/.cyberbin/ai

chmod +x $HOME/.cyberapps/cyber
chmod +x $HOME/.cyberbin/ai

echo "Updated successfully"
