{ config, pkgs, ... }:

{

  # VR Bigscreen Beyond Stuff
  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraProfile = ''
        # Allows Monado/WiVRn to be used
        export PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1
        # Fixes timezones on VRChat
        unset TZ
      '';
    };
  };
  system.activationScripts.steamvrCapabilities = {
    text = ''
      STEAMVR="${"/home/luke"}/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher"

      if [ -x "$STEAMVR" ]; then
        ${pkgs.libcap}/bin/setcap cap_sys_nice+ep "$STEAMVR"
      fi
    '';
  };
}
