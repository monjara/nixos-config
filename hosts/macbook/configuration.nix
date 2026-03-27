{ pkgs, lib, ... }:
{
  imports = [
  ];

  networking.hostName = "macbook";

  # 例
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  users.users.ya = {
    name = "ya";
    home = "/Users/ya";
  };

  system.stateVersion = 6;

  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [ "slack" "google-chrome" "vscode" ];
}
