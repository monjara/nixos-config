{ pkgs, ... }:
{
  home.stateVersion = "26.05";

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "monjara";
        email = "yaginumtt@gmail.com";
      };
      init.defaultBranch = "main";
      core.editor = "nvim";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;

    extraPackages = with pkgs; [
      lua5_1
      gcc
      gnumake
      pkg-config
    ];
  };

  programs.zsh = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nrt = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
    };
  };

  fonts.fontconfig.enable = true;

  xdg.enable = true;

  home.packages = with pkgs; [
    git
    ripgrep
  ];
}

