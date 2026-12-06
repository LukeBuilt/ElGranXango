{ config, pkgs, ... }:
  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];

    config.niri = {
      default = [ "gnome" "gtk" ];

      # Use GTK's file picker, so Nautilus isn't required for this.
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];

      # Use GNOME's screencast portal.
      "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
    };
  };
}
