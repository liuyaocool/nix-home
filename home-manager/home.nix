{ config, pkgs, ... }:
{
    imports = [
		# ./modules/git.nix
		./modules/home.nix
		./modules/input_method.nix
		./modules/pkgs.nix
		./modules/shell.nix
		./modules/sublime.nix
		./modules/vim.nix
		./modules/waybar.nix
    ];
    
    home.username = "liuyao";
    home.homeDirectory = "/home/liuyao";
    home.stateVersion = "26.11";

    # 把 home-manager 命令安装到你的用户环境里，方便以后直接运行
    # home-manager switch 默认查找 ~/.config/home-manager/flake.nix 下的当前用户名的配置
    programs.home-manager.enable = true;

    # 启用 fzf，并在 Home Manager 支持的 Shell 中配置集成。比如在 Zsh 中：
    # - Ctrl + R：模糊搜索命令历史。
    # - Ctrl + T：搜索文件，把选中的路径插入命令行。
    # - Alt + C：搜索目录并切换过去。
    # programs.fzf.enable = true;

  #programs.direnv = {
   # enable = true;
   # nix-direnv.enable = true;
  #};
}
