#!/bin/bash

# Apt Update and Upgrade
sudo apt update && sudo apt upgrade

# Install Nmap
sudo apt install nmap

# Install Wireshark
sudo apt install wireshark

# Install Hashid
sudo apt install hashid

# Install Hashcat 
sudo apt install hashcat

# Setup SecList 
git clone https://github.com/danielmiessler/SecLists.git
cp $pwd/SecLists /usr/share/SecLists

# Set Up John the ripper jumbo
sudo apt install git build-essential libssl-dev zlib1g-dev
git clone https://github.com/openwall/john -b bleeding-jumbo john
cd john/src
./configure && make -s clean && make -sj4


# Adding to zshrc or bashrc to use it from anywhere
read -p "Which shell do you use? (1) bash (2) zsh: " shell_choice
if [ "$shell_choice" = "1" ]; then
    RC_FILE="$HOME/.bashrc"
elif [ "$shell_choice" = "2" ]; then
    RC_FILE="$HOME/.zshrc"
else
    echo "Invalid choice. Defaulting to .bashrc"
    RC_FILE="$HOME/.bashrc"
fi

echo 'export PATH="$PATH:$pwd/john/run"' | sudo tee -a "$RC_FILE"
echo "alias john='$pwd/john/run/john'" | sudo tee -a "$RC_FILE"
echo "alias zip2john='$pwd/john/run/zip2john'" | sudo tee -a "$RC_FILE"
echo "alias rar2john='$pwd/john/run/rar2john'" | sudo tee -a "$RC_FILE"
echo "alias pdf2john='$pwd/john/run/pdf2john.py'" | sudo tee -a "$RC_FILE"
echo "alias ssh2john='$pwd/john/run/ssh2john.py'" | sudo tee -a "$RC_FILE"
echo "alias pfx2john='$pwd/john/run/pfx2john.py'" | sudo tee -a "$RC_FILE"
echo "alias keepass2john='$pwd/john/run/keepass2john'" | sudo tee -a "$RC_FILE"
echo "alias gpg2john='$pwd/john/run/gpg2john'" | sudo tee -a "$RC_FILE"
echo "alias wpa2john='$pwd/john/run/wpa2john.py'" | sudo tee -a "$RC_FILE"
echo "alias office2john='$pwd/john/run/office2john.py'" | sudo tee -a "$RC_FILE"
echo "alias bitlocker2john='$pwd/john/run/bitlocker2john.py'" | sudo tee -a "$RC_FILE"
echo "alias truecrypt2john='$pwd/john/run/truecrypt2john.py'" | sudo tee -a "$RC_FILE"
echo "alias tgtshadow='$pwd/john/run/tgtshadow'" | sudo tee -a "$RC_FILE"
echo "alias as4002john='$pwd/john/run/as4002john'" | sudo tee -a "$RC_FILE"
echo "alias hccap2john='$pwd/john/run/hccap2john.py'" | sudo tee -a "$RC_FILE"
echo "alias netscreenpwd2john='$pwd/john/run/netscreenpwd2john.py'" | sudo tee -a "$RC_FILE"
echo "alias 7z2john='$pwd/john/run/7z2john.pl'" | sudo tee -a "$RC_FILE"
echo "alias keychain2john='$pwd/john/run/keychain2john.py'" | sudo tee -a "$RC_FILE"
echo "alias dmg2john='$pwd/john/run/dmg2john.py'" | sudo tee -a "$RC_FILE"
echo "alias ios7kdf='$pwd/john/run/ios7kdf'" | sudo tee -a "$RC_FILE"
echo "alias lion2john='$pwd/john/run/lion2john.py'" | sudo tee -a "$RC_FILE"
echo "alias putty2john='$pwd/john/run/putty2john.py'" | sudo tee -a "$RC_FILE"
echo "alias tcrypt2john='$pwd/john/run/tcrypt2john.py'" | sudo tee -a "$RC_FILE"
echo "alias vncpcap2john='$pwd/john/run/vncpcap2john.py'" | sudo tee -a "$RC_FILE"
echo "alias xlsx2john='$pwd/john/run/xlsx2john.py'" | sudo tee -a "$RC_FILE"

# Restarting shell
source $RC_FILE

