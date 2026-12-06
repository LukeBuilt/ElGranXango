{ config, pkgs, ... }:

{
  xdg.configFile."openvr/openvrpaths.vrpath".text =
    builtins.toJSON {
      version = 1;
      jsonid = "vrpathreg";
      external_drivers = null;
      config = [ "${config.xdg.dataHome}/Steam/config" ];
      log = [ "${config.xdg.dataHome}/Steam/logs" ];
      runtime = [ "${pkgs.vapor}/lib/VapoR" ];
    };

}
