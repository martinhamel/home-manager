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
    thunderbird
    wl-clipboard

    rust-analyzer
    cargo
    rustc
    lldb
    nil
    nixd
    marksman
    typescript-language-server
    intelephense

    goose-cli

    podman-compose

    signal-desktop
    zoom-us
    fastfetch
    authenticator

    dbeaver-bin
    pgcli
        
    media-downloader
    
    gnomeExtensions.night-theme-switcher
    gnomeExtensions.appindicator
  ];

  programs.fish = {
    enable = true;
    
    # Ce code s'exécute au lancement d'un terminal interactif
    interactiveShellInit = ''
      # On vérifie qu'on n'est pas *déjà* dans une session Zellij pour éviter une boucle infinie
      if not set -q ZELLIJ
        # "exec" remplace le processus Fish par Zellij. 
        # Si tu fermes Zellij, ton terminal se fermera proprement.
        exec zellij 
      end
    '';
  };

  programs.zellij = {
    enable = true;
    settings = {
      copy_clipboard = "system";
      copy_command = "wl-copy";
      show_statup_tips = false;
    };
  };

  programs.helix = {
    enable = true;
    
    # Définit Helix comme l'éditeur par défaut du système (pour git, etc.)
    defaultEditor = true; 
    
    settings = {
      theme = "adwaita-dark";
    };
  };

  programs.jujutsu = {
    enable = true;
    
    settings = {
      user = {
        name = "Martin";
        email = "martin@ma4s.org"; # N'oublie pas de mettre ton vrai mail !
      };
      
      ui = {
        # Définit Helix comme l'éditeur par défaut pour Jujutsu
        editor = "hx";
      };
    };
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

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
  };

  programs.direnv = {
    enable = true;
    
    # Intégration optimisée pour Nix (met en cache les environnements pour que ce soit instantané)
    nix-direnv.enable = true;
  };

  home.sessionVariables = {
    EDITOR = "hx";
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

  services.ollama.enable = true;

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
