#!/bin/bash

sudo apt update
sudo apt install -y i3 polybar rofi feh git

DIR_DESCARGAS=$(sudo -u $SUDO_USER xdg-user-dir DOWNLOAD)

mkdir -p /home/$SUDO_USER/.config
mkdir -p "$DIR_DESCARGAS"

cp -r config/i3 /home/$SUDO_USER/.config/
cp -r config/polybar /home/$SUDO_USER/.config/
cp -r config/rofi /home/$SUDO_USER/.config/

cp wallpapers/fondo.jpeg "$DIR_DESCARGAS/windows-10-stock-hd-cells-glowing-dark-22-09-2024-1727068449-hd-wallpaper.jpeg"

chown -R $SUDO_USER:$SUDO_USER /home/$SUDO_USER/.config
chown -R $SUDO_USER:$SUDO_USER "$DIR_DESCARGAS"
chmod +x /home/$SUDO_USER/.config/polybar/launch.sh

echo ""
echo "================================================================================================="
echo "¡Instalación completada!"
echo "Cierra sesión e inicia de nuevo sesión seleccionando i3 en la rueda dentada de abajo a la derecha"
echo "================================================================================================="
echo ""
