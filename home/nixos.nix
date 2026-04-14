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
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#p14s";
      nix-test = "sudo nixos-rebuild test --flake /etc/nixos#p14s";
      nix-clean = "nix-store --gc && sudo nix-collect-garbage --delete-old && nix-collect-garbage --delete-old";
      nix-list = "nix-rebuild --list-generations";
    };
  };
}
