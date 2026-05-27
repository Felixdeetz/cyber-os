#!/data/data/com.termux/files/usr/bin/bash

clear
echo "⚡ Installing CYBER OS..."

pkg update -y
pkg install curl jq git termux-api -y

mkdir -p $HOME/.cyberapps
mkdir -p $HOME/.cyberbin

cp cyber $HOME/.cyberapps/cyber
cp ai $HOME/.cyberbin/ai

cat > $HOME/.cyberbin/cyber << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
bash ~/.cyberapps/cyber
EOF

chmod +x $HOME/.cyberapps/cyber
chmod +x $HOME/.cyberbin/ai
chmod +x $HOME/.cyberbin/cyber

grep -qxF 'export PATH=$HOME/.cyberbin:$PATH' ~/.bashrc \
|| echo 'export PATH=$HOME/.cyberbin:$PATH' >> ~/.bashrc

source ~/.bashrc

termux-setup-storage

echo ""
echo "✅ CYBER OS INSTALLED"
echo ""
echo "Run:"
echo "cyber"
