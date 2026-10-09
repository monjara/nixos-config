{ pkgs, ... }:
{
  home.username = "ya";
  home.homeDirectory = "/Users/ya";

  imports = [
    ./common.nix
    ./gui.nix
  ];

  home.packages = with pkgs; [
    keycastr
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      winfo = "nvim ~/Develop/weel/info.txt";

      work = "cd ~/Develop/work";
      dotfiles = "cd ~/Develop/dotfiles";
      nixos-config = "cd ~/Develop/work/nixos-config";
      memo = "nvim ~/Documents/memo.md";
      todo = "nvim ~/Documents/todo.md";
    };
  };
}
