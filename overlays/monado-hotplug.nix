final: prev: {
  monado-hotplug = prev.monado.overrideAttrs (old: {
    pname = "monado-hotplug";
    version = "hotplug";

    src = final.fetchFromGitHub {
      owner = "Eidenz";
      repo = "Monado";
      rev = "1ee366b8c405e82fa7930d4f8140b1d4add84864";
      hash = "sha256-72nVrMW3OdNFwsiIOhuYzpNJYPB1XkTYHmUaX/hOoPE=";
    };

    cmakeFlags = (old.cmakeFlags or []) ++ [
      "-DXRT_BUILD_DRIVER_STEAMVR_LIGHTHOUSE=ON"
      "-DXRT_BUILD_DRIVER_SURVIVE=OFF"
      "-DXRT_BUILD_DRIVER_UDCAP=ON"
      "-DXRT_FEATURE_GESTURE_DETECTOR=OFF"
    ];
  });
}
