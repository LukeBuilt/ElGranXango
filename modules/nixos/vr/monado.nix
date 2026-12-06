{ config, pkgs, ... }: {
  services.monado = {
    enable = true;
    defaultRuntime = true;
    package = pkgs.monado-hotplug;
  };
  systemd.user.services.monado.environment = {
    #XRT_DEBUG_GUI= "1";
    STEAMVR_LH_ENABLE = "1";
    XRT_COMPOSITOR_COMPUTE = "1";
    XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT = "1";
    # Force games to use default openxr runtime
    #PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = "1";
    #IPC_EXIT_WHEN_IDLE = "1";
  };

  environment.systemPackages = with pkgs; [
     #wayvr
  ];

}
