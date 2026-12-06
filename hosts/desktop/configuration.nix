{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../users/default.nix
      inputs.ilya-fedin.nixosModules.qt6ct
      inputs.noctalia-greeter.nixosModules.default
      inputs.umbriel.nixosModules.default
      # Import modularized desktop configuration
      ../../modules/nixos/desktop/boot.nix
      ../../modules/nixos/desktop/hardware.nix
      ../../modules/nixos/desktop/services.nix
      ../../modules/nixos/desktop/multimedia.nix
      ../../modules/nixos/desktop/windowing.nix
      ../../modules/nixos/desktop/system.nix
      ../../modules/nixos/vr/monado.nix
    ];
  nixpkgs.overlays = [
    (import ../../overlays/monado-hotplug.nix)
  ];
}
