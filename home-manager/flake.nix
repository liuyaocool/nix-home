{
    description = "CachyOS Home Manager";

    inputs = {
        # nixpkgs.url = "https://mirrors.ustc.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.xz";
        nixpkgs.url = "git+https://mirrors.tuna.tsinghua.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, home-manager, ... }:
    {
        packages.x86_64-linux.home-manager = home-manager.packages.x86_64-linux.default;
        packages.aarch64-linux.home-manager = home-manager.packages.aarch64-linux.default;

        homeConfigurations.x86_64 =
            home-manager.lib.homeManagerConfiguration {
                pkgs = nixpkgs.legacyPackages.x86_64-linux;
                modules = [ ./home.nix ];
            };

        homeConfigurations.aarch64 =
            home-manager.lib.homeManagerConfiguration {
                pkgs = nixpkgs.legacyPackages.aarch64-linux;
                modules = [ ./home.nix ];
            };
    };
}
