{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kdeconnect-kde
    glib
    zed-editor
    ghostty
    ungoogled-chromium
    nautilus
    spotify
    opencode
    element-desktop
    prismlauncher
    adwsteamgtk
    gh
    vesktop
    fastfetch
    dmidecode
    obs-studio
    slimevr
    jan
    anytype
  ];
  nixpkgs.config.allowUnfree = true;
}
