{ config, pkgs, ... }:
{
  home.username = "martin";
  home.homeDirectory = "/home/martin";

  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  nixpkgs.config.allowUnfree = true;

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    # --- Bureautique ---
    collabora-desktop
    pandoc

    # --- Navigation & Communication ---
    google-chrome
    thunderbird
    signal-desktop

    # --- Multimédia ---
    vlc
    ffmpeg
    frame
    media-downloader

    # --- Sécurité & mots de passe ---
    bitwarden-desktop
    authenticator

    # --- Outils système ---
    fastfetch
    fetch
    wl-clipboard
    smile

    # --- Conteneurs ---
    podman-compose

    # --- Développement : langages & runtime ---
    nodejs
    cargo
    rustc
    docker-language-server
    docker-compose-language-service

    # --- Développement : LSP & debuggers ---
    rust-analyzer
    lldb
    nil
    nixd
    marksman
    typescript-language-server
    intelephense

    # --- Bases de données ---
    dbeaver-bin
    pgcli
  ];

  programs.fish = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
    theme = "base16_default";
    };
  };

  programs.direnv = {
    enable = true;
    
    # Intégration optimisée pour Nix (met en cache les environnements pour que ce soit instantané)
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
  
    # Configurations natives de Git
    settings = {
      user = {
        name = "Martin Hamel";
        email = "martin@ma4s.org";
      };
      init = {
        defaultBranch = "main"; # Fini "master" par défaut
      };
    defaultEditor = true;
    settings = {
      theme = "base16_transparent";
    };
  };

  programs.direnv = {
    enable = true;
    
    # Intégration optimisée pour Nix (met en cache les environnements pour que ce soit instantané)
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
  
    # Configurations natives de Git
    settings = {
      user = {
        name = "Martin Hamel";
        email = "martin@ma4s.org";
      };
      init = {
        defaultBranch = "main"; # Fini "master" par défaut
      };
    };
  };

  programs.jujutsu = {
    enable = true;
    
    settings = {
      user = {
        name = "Martin Hamel";
        email = "martin@ma4s.org"; # N'oublie pas de mettre ton vrai mail !
      };
      
      ui = {
        # Définit Helix comme l'éditeur par défaut pour Jujutsu
        editor = "hx";
      };
    };
  };

  # Service utilisateur pour synchroniser le presse-papiers sous Wayland
  systemd.user.services.wl-clipboard-sync = {
    Unit = {
      Description = "Synchronisation de la sélection Wayland vers le presse-papiers standard";
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      # On utilise les chemins absolus fournis par pkgs
      ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste -p --watch ${pkgs.wl-clipboard}/bin/wl-copy";
      Restart = "always";
      RestartSec = "3";
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  programs.opencode.enable = true;
  programs.home-manager.enable = true;

  gtk = {
    enable = true;
    gtk3.extraConfig = {
      gtk-decoration-layout = "menu:minimize,maximize,close";
    };
  };

  home.sessionVariables = {
    EDITOR = "hx";
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
  };

  # 1. Le Garbage Collector (Nettoyage automatique)
  # Supprime les vieilles configurations de ton utilisateur vieilles de plus de 7 jours
  nix.gc = {
    automatic = true;
    persistent = true;
    dates = "daily";
    options = "--delete-older-than 7d";
  };

  # 2. Les mises à jour automatiques (Auto-Upgrade)
  # Home Manager va télécharger la dernière version du channel et s'appliquer tout seul
  services.home-manager.autoUpgrade = {
    enable = true;
    frequency = "daily"; # Tu peux mettre "daily" si tu préfères
  };
}
