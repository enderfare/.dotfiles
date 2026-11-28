{ pkgs, ... }:
{
  # Bootloader.
  boot = {
    # Use latest kernel.
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      systemd-boot.enable = false;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot/";
      };
      grub = {
        extraEntriesBeforeNixOS = false;
        enable = true;
        useOSProber = false;
        device = "nodev";
        efiSupport = true;
        extraEntries = ''

          menuentry "Reboot" --class kali {
          reboot
          }
          menuentry "Shutdown" --class kali {
          halt
          }
          menuentry 'Advanced UEFI Firmware Settings' --class efi --class uefi {
              insmod fat
              insmod chain
              chainloader @bootRoot@/EFI/Boot/Bootx64.efi
            }
        '';
        minegrub-world-sel = {
          enable = true;
          customIcons = [ ];
        };
      };
    };
  };
}
