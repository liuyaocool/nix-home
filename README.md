# 安装

- 安装nix: `./install`
- 安装配置文件的程序: `./home-manager/bin/nix-rebuild`
    - 后续改配置装文件 执行这条命令即可
- 重启服务 `sudo systemctl restart nix-daemon.service`
- 删除旧的，统一指向github仓库
    - `nix registry remove nixpkgs`
    - `nix registry add nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable`
- 激活(非必需执行)
    - `nix run ./home-manager#home-manager -- switch --flake ./home-manager#$(uname -m)`

# 修改nix管理的配置文件

删除后即可修改

# cachyos

## 删除原始自带程序

> pacman -Qi xxx 查看哪些包依赖此包  
> pactree -r xxx 查看依赖树  

- `rm ~/.zshrc`
- `mv .bashrc .bashrc.bak`
- `mv .bash_profile .bash_profile.bak`
- `sudo pacman -Rns cachyos-zsh-config zsh-autosuggestions zsh-completions zsh-history-substring-search zsh-syntax-highlighting zsh-theme-powerlevel10k oh-my-zsh-git zsh`
- `sudo pacman -Rns cachyos-fish-config fastfetch fish cachyos-micro-settings micro`
- `sudo pacman -Rns wget unzip bind vim shelly git nano-syntax-highlighting nano`
- > libvlc 3.0.24-8.1
	- `pacman -Qq | grep '^vlc-plugins-' | sudo pacman -Rns -`
	- `pacman -Qq | grep '^vlc-plugin-' | sudo pacman -Rns -`
	- `sudo pacman -Rns chromaprint gst-libav gst-plugins-bad ffmpeg ffmpegthumbnailer`

## 开机启动图形化

1. 安装 `sudo pacman -S greetd`
    - > greetd-regreet 可选
2. 检查配置 `cat /usr/share/wayland-sessions/hyprland.desktop`
    - 有这一行可直接用 `Exec=/usr/bin/start-hyprland`
    ```desktop
    [Desktop Entry]
    Name=Hyprland
    Comment=An intelligent dynamic tiling Wayland compositor
    Exec=/usr/bin/start-hyprland
    Type=Application
    DesktopNames=Hyprland
    Keywords=tiling;wayland;compositor;
    ```
3. 配置 greetd `sudo vim /etc/greetd/config.toml`
    ```toml
    [terminal]
    vt = 1
    [initial_session]
    command = "start-hyprland"
    user = "liuyao"
    [default_session]
    command = "agreety --cmd /bin/sh"
    user = "greeter"
    ```
4. 开机启动 `sidp systemctl enable greetd`

## sunshine

1. 安装: `sudo pacman -S sunshine`
2. 开启防火墙
    ```bash
    sudo ufw allow 47984/tcp
    sudo ufw allow 47989/tcp
    sudo ufw allow 48010/tcp
    sudo ufw allow 47998:48000/udp
    sudo ufw allow 48002/udp
    sudo ufw allow 48010/udp
    sudo ufw status
    ```
3. 查看服务: `pacman -Ql sunshine | grep systemd`
4. 启动: `systemctl --user enable --now app-dev.lizardbyte.app.Sunshine.service`
