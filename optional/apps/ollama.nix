{ pkgs, ... }:

{
  ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
  };
}