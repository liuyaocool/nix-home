# 安装

1. `./install`
    - 重启服务 `sudo systemctl restart nix-daemon.service`
2. 重新登录后 校验 `nix --version`
3. `/etc/nix/nix.conf` 中添加
    ```conf
    experimental-features = nix-command flakes
    substituters = https://mirrors.ustc.edu.cn/nix-channels/store https://cache.nixos.org/
    ```
4. 首次激活: `./activate`

