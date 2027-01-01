{ pkgs, ... }:
{
    nixpkgs.config.allowUnfree = true;

    home.packages = with pkgs; [
        # 字体
        source-code-pro
        wqy_microhei

        # 桌面环境
        awww
        # niri
        # noctalia

        # 终端
        zsh
        fastfetch
        foot
        htop
        # micro
        killall
        dpkg
        evtest
        jq
        tree
        imagemagick
        net-tools
        nethogs
        whois
        wl-clipboard
        unzip
        unrar
        zip
        _7zz
        smem
        wev
        wget
        # xprop
        # alacritty # 终端 nix安装启动报错

        fontforge
        tigervnc
        wpsoffice-cn
        # chromium
        google-chrome
        # firefox-devedition
        nautilus # gnome文件管理器
        rofi
        grim
        slurp
        swappy
        imv
        vscode
        wayvnc

        # sunshine
        # === openGL: 与宿主机 需要兼容层 ===
        # obs-studio
        # moonlight-qt
        # freecad
        # krita
    
        wf-recorder
        # ffmpeg
        ffmpegthumbnailer
        mpv
    
        #gcc              # 安装 GNU 编译器集合
        #gnumake          # 通常编译还需要 make
        #binutils         # 包含 ld、as 等基础工具
        #pkg-config       # 用于管理编译标志
        #gnumake
        #go
    
        bind             # nslookup:DNS查询
        # hyprpolkitagent  # 密码认证弹窗
        # iw               # 无线网卡
        
        # ==== sudo
        # iftop # 网络监控
        

        (ranger.overridePythonAttrs (old: {
            pname = "ranger-fm";
        }))
    ];
}
