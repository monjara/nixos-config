update:
    nix flake update

switch-p14s:
    sudo nixos-rebuild switch --flake .#p14s

test-p14s:
    sudo nixos-rebuild test --flake .#p14s

clean-p14s:
    nix-store --gc && sudo nix-collect-garbage --delete-old && nix-collect-garbage --delete-old

list-p14s:
    nix-rebuild --list-generations

switch-darwin:
    sudo darwin-rebuild switch --flake .#macbook
