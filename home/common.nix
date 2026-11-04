{ pkgs, config, ... }:
{
  home.stateVersion = "26.05";
  programs.bash.enable = true;

  home.packages = with pkgs; [
    awscli2
    bind
    claude-code
    codex
    curl
    discord
    drawio
    eza
    fzf
    gh
    jujutsu
    just
    nixd
    nixfmt
    nixfmt-tree
    pkg-config
    wget
    yazi
    zed-editor
    thunderbird

    pass
    gnupg
  ];

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "monjara";
        email = "yaginummm@gmail.com";
      };
      init.defaultBranch = "main";
      core.editor = "nvim";
    };
  };

  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "monjara";
        email = "yaginummm@gmail.com";
      };
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
    sideloadInitLua = true;

    extraPackages = with pkgs; [
      lua5_1
      luarocks
      nodejs_22
      python3
      tree-sitter

      clojure-lsp
      css-variables-language-server
      docker-compose-language-service
      docker-language-server
      dprint
      fish-lsp
      just-lsp
      lua-language-server
      marksman
      rust-analyzer
      tailwindcss-language-server
      tombi
      vscode-langservers-extracted
      vtsls
    ];
  };

  programs.fish = {
    enable = true;

    shellAliases = {
      ga = "git add";
      gc = "git commit";
      gp = "git push -u";
      gl = "git log";
      gs = "git status";
      vf = "nvim $(fzf)";
      vif = "nvim $(fzf)";
      ls = "eza";
      vit = "nvim $(nikki)";
      tig = "nvim -c Neogit";
      finder = "yazi";
    };

    interactiveShellInit = ''
      set -U fish_greeting ""
      fish_add_path $HOME/Develop/bin
      set -Ux RIPGREP_CONFIG_PATH $HOME/.config/ripgrep/ripgreprc
      set -Ux PASSWORD_STORE_DIR $HOME/.local/share/ppp-dev-sss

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

          if set -q NVIM
            set_color magenta
            echo -n " [NVIM]"
          end

          set_color normal
          echo -n " ~> "
      end
    '';
  };

  programs.tmux = {
    enable = true;
    shell = "${pkgs.fish}/bin/fish";
    mouse = true;
    keyMode = "vi";
    escapeTime = 10;
    focusEvents = true;
    plugins = with pkgs.tmuxPlugins; [
      {
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor "mocha"
        '';
      }
    ];

    extraConfig = ''
      set -g default-terminal "screen-256color"
      set -g status-position "top"
      set -sa terminal-overrides ",*:Tc"

      bind-key -T copy-mode-vi v send-keys -X begin-selection
      bind-key -T copy-mode-vi y send -X copy-pipe-and-cancel \
        "command -v wl-copy >/dev/null 2>&1 && wl-copy || xclip -selection clipboard"
      bind-key -T copy-mode-vi Enter send -X copy-pipe-and-cancel \
        "command -v wl-copy >/dev/null 2>&1 && wl-copy || xclip -selection clipboard"
    '';
  };

  programs.alacritty = {
    enable = true;

    theme = "catppuccin_mocha";

    settings = {
      terminal = {
        shell = {
          program = "${pkgs.fish}/bin/fish";
        };
      };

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
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "JetBrainsMono Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "JetBrainsMono Nerd Font";
          style = "Italic";
        };
      };

    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv = {
      enable = true;
    };
  };

  programs.ripgrep = {
    enable = true;
    arguments = [
      "--hidden"
      "--glob=!.git"
    ];
  };

  xdg.enable = true;

  home.sessionPath = [
    "${config.home.homeDirectory}/Develop/bin"
  ];

  # 間違っている？
  # home.sessionVariables = {
  #   RIPGREP_CONFIG_PATH = "${config.home.homeDirectory}/.config/ripgrep/ripgreprc";
  # };

  programs.home-manager.enable = true;
}
