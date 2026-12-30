{pkgs, ...}: let
  keys = import ../../keys.nix;
in {
  users = {
    defaultUserShell = pkgs.zsh;
    users = {};
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password";
    };
  };
}
