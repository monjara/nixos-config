{ pkgs, ... }:
{
  imports = [
    ./common.nix
  ];

  home.packages = with pkgs; [ ];

  programs.fish = {
    enable = true;

    shellAliases = {
      nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#x395";
      nix-test = "sudo nixos-rebuild test --flake /etc/nixos#x395";
      nix-clean = "nix-store --gc";
    };
  };
}

