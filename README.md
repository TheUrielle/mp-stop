# mp-stop </br> [![License: MIT](https://img.shields.io/badge/license-MIT-green?style=flat)](LICENSE) [![Ko-fi](https://img.shields.io/badge/Ko--fi-Buy%20Me%20a%20Coffee-F16061?style=flat&logo=ko-fi&logoColor=white)](https://ko-fi.com/theurielle)

mpvpaper installation including a script for automaticly pausing and resuming mpvpaper on hyprland when a window is fullscreened.

## What does the script do?
It checks with hyprctl if the focused window is fullscreened, after that it calls mpvpapers socket to pause or resume.

## Info
This package runs mpvpaper for you so it will conflict with other instances of mpvpaper.
You are required to stop running mpvpaper through hyprland instead just start the mp-stop service.
Starting the service doesnt require root (sudo) privilages.

## Dependencies
For Arch Linux:
```
sudo pacman -Sy hyprland mpvpaper socat git
```

## Installation
Manual:
```
git clone https://github.com/TheUrielle/mp-stop.git
cd mp-stop
makepkg -si
```

## Running
first you need to set a wallpaper in the config file located in:
```
$HOME/.config/mp-stop/wallpapers.conf
```
```
# Enabling
systemctl --user start mp-stop service
systemctl --user enable mp-stop service
# Disabling
systemctl --user stop mp-stop service
systemctl --user disable mp-stop service
```

## Future updates
- Making the code more compatible with wallpaper changers
- Maybe adding other WM/DE support
