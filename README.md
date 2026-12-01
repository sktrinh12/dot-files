# dot-files 

### nvim-lua
- nvim lua config files and setup

### zshrc
- zshrc file
```bash
sudo apt install zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Download and install nvm:
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash
\. "$HOME/.nvm/nvm.sh"
nvm install 26
node -v
npm -v

npm install -g tree-sitter-cli
sudo apt install fd-find
sudo apt install -y gpg wget
sudo mkdir -p /etc/apt/keyrings
wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
sudo apt update && sudo apt install -y eza
```

### tmux
- tmux config file
- need to instlal TPM and cappuchin colour theme
```bash
sudo apt install tmux
```

### neovim:
```bash
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux64.tar.gz
sudo rm -rf /opt/nvim
sudo tar -C /opt -xzf nvim-linux64.tar.gz
# in zshrc
export PATH="$PATH:/opt/nvim-linux64/bin"
# install conform formatters
python3 -m pip install sqlparse
npm install -g prettier
sudo apt install shfmt
python3 -m pip install black
```

### batcat config:
```bash
sudo apt install bat
mkdir -p "$(batcat --config-dir)/themes"
wget -P "$(batcat --config-dir)/themes" https://github.com/catppuccin/bat/raw/main/themes/Catppuccin%20Mocha.tmTheme
batcat cache --build
batcat --list-themes | grep -i catppuccin 
```

### fzf install:
```bash
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install
```

### ripgrep install:

```bash
curl -LO https://github.com/BurntSushi/ripgrep/releases/download/14.1.0/ripgrep_14.1.0-1_amd64.deb
sudo dpkg -i ripgrep_14.1.0-1_amd64.deb
```

### tmux install:
```bash
sudo apt install tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# for tpm install of plugins
Press prefix + I (capital i, as in Install) to fetch the plugin
```

### gnome terminal catppuccin theme:
```bash
curl -L https://raw.githubusercontent.com/catppuccin/gnome-terminal/v1.0.0/install.py | python3 -
# then select profile in settings and add the `tmux` command in custom shell
```

### nerd font:
```bash
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/Hack.zip
unzip Hack.zip -d ~/.local/share/fonts
fc-cache -fv
fc-list | grep "Hack Nerd Font"
# click hamburger menu -> profile name -> check `Custom Font` in `Text` tab and select `Hack Nerd Font Mono`
```

### miniconda install:
```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
bash Miniconda3-latest-Linux-x86_64.sh
rm Miniconda3-latest-Linux-x86_64.sh
~/miniconda3/bin/conda init
conda update -n base -c defaults conda
```

### git-credentials-manager install:
```bash
wget https://github.com/git-ecosystem/git-credential-manager/releases/download/v{VERSION}/gcm-linux_amd64.{VERSION}.tar.gz
tar -xvzf gcm-linux_amd64.{VERSION}.tar.gz
sudo mkdir -p /usr/local/git-credential-manager
sudo mv git-credential-manager libHarfBuzzSharp.so libSkiaSharp.so /usr/local/git-credential-manager
sudo ln -s /usr/local/git-credential-manager/git-credential-manager /usr/local/bin/git-credential-manager
git config --global credential.helper "/usr/local/bin/git-credential-manager"
git-credential-manager --version
rm -rf gcm-linux_amd64.{VERSION}.tar.gz
git config --global credential.credentialStore cache 
git config --global credential.credentialStore
```

### postman install:
```bash
# download the tar file from website
tar -xvzf postman-linux-x64.tar.gz
sudo mv Postman /opt/
sudo ln -s /opt/Postman/Postman /usr/local/bin/postman
vi ~/.local/share/applications/postman.desktop

# create this file with content:
[Desktop Entry]
Version=1.0
Name=Postman
Comment=Postman API Client
Exec=/opt/Postman/Postman %U
Icon=/opt/Postman/app/resources/app/assets/icon.png
Terminal=false
Type=Application
Categories=Development;

# then change file permissions
chmod +x ~/.local/share/applications/postman.desktop
```
