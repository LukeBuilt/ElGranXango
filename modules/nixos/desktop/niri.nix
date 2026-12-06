{ config, pkgs, ... }:

{
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ "luke" ];
    settings = {
      cursor = {
        theme = "Vimix-cursors";
        size = 24;
        path = pkgs.vimix-cursors;
      };
    };
  };
  # Provides the Secret portal used by some applications.
  services.gnome.gnome-keyring.enable = true;
  programs.niri.enable = true;

  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
