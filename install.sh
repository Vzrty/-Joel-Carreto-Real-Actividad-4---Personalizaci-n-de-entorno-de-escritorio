#!/bin/bash

sudo apt update
sudo apt install -y i3 polybar rofi feh git

mkdir .p ~/.config
cp -r config/i3 ~/.config/
cp -r config/polybar ~/.config/
cp -r config/rofi ~/.config/

mkdir -p ~/Descargas
cp wallpapers/fondo.jpeg ~/Descargas/windows-10-stock-hd-cells-glowing-dark-22-09-2024-1727068449-hd-wallpaper.jpeg

chmod +x ~/.config/polybar/launch.sh

echo "Entorno de escritorio instalado satisfactoriamente. Pulsa Win + Shift + R para actualizarlo"
