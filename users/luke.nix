{ ... }:

let
  username = "luke";
  fullName = "Luke Finkbeiner";
in
{
  users.users.${username} = {
    isNormalUser = true;
    description = fullName;
    extraGroups = [ "wheel" "networkmanager" "adbusers" "dialout" ];
  };

  home-manager.users.${username} = {
    imports = [
      ../modules/home/niri.nix
      ../modules/home/udiskie.nix
      ../modules/home/noctalia.nix
      ../modules/home/pkgslazy.nix
      ../modules/home/vr/vapor.nix
      ../modules/home/vr/monado-hotplug.nix
    ];

    home.username = username;
    home.homeDirectory = "/home/${username}";
    home.stateVersion = "25.11";
  };
}
