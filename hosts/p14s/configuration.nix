# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, lib, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "p14s"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Tokyo";
  time.hardwareClockInLocalTime = true;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "ja_JP.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "ja_JP.UTF-8";
      LC_IDENTIFICATION = "ja_JP.UTF-8";
      LC_MEASUREMENT = "ja_JP.UTF-8";
      LC_MONETARY = "ja_JP.UTF-8";
      LC_NAME = "ja_JP.UTF-8";
      LC_NUMERIC = "ja_JP.UTF-8";
      LC_PAPER = "ja_JP.UTF-8";
      LC_TELEPHONE = "ja_JP.UTF-8";
      LC_TIME = "ja_JP.UTF-8";
    };
    inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        addons = with pkgs; [
          fcitx5-mozc
          fcitx5-gtk
        ];
      };
    };
  };

  environment.sessionVariables.GTK_IM_MODULE = "fcitx";
  environment.sessionVariables.QT_IM_MODULE = "fcitx";
  environment.sessionVariables.XMODIFIERS = "@im=fcitx";

  fonts = {
    # fontconfig を有効化（GUI/CLI問わずフォント解決に必要）
    fontconfig.enable = true;

    # 追加で入れるフォント
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji

      ipaexfont
      source-han-sans
      source-han-serif
    ];

    # フォントのデフォルト割り当て（任意だけど効果大）
    fontconfig.defaultFonts = {
      sansSerif = [
        "Noto Sans CJK JP"
        "Source Han Sans JP"
        "IPAGothic"
      ];
      serif = [
        "Noto Serif CJK JP"
        "Source Han Serif JP"
        "IPAMincho"
      ];
      monospace = [
        "Noto Sans Mono CJK JP"
        "Noto Sans CJK JP"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  #   enable = true;
  #   xkb = {
  #     layout = "jp";
  #     variant = "";
  #   };
  # };
  services.xserver.xkb = {
    layout = "jp";
    variant = "";
    options = "ctrl:nocaps,terminate:ctrl_alt_bksp";
  };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  programs.fish.enable = true;

  users.defaultUserShell = pkgs.fish;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.ya = {
    isNormalUser = true;
    description = "ya";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    shell = pkgs.fish;
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    git
    wget
    curl
    vim
    wev
    unzip
    gnumake
    nerd-fonts.zed-mono
    nerd-fonts.jetbrains-mono
  ];
  environment.variables.EDITOR = "vim";

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # services.keyd = false;
  # services.keyd = {
  #   enable = true;
  #   keyboards.default = {
  #     ids = [ "*" ];
  #     settings = {
  #       main = {
  #         # ↓ libinputで見えたキー名に合わせてどちらか使う
  #         # eisu = "leftcontrol";
  #         capslock = "leftcontrol";
  #       };
  #     };
  #   };
  # };

  console.useXkbConfig = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  programs.dconf.enable = true;

  programs.dconf.profiles.user.databases = [
    {
      settings = {
        "org/gnome/desktop/peripherals/keyboard" = {
          repeat = true;
          delay = lib.gvariant.mkUint32 200;
          repeat-interval = lib.gvariant.mkUint32 20;
        };
        "org/gnome/desktop/interface" = {
          gtk-enable-primary-paste = false;
        };
        "org/gnome/desktop/peripherals/mouse" = {
          accel-profile = "flat";
          speed = 1.0;
        };
        "org/gnome/desktop/peripherals/touchpad" = {
          send-events = "disabled";
        };
        "org/gnome/desktop/input-sources" = {
          xkb-options = [
            "ctrl:nocaps"
            "terminate:ctrl_alt_bksp"
          ];
        };
        "org/gnome/desktop/wm/keybindings" = {
          move-to-monitor-left = [
            "<Alt><Shift>Left"
          ];
          move-to-monitor-right = [
            "<Alt><Shift>Right"
          ];
        };
      };
    }
  ];

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
  };

  virtualisation.docker = {
    enable = true;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "slack"
      "google-chrome"
      "vscode"
      "claude-code"
      "discord"
      "discord-unwrapped"
    ];
}
