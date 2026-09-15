{ pkgs, lib, ... }:

{
  users.users.ya = {
    name = "ya";
    home = "/Users/ya";
  };

  environment.systemPackages = [
    pkgs.vim
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = 6;

  nixpkgs.hostPlatform = "aarch64-darwin";

  programs.fish.enable = true;

  environment.shells = [
    pkgs.fish
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "slack"
      "google-chrome"
      "vscode"
      "claude-code"
      "discord"
      "discord-unwrapped"
    ];
}
