{ pkgs, ... }:
{
  services = {
    udev.packages = with pkgs; [ blueyeti-linux ];
  };
}
