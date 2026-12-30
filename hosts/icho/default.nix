{pkgs, ...}: let
  keys = import ../keys.nix;
in {
  imports = [
    ./hardware.nix
    ./networking.nix
    ./modules/mpc-bot.nix
    ./modules/mariadb.nix
    ./modules/postgresql.nix
  ];

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = false;
    };

    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;
  };

  networking.hostName = "icho";

  i18n.defaultLocale = "C.UTF-8";

  users.users.tvrz = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [keys.tvrz];
  };

  programs.zsh.enable = true;

  programs.zsh.ohMyZsh = {
    theme = "clean";
    preLoaded = ''
      [[ $USER == tvrz ]] && ZSH_THEME="bira"
    '';
  };

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = false;
    };
  };

  services.qemuGuest.enable = true;
  services.fstrim.enable = true;
  services.iperf3 = {
    enable = true;
    openFirewall = true;
  };

  system.stateVersion = "26.11";
}
