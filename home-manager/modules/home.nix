{
    home.sessionPath = [
        "$HOME/bin"
        "$HOME/.cargo/bin"
    ];

    home.file = {
        ".local/share" = { source = ../home/local_share; recursive = true; };
        ".config"      = { source = ../home/config;      recursive = true; };
        "bin"          = { source = ../bin;         recursive = true; };
        ".cargo"       = { source = ../home/cargo;   recursive = true; };
        # ".vimrc".source = ./home/.vimrc;
    };

    home.sessionVariables = {
        RUSTUP_DIST_SERVER = "https://mirrors.tuna.tsinghua.edu.cn/rustup";
        RUSTUP_UPDATE_ROOT = "https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup";
    };
}
