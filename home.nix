{ pkgs, ... }:
{
  home.stateVersion = "25.05";

  programs.git = {
    enable = true;
    userName = "monjara";
    userEmail = "yaginumtt@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
      core.editor = "nvim";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
  };

  programs.zsh = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nrt = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
    };
  };

  home.packages = with pkgs; [
    git
    ripgrep
  ];
}
