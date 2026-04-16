#!/bin/bash

# Apt Update and Upgrade
#sudo apt update && sudo apt upgrade

# Install Nmap
sudo apt install nmap

# Install Wireshark
sudo apt install wireshark

# Install Hashid
sudo apt install hashid

# Install Hashcat 
sudo apt install hashcat

# Setup SecList 
#git clone https://github.com/danielmiessler/SecLists.git
# mv $pwd/SecLists /usr/share/SecLists

# Set Up John the ripper jumbo
#sudo apt install git build-essential libssl-dev zlib1g-dev
#git clone https://github.com/openwall/john -b bleeding-jumbo john
cd ./john/src
./configure && make -s clean && make -sj4


# Adding to zshrc or bashrc to use it from anywhere
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

read -p "Which shell do you use? (1) bash (2) zsh: " shell_choice
if [ "$shell_choice" = "1" ]; then
    RC_FILE="$HOME/.bashrc"
elif [ "$shell_choice" = "2" ]; then
    RC_FILE="$HOME/.zshrc"
else
    echo "Invalid choice. Defaulting to .bashrc"
    RC_FILE="$HOME/.bashrc"
fi

cat >> "$RC_FILE" << EOF
# John the Ripper Jumbo Setup
export PATH="\$PATH:$SCRIPT_DIR/john/run:\$HOME/bin"
export JOHN_SYSTEMWIDE_HOME="$SCRIPT_DIR/john/run"

john() { $SCRIPT_DIR/john/run/john "\$@"; }
zip2john() { $SCRIPT_DIR/john/run/zip2john "\$@"; }
rar2john() { $SCRIPT_DIR/john/run/rar2john "\$@"; }
pdf2john() { $SCRIPT_DIR/john/run/pdf2john.py "\$@"; }
ssh2john() { $SCRIPT_DIR/john/run/ssh2john.py "\$@"; }
pfx2john() { $SCRIPT_DIR/john/run/pfx2john.py "\$@"; }
keepass2john() { $SCRIPT_DIR/john/run/keepass2john "\$@"; }
gpg2john() { $SCRIPT_DIR/john/run/gpg2john "\$@"; }
wpa2john() { $SCRIPT_DIR/john/run/wpa2john.py "\$@"; }
office2john() { $SCRIPT_DIR/john/run/office2john.py "\$@"; }
bitlocker2john() { $SCRIPT_DIR/john/run/bitlocker2john.py "\$@"; }
truecrypt2john() { $SCRIPT_DIR/john/run/truecrypt2john.py "\$@"; }
tgtshadow() { $SCRIPT_DIR/john/run/tgtshadow "\$@"; }
as4002john() { $SCRIPT_DIR/john/run/as4002john "\$@"; }
hccap2john() { $SCRIPT_DIR/john/run/hccap2john.py "\$@"; }
netscreenpwd2john() { $SCRIPT_DIR/john/run/netscreenpwd2john.py "\$@"; }
7z2john() { $SCRIPT_DIR/john/run/7z2john.pl "\$@"; }
keychain2john() { $SCRIPT_DIR/john/run/keychain2john.py "\$@"; }
dmg2john() { $SCRIPT_DIR/john/run/dmg2john.py "\$@"; }
ios7kdf() { $SCRIPT_DIR/john/run/ios7kdf "\$@"; }
lion2john() { $SCRIPT_DIR/john/run/lion2john.py "\$@"; }
putty2john() { $SCRIPT_DIR/john/run/putty2john.py "\$@"; }
tcrypt2john() { $SCRIPT_DIR/john/run/tcrypt2john.py "\$@"; }
vncpcap2john() { $SCRIPT_DIR/john/run/vncpcap2john.py "\$@"; }
xlsx2john() { $SCRIPT_DIR/john/run/xlsx2john.py "\$@"; }
EOF

# Restarting shell
source $RC_FILE
