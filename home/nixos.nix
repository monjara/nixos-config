{ pkgs, ... }:
{
  imports = [
    ./common.nix
    ./gui.nix
  ];

  home.packages = with pkgs; [
    firefox-devedition
    gcc
    gnumake
    wl-clipboard
    xclip
    libinput
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      work = "cd ~/Develop/work";
      dotfiles = "cd ~/dotfiles";
      nixos-config = "cd ~/nixos-config";
      memo = "nvim ~/Documents/memo.md";
    };
  };
}
