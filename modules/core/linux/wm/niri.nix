{
  pkgs,
  lib,
  ...
}:
{
  programs.niri.enable = true;

  services = {
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --asterisks --cmd niri-session";
          user = "greeter";
        };
      };
    };

    # Disabled to avoid clashing with programs.ssh.startAgent.
    gnome.gcr-ssh-agent.enable = lib.mkForce false;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Environment variables
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    _JAVA_AWT_WM_NONREPARENTING = "1";
  };

  environment.systemPackages = [
    pkgs.xwayland
    pkgs.xwayland-satellite
  ];

  security.polkit.enable = true;
}
