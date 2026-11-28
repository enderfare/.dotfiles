{ pkgs-stable, pkgs, ... }:
{
  #virtualbox conf
  #virtualisation.virtualbox.host.enable = true;
  #virtualisation.virtualbox.guest.enable = true;
  #virtualisation.virtualbox.guest.dragAndDrop = true;
  #users.extraGroups.vboxusers.members = [ "beta" ];
  #virtualisation.virtualbox.host.enableHardening = false;
  #virtualisation.virtualbox.host.enableExtensionPack = true;

  virtualisation.waydroid.enable = true;
  # Newer kernel versions may need
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

  # Enable clipboard sharing
  environment.systemPackages = [ pkgs.wl-clipboard ];

}
