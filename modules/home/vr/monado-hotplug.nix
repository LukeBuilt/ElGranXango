{ config, pkgs, ... }:

{

  xdg.configFile."openxr/1/active_runtime.json".source =
     "${pkgs.monado-hotplug}/share/openxr/1/openxr_monado.json";

  xdg.configFile."openvr/openvrpaths.vrpath".force = true;
  xdg.configFile."openxr/1/active_runtime.json".force = true;


}
