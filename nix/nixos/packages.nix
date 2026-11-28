{ pkgs, inputs, ... }:
{

  nixpkgs = {
    config = {
      allowUnfree = true;

      permittedInsecurePackages = ["electron-39.8.10"];
    };
    overlays = [
      # Millennium overlay
      inputs.millennium.overlays.default

    
    ];

  };

  programs = {
    # ===================== ENABLE MILLENIUM ON STEAM ================
    steam = {
      enable = true;
      package = pkgs.millennium-steam;
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true; # caches the shell so it loads fast
    };
    kdeconnect = {
        enable = true;
    };
  };
  environment = {
    systemPackages = with pkgs; [
      # Development Tools
      git
      nixfmt
      nixfmt-tree
      dpkg
      rustdesk
      beamPackages.elixir
      
      # Version Control
      lazygit
      

      # Text Editors & IDEs
      neovim
      vscode
      zed-editor

      # System Utilities
      direnv
      wget
      tree
      stow
      unrar
      gparted
      docker
      docker-compose
      lazydocker
      protontricks
      btop
      dysk
      easyeffects

      # Terminal Utilities
      fastfetch
      kitty
      lsd
      bat
      fzf
      ripgrep
      curl
      fd
      oxker
      superfile
      posting
      ani-cli

      # Multimedia
      mpv
      cava
      ffmpeg
      kew
      #rmpc
      #obs-studio

      # Gaming
      wine
      wine64
      winetricks
      winboat
      #modrinth-app
      steam
      hydralauncher
      inputs.f69.packages.${system}.default

      # Web Browsers
      vivaldi

      # Communication
      discord
      vesktop
      telegram-desktop

      # Note Taking
      obsidian
      logseq
      chronicler

      # Download Utilities
      qbittorrent
      yt-dlp
      amule
      tdl

      # Disk Utilities
      caligula

      # Video editors
      davinci-resolve

      # 3D Editor
      blockbench

      # Mic Config
      blueyeti-linux

      # Pokemon
      pokemon-colorscripts
    ];
  };

  # Fonts
  fonts.enableDefaultPackages = true;
  fonts.packages = with pkgs; [
    jetbrains-mono
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    noto-fonts
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
    nerd-fonts.jetbrains-mono
  ];

  systemd.user.services.blueyeti-autoconfig = {
    description = "Blue Yeti Auto-Configure";
    wantedBy = [ "default.target" ];
    after = [ "sound.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.blueyeti-linux}/bin/blueyeti-cli preset silent_monitor";
    };
  };

}
