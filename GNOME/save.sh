dconf dump /org/gnome/ > gnome-settings.ini
rsync -avh --delete ~/.local/share/gnome-shell/extensions/ extensions

mkdir -p fonts
rsync -avh --delete ~/.local/share/fonts/ fonts/
