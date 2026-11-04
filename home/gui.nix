{ pkgs, ... }:
{
  home.packages = with pkgs; [
    dbeaver-bin
    google-chrome
    slack
    vscode
    discord
  ];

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

}
