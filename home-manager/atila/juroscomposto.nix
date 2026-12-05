# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # You can import other home-manager modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/home-manager):
    # outputs.homeManagerModules.example
    outputs.homeManagerModules.bukusync

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    # You can also split up your configuration and import pieces of it here:
    ../common/features/nvim
    ../common/features/julia
    ../common/features/madagascar
    ../common/features/jupyter
    ../common/features/ssh
    ../common/features/git
    ../common/features/waybar
    ../common/features/kitty
    ../common/features/mpv
    ../common/features/zathura
    ../common/features/qutebrowser
    ../common/features/sirula
    ../common/features/xournalpp
    ../common/features/inkscape
    ../common/features/homebank
    ../common/features/tmux
    ../common/features/opencode
    ../common/features/vifm
    ../common/features/yazi
    ../common/features/sway
    ../common/features/wayvnc
    ../common/features/lf
    ../common/features/zsh
    ../common/features/feh.nix
    ../common/features/wolframEngine.nix
    ../common/features/devtools.nix
    ../common/features/clitools.nix
    ../common/features/nixtools.nix
    ../common/features/nix.nix
    ../common/features/flatpak.nix
    ../common/features/apps.nix
    ../common/features/defaults.nix
  ];

  displays = [
    {
      name = "DP-1";
      position = "0,0";
      adaptive_sync = "off";
      mode = "2560x1440@144.000Hz";
    }
    {
      name = "HDMI-A-1";
      disable = "";
      position = "2560,0";
      mode = "3840x2160@60.000Hz";
    }
    {
      name = "HEADLESS-1";
      mode = "3840x2160@60.000Hz";
      disable = "";
    }
  ];

  keyboard = {
    xkb_layout = "us";
    xkb_variant = "altgr-intl";
    xkb_options = "caps:swapescape";
  };

  services.bukusync.enable = true;

  zshmarks = ''
    $HOME/Files/storage/downloads|dw
    $HOME/Files/storage/|st
  '';

  services.flatpak.packages = [
    "com.heroicgameslauncher.hgl"
    "com.usebottles.bottles"
    "com.fightcade.Fightcade"
    "io.mrarm.mcpelauncher"
  ];


  home.packages = [
    (lib.hiPrio pkgs.stable.mathematica)
    pkgs.curseforge
  ];

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "21.05";
}
