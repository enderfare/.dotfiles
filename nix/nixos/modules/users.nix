{ pkgs, ... }:
{
  users = {
    defaultUserShell = pkgs.zsh;
    users = {
      beta = {
        isNormalUser = true;
        description = "beta";
        extraGroups = [
          "networkmanager"
          "wheel"
          "input"
          "aria2"
          "docker"
        ];
        packages = with pkgs; [
        ];
        shell = pkgs.zsh;
      };
      tere = {
        isNormalUser = true;
        description = "tere";
        extraGroups = [
          "networkmanager"
          "wheel"
          "input"
          "aria2"
        ];
        packages = with pkgs; [
          vivaldi
        ];
        shell = pkgs.zsh;
      };

    };
    groups = {
      docker = {
        name = "docker";
      };
      mpd = {
        name = "mpd";
      };
    };
  };
}
