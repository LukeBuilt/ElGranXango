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
  qt.enable = true;
  qt.platformTheme = "qt5ct";
  programs.gnome-disks.enable = true;

  services.flatpak.enable = true;

  services.udev.packages = [ pkgs.slimevr ];

  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
