{ pkgs, lib, config, ... }:
{
  imports = [
    ./common.nix
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      nix-switch = "sudo darwin-rebuild switch --flake /etc/nix-darwin#macbook";
      nix-test = "sudo dawin-rebuild test --flake /etc/nix-darwin#macbook";
    };
  };
}

