{ pkgs, ... }:

{
  imports = [
    ./modules/development.nix
    ./modules/tools.nix
    ./modules/neovim.nix
    ./modules/zed.nix
    ./modules/desktop.nix
    ./modules/shell.nix
    ./modules/ssh.nix
  ];
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
  };
  home = {
    username = "javier";
    homeDirectory = "/home/javier";
    stateVersion = "26.05";

    packages = with pkgs; [
      gh
      kdePackages.kate
      thunderbird
      libreoffice
      vlc
      qbittorrent
      ((_86box.override { unfreeEnableRoms = true; }).overrideAttrs (previous: {
        # Nixpkgs 26.11 has a mismatched hash for the 86Box 6.0 ROM tag.
        passthru = previous.passthru // {
          roms = fetchFromGitHub {
            owner = "86Box";
            repo = "roms";
            rev = "0a85d91a6c8abbbb675140b4ba8d5f12cc096a53";
            hash = "sha256-yXo7Rjpzgdfe8p9yyw97YhDW+wkhjL3yPk0fUy8Vx6I=";
          };
        };
      }))
    ];
  };

  programs = {
    home-manager.enable = true;

    bash = {
      enable = true;
      enableCompletion = true;
    };

    gpg.enable = true;

    git = {
      enable = true;

      signing = {
        key = "D85178CF97840B3927A80750FC7EE837A78AC7BD";
        format = "openpgp";
        signByDefault = true;
      };

      settings = {
        core.editor = "nvim";
        push.autoSetupRemote = true;
        user = {
          name = "Javier Poremski";
          email = "javier@poremski.se";
        };

        init.defaultBranch = "master";
      };
    };
  };

  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    enableFishIntegration = true;
    sshKeys = [ "7A4F2E1CAF436D00CC46DE5B022FACD79B10C33A" ];
    pinentry.package = pkgs.pinentry-qt;
  };

}
