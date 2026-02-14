{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }:
  let
    system = "x86_64-linux"; # ARMなら aarch64-linux
  in
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.users.ya = { pkgs, lib, ... }: {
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
                gcc
                gnumake
                lua-language-server
                lua5_1
                pkg-config
                tree-sitter
              ];
            };

            programs.zsh = {
              enable = true;
              enableCompletion = true;

              history = {
                size = 1000;
                save = 1000;
                ignoreAllDups = true;
                share = true;
              };

              shellAliases = {
                nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
                nix-test = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
                nix-clean = "nix-store --gc";

                ga = "git add";
                gc = "git commit";
                gp = "git push -u";
                gl = "git log";
                gs = "git status";
                vf = "nvim $(fzf)";

                work = "cd ~/Develop/work";
                dotfiles = "cd ~/dotfiles";
                nixos-config = "cd ~/nixos-config";
                todo = "nvim ~/Documents/todo.md";
              };

              sessionVariables = {
                LANG = "ja_JP.UTF-8";
                TERM = "screen-256color";
                EDITOR = "nvim";
              };

              initContent = lib.mkMerge [
                (lib.mkBefore ''
                # Set up the prompt
                autoload -Uz promptinit
                promptinit

                PROMPT='%~ %# '
              '')

              (''
                setopt histignorealldups sharehistory

                # bindkey
                autoload -Uz edit-command-line
                zle -N edit-command-line

                bindkey -v
                bindkey -M viins 'jj' vi-cmd-mode
                bindkey -M viins '^v' edit-command-line
                bindkey -M vicmd '^v' edit-command-line
                bindkey -M viins '^l' accept-line
                bindkey -M vicmd '^l' accept-line

                # Use modern completion system
                autoload -Uz compinit
                compinit

                zstyle ':completion:*' auto-description 'specify: %d'
                zstyle ':completion:*' completer _expand _complete _correct _approximate
                zstyle ':completion:*' format 'Completing %d'
                zstyle ':completion:*' group-name ""
                zstyle ':completion:*' menu select=2
                zstyle ':completion:*' list-colors ""
                zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
                zstyle ':completion:*' matcher-list "" 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
                zstyle ':completion:*' menu select=long
                zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
                zstyle ':completion:*' use-compctl false
                zstyle ':completion:*' verbose true

                zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
                zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

                GIT_PS1_SHOWDIRTYSTATE=true
                GIT_PS1_SHOWUNTRACKEDFILES=true
                GIT_PS1_SHOWSTASHSTATE=true
                GIT_PS1_SHOWUPSTREAM=auto

                # .zsh_local読み込み
                [ -f $HOME/.zshrc_local ] && source $HOME/.zshrc_local

                # fzf（後述の programs.fzf.enable を使うなら不要）
                [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
              '')
              ];
            };

            programs.tmux = {
              enable = true;

              extraConfig = ''
                set -g mouse on
                set -g mode-keys vi
                set -sg escape-time 10

                set -g default-terminal "screen-256color"
                set -sa terminal-overrides ",*:Tc"
                set -g focus-events on

                bind-key -T copy-mode-vi v send-keys -X begin-selection
                bind-key -T copy-mode-vi y send -X copy-pipe-and-cancel \
                  "command -v wl-copy >/dev/null 2>&1 && wl-copy || xclip -selection clipboard"
                bind-key -T copy-mode-vi Enter send -X copy-pipe-and-cancel \
                  "command -v wl-copy >/dev/null 2>&1 && wl-copy || xclip -selection clipboard"
              '';
            };

            programs.alacritty = {
              enable = true;

              settings = {
                window = {
                  decorations = "None";
                  startup_mode = "Windowed";
                  dynamic_title = true;
                  padding = {
                      x = 20;
                      y = 20;
                  };
                };

                env = {
                  TERM = "xterm-256color";
                };

                font = {
                  size = 14.0;
                  normal = { family = "JetBrainsMono Nerd Font"; style = "Regular"; };
                  bold   = { family = "JetBrainsMono Nerd Font"; style = "Bold"; };
                  italic = { family = "JetBrainsMono Nerd Font"; style = "Italic"; };
                };
              };
            };

            xdg.enable = true;

            nixpkgs.config.allowUnfreePredicate = pkg:
              builtins.elem (lib.getName pkg) [
                "slack"
                "google-chrome"
              ];
            home.packages = with pkgs; [
              cargo
              firefox
              firefox-devedition
              google-chrome
              fzf
              gh
              git
              luarocks
              nodePackages.pnpm
              nodejs_22
              python3
              ripgrep
              rust-analyzer
              rustc
              tailwindcss-language-server
              tig
              tmux
              slack
              wl-clipboard
              xclip
            ];
          };
        }
      ];
    };
  };
}
