{
  config,
  pkgs,
  ...
}:
{
  virtualisation = {
    docker.rootless = {
      enable = true;
      setSocketVariable = true;
    };

    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
        vhostUserPackages = [ pkgs.virtiofsd ];
      };
    };
  };

  environment.systemPackages = with pkgs; [
    gnome-boxes
  ];

  users.extraGroups.libvirtd.members = [ config.machine.username ];

}
