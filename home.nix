{ pkgs, ... }:
{
  home.stateVersion = "26.05";

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "monjara";
        email = "yaginumtt@gmail.com";
      };
      init.defaultBranch = "main";
      core.editor = "nvim";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;

    extraPackages = with pkgs; [
      lua5_1
      gcc
      gnumake
      pkg-config
      lua-language-server
    ];
  };

  programs.zsh = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nrt = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
    };
  };

  programs.alacritty = {
    enable = true;

    settings = {
      window = {
        decorations = "full";
        startup_mode = "Windowed";
        dynamic_title = true;
      };

      env = {
        TERM = "xterm-256color";
      };

      font = {
        size = 16.0;
        normal = { family = "JetBrainsMono Nerd Font"; style = "Regular"; };
        bold   = { family = "JetBrainsMono Nerd Font"; style = "Bold"; };
        italic = { family = "JetBrainsMono Nerd Font"; style = "Italic"; };
      };
    };
  };

  xdg.enable = true;

  home.packages = with pkgs; [
    git
    ripgrep
    tig
    tmux
    cargo
    rustc
    rust-analyzer
  ];
}

