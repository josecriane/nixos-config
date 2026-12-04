{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = [
    (pkgs.brave.override {
      commandLineArgs = lib.optionalString (
        config.machine.gpuVendor == "nvidia"
      ) "--disable-gpu-memory-buffer-video-frames";
    })
  ];

  programs.firefox = {
    enable = true;
    profiles.default = {
      extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
        bitwarden
      ];
    };
  };

  stylix.targets.firefox = {
    enable = true;
    profileNames = [ "default" ];
  };
}
