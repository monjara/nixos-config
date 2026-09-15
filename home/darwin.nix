{ pkgs, ... }:
{
  home.username = "ya";
  home.homeDirectory = "/Users/ya";

  imports = [
    ./common.nix
    ./gui.nix
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
    };
  };
}
