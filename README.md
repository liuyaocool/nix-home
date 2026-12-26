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

# cachyos

## 删除原始自带程序

> pacman -Qi xxx 查看哪些包依赖此包  
> pactree -r xxx 查看依赖树  

- `rm ~/.zshrc`
- `mv .bashrc .bashrc.bak`
- `mv .bash_profile .bash_profile.bak`
- `sudo pacman -Rns cachyos-zsh-config zsh-autosuggestions zsh-completions zsh-history-substring-search zsh-syntax-highlighting zsh-theme-powerlevel10k oh-my-zsh-git zsh`
- `sudo pacman -Rns cachyos-fish-config fastfetch fish cachyos-micro-settings micro`
- `sudo pacman -Rns wget unzip bind vim shelly git`
- > libvlc 3.0.24-8.1
	- `pacman -Qq | grep '^vlc-plugins-' | sudo pacman -Rns -`
	- `pacman -Qq | grep '^vlc-plugin-' | sudo pacman -Rns -`
	- `sudo pacman -Rns chromaprint gst-libav gst-plugins-bad ffmpeg ffmpegthumbnailer`
