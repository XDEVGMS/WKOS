#!/bin/bash
clear

# Capture the actual absolute path when the script starts
SCRIPT_PATH="$(realpath "$0")"
# Cleanup script safely
cleanup() {
  sudo rm -f -- "$SCRIPT_PATH"
}
trap cleanup EXIT

cat << "EOF"
__        __   _     _  __           ___  ____  
\ \      / /__| |__ | |/ /___ _   _ / _ \/ ___| 
 \ \ /\ / / _ \ '_ \| ' // _ \ | | | | | \___ \ 
  \ V  V /  __/ |_) | . \  __/ |_| | |_| |___) |
   \_/\_/ \___|_.__/|_|\_\___|\__, |\___/|____/ 
                              |___/             
							  
--- Update LauncherOTA for WebKeyOS | GMS ------------------	
------------------------------------- G-XDEV v2.1 - 2026 ---
EOF

echo ""

# Message update
echo "Upadete LauncherOTA for WebKeyOS Core"

HOMEDIR=$( getent passwd "$USER" | cut -d: -f6 )

if [ $USER = root ] ; then
  echo "You are root";
  sudo=""
else
  sudo="sudo "
fi

# Check or create the required folder structure to hold the installation
cd ~/ || exit
cd webkeyos || exit



# Determine the CPU architecture of the host
if [[ $(uname -m) == "x86_64" ]]; then
  arch="amd64"
elif [[ $(uname -m) == "aarch64" ]]; then
  arch="arm64"
elif [[ $(uname -m) == "armv"* ]]; then
  arch="arm"
else
  read -p "Enter the target architecture (e.g. linux_amd64, darwin_amd64, windows_amd64): " arch
fi

# Check if the platform is supported for the LauncherOTA for WebKeyOS
if [[ "$arch" == "amd64" || "$arch" == "arm" || "$arch" == "arm64" ]]; then
  # Ask if the user wants to install the LauncherOTA Update
  read -p "Do you want to Download the LauncherOTA Update? [y/n] " answer
  case ${answer:0:1} in
      y|Y )
      
          # Prepare WebKeyOS services to Update LauncherOTA
          echo "WebKeyOS Stoped Services for Update LauncherOTA"
          sudo systemctl stop webkeyos
      
          # Download the appropriate binary LauncherOTA
          echo "Downloading LauncherOTA from Release Oficial Github"
          case "$arch" in
              amd64)
                  launcher_url="https://github.com/XDEVGMS/WKOS/releases/download/main/launcherOTA_linux_amd64"
                  ;;
              arm)
                  launcher_url="https://github.com/XDEVGMS/WKOS/releases/download/main/launcherOTA_linux_arm"
                  ;;
              arm64)
                  launcher_url="https://github.com/XDEVGMS/WKOS/releases/download/main/launcherOTA_linux_arm64"
                  ;;
              *)
                  echo "Unsupported architecture for LauncherOTA"
                  ;;
          esac
          if [[ -n "$launcher_url" ]]; then
              wget -O launcher "${launcher_url}"
              chmod +x launcher
              echo "WebKeyOS LauncherOTA has been Updated successfully!"
			  echo "Restarting WebKeyOS Core Services"
              sudo systemctl start webkeyos
              echo "WebKeyOS Core Online!"
              
          fi
          ;;
      * )
          echo "WebKeyOS LauncherOTA Update canceled"
          
          ;;
  esac
fi

