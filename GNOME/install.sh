sudo apt update
sudo apt install gnome-shell-extension-manager

rsync -avh --delete extensions/ ~/.local/share/gnome-shell/extensions/
dconf load /org/gnome/ < gnome-settings.ini

curl https://raw.githubusercontent.com/aunetx/blur-my-shell/refs/heads/master/scripts/rounded_blur_build.sh | bash -s -- -i

mkdir -p ~/.local/share/fonts
rsync -avh fonts/ ~/.local/share/fonts/
fc-cache -f
