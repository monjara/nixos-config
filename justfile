update:
    nix flake update

clean:
    nix-store --gc && sudo nix-collect-garbage --delete-old && nix-collect-garbage --delete-old

switch-p14s:
    sudo nixos-rebuild switch --flake .#p14s

test-p14s:
    sudo nixos-rebuild test --flake .#p14s

list-p14s:
    nixos-rebuild list-generations

switch-darwin:
    sudo darwin-rebuild switch --flake .#macbook

test-darwin:
    sudo darwin-rebuild test --flake .#macbook

list-darwin:
    sudo darwin-rebuild --list-generations

switch-x395:
    sudo nixos-rebuild switch --flake .#x395

test-x395:
    sudo nixos-rebuild test --flake .#x395
