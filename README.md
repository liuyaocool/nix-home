# 安装

1. `./install`
    - 重启服务 `sudo systemctl restart nix-daemon.service`
2. 重新登录后 校验 `nix --version`
3. `/etc/nix/nix.conf` 中添加
    ```conf
    experimental-features = nix-command flakes
    # substituters = https://cache.nixos.org/
    substituters = https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store?priority=10 https://mirrors.ustc.edu.cn/nix-channels/store?priority=20
    ```
4. 首次激活: `./activate`
5. 安装的时候如果设置了代理， 代理会自动加到服务里， 则需修改以下文件去除代理
    - `sudo vim /etc/systemd/system/nix-daemon.service.d/override.conf`
6. 删除旧的，统一指向github仓库
    - `nix registry remove nixpkgs`
    - `nix registry add nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable`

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
