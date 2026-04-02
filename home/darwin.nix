{ ... }:
{
  imports = [
    ./common.nix
    ./gui.nix
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      nix-switch = "sudo darwin-rebuild switch --flake /etc/nix-darwin#macbook";
      nix-test = "sudo darwin-rebuild test --flake /etc/nix-darwin#macbook";
      nix-clean = "sudo nix-collect-garbage -d";
    };
  };
}

