{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    fira
    fira-code
    noto-fonts-cjk-sans
  ];
  fonts.fontconfig.enable = true;
  programs.wezterm = {
    enable = true;
    package = config.lib.nixGL.wrap pkgs.wezterm;
    extraConfig = builtins.readFile ./wezterm.lua;
  };
}
