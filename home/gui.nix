{ pkgs, ... }:
{
  home.packages = with pkgs; [
    dbeaver-bin
    google-chrome
    slack
    vscode
    discord
  ];
}
