{ pkgs, ... }:

{
  imports = [
    ./audacity.nix
    ./java
    ./gimp.nix
    ./keepassxc.nix
    ./libreoffice.nix
    ./syncthing.nix
    ./telegram.nix
    ./vscode.nix
  ];
  
  environment.systemPackages = with pkgs; [
    # large optional dependencies of GUI applications
    texliveFull
  ];
}