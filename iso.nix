{ config, lib, modulesPath, pkgs, ... }:

{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-graphical-gnome.nix"
    ./common
    ./optional/desktop/gnome.nix
  ];

  # silence warning
  boot.zfs.forceImportRoot = false;

  environment.systemPackages = [
    config.services.mihomo.package
    pkgs.arch-install-scripts
  ];

  isoImage.squashfsCompression = "zstd";

  networking.proxy.default = lib.mkForce null;

  programs = {
    firefox.package = lib.mkForce pkgs.firefox;
    starship.enable = lib.mkForce false;
  };

  services.displayManager.sddm.enable = lib.mkForce false;

  systemd = {
    additionalUpstreamSystemUnits = [ "systemd-time-wait-sync.service" ];
    services.systemd-time-wait-sync.wantedBy = [ "multi-user.target" ];
  };

  zramSwap.enable = true;
}
