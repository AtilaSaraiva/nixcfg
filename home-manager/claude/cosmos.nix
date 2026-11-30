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

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    # You can also split up your configuration and import pieces of it here:
    ../common/features/nvim
    ../common/features/julia
    ../common/features/madagascar
    ../common/features/jupyter
    ../common/features/ssh
    ../common/features/git
    ../common/features/zathura
    ../common/features/tmux
    ../common/features/opencode
    ../common/features/vifm
    ../common/features/yazi
    ../common/features/lf
    ../common/features/zsh
    ../common/features/wolframEngine.nix
    ../common/features/sirula
    ../common/features/feh.nix
    ../common/features/devtools.nix
    ../common/features/clitools.nix
    ../common/features/nixtools.nix
    ../common/features/defaults.nix
  ];

  home = {
    username = "atila1";
    homeDirectory = "/home/atila1";
  };

  folders = {
    repos = "Files/repos";
    projects = "Files/projects";
    nixcfg = "Files/nixcfg";
  };

  # The default Nix profile on cosmos is owned by `atila`, which trips
  # oh-my-zsh's compaudit for this user. Must run before oh-my-zsh is sourced.
  programs.zsh.initContent = lib.mkBefore ''
    ZSH_DISABLE_COMPFIX=true
  '';

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "23.11";
}
