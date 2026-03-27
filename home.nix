{ pkgs, lib, config, ... }:
{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    awscli2
    dbeaver-bin
    eza
    firefox-devedition
    fish-lsp
    fzf
    gcc
    gh
    git
    gnumake
    google-chrome
    lua-language-server
    lua5_1
    luarocks
    nixd
    pkg-config
    python3
    ripgrep
    slack
    tig
    tmux
    tombi
    tree-sitter
    vscode
    vscode-langservers-extracted
    wl-clipboard
    xclip
  ];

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
    plugins = [
      pkgs.vimPlugins.nvim-treesitter
    ];
    extraPackages = with pkgs; [
      nodejs_22
    ];
  };

  programs.fish = {
    enable = true;

    shellAliases = {
      nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nix-test = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
      nix-clean = "nix-store --gc";
      # _nis = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      # _nit = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
      # _nix = "nix-store --gc";
      nix-template = "nix flake show templates";

      ga = "git add";
      gc = "git commit";
      gp = "git push -u";
      gl = "git log";
      gs = "git status";
      vf = "nvim $(fzf)";
      ls = "eza";
      vit = "nvim $(nikki)";

      work = "cd ~/Develop/work";
      dotfiles = "cd ~/dotfiles";
      nixos-config = "cd ~/nixos-config";
      todo = "nvim ~/Documents/todo.md";

      # milyte
      milyte = "cd ~/Develop/work/milyte/";
      juspar = "cd ~/Develop/work/milyte/juspar/";
    };

    interactiveShellInit = ''
      fish_add_path $HOME/Develop/bin
      function fish_right_prompt
        if set -q IN_NIX_SHELL
          set_color brmagenta
          echo -n "[dev]"
          set_color normal
        end
      end
      function fish_clipboard_copy
          command wl-copy
      end

      fish_vi_key_bindings

      function fish_user_key_bindings
          bind -M insert jj "if commandline -P; commandline -f cancel; else; set fish_bind_mode default; commandline -f backward-char force-repaint; end"
      end

      set -g __fish_git_prompt_showdirtystate 1
      set -g __fish_git_prompt_showstagedstate 1
      set -g __fish_git_prompt_showuntrackedfiles 1
      set -g __fish_git_prompt_showupstream 1
      set -g __fish_git_prompt_showcolorhints 1
      set -g __fish_git_prompt_show_informative_status 1
      # staged
      set -g __fish_git_prompt_char_stagedstate '●'
      # unstaged
      set -g __fish_git_prompt_char_dirtystate '✗'
      # untracked
      set -g __fish_git_prompt_char_untrackedfiles '…'
      # clean
      set -g __fish_git_prompt_char_cleanstate '✓'

      set -g __fish_git_prompt_color_stagedstate green
      set -g __fish_git_prompt_color_dirtystate red
      set -g __fish_git_prompt_color_untrackedfiles magenta
      set -g __fish_git_prompt_color_cleanstate brblack

      function fish_prompt
          set_color cyan
          echo -n (prompt_pwd)

          set_color yellow
          echo -n (__fish_git_prompt " (%s)")

          set_color normal
          echo -n " ~> "
      end
    '';
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;

    history = {
      size=1000;
      save=1000;
      ignoreAllDups = true;
      share = true;
    };

    shellAliases = {
      nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nix-test = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
      nix-clean = "nix-store --gc";
      # _nis = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      # _nit = "sudo nixos-rebuild test   --flake /etc/nixos#nixos";
      # _nix = "nix-store --gc";
      nix-template = "nix flake show templates";

      ga = "git add";
      gc = "git commit";
      gp = "git push -u";
      gl = "git log";
      gs = "git status";
      vf = "nvim $(fzf)";
      ls = "eza";

      work = "cd ~/Develop/work";
      dotfiles = "cd ~/dotfiles";
      nixos-config = "cd ~/nixos-config";
      todo = "nvim ~/Documents/todo.md";
      memo = "nvim ~/Documents/memo.txt";

      # milyte
      milyte = "cd ~/Develop/work/milyte/";
      juspar = "cd ~/Develop/work/milyte/juspar/";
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

      function nix_shell_prompt() {
        if [[ -n "$IN_NIX_SHELL" ]]; then
          echo "[nix] "
        fi
      }

      setopt PROMPT_SUBST
      PROMPT='$(nix_shell_prompt) %C %# '
    '')

    ''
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
    ''
    ];
  };

  programs.tmux = {
    enable = true;
    shell = "${pkgs.fish}/bin/fish";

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
        decorations = "Full";
        startup_mode = "Windowed";
        dynamic_title = true;
        padding = {
            x = 0;
            y = 0;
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

  programs.direnv = {
    enable = true;
    nix-direnv = {
      enable = true;
    };
  };

  xdg.enable = true;

  home.sessionPath = [
    "${config.home.homeDirectory}/Develop/bin"
  ];

  programs.home-manager.enable = true;
}

