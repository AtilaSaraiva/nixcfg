# This file defines overlays
{inputs, ...}: {
  # This one brings our custom packages from the 'pkgs' directory
  additions = final: _prev: import ../pkgs final.pkgs;

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: let
    smallPkg = name: "${inputs.nixpkgs-small}/pkgs/by-name/${builtins.substring 0 2 name}/${name}/package.nix";
  in {
    # irori package definitions from nixos-unstable-small (1.6.8), built against
    # our own nixpkgs so its deps (unar/gnustep, ...) stay on nixos-unstable.
    # Drop once nixos-unstable has irori >= 1.6.8.
    # doCheck off: one test (wine prefix-mode switching) fails in the build sandbox.
    irori-unwrapped = (final.callPackage (smallPkg "irori-unwrapped") {}).overrideAttrs {doCheck = false;};
    irori = final.callPackage (smallPkg "irori") {};

    # buku 5.1.1 still declares 5.1 in its python metadata, which fails the
    # nixpkgs version check. Same workaround as nixos-unstable-small.
    # Drop once it reaches nixos-unstable.
    buku = prev.buku.overrideAttrs {dontCheckPythonMetadata = true;};

    # example = prev.example.overrideAttrs (oldAttrs: rec {
    # ...
    # });
    obs-studio-wrapped = prev.wrapOBS.override { inherit (prev) obs-studio; } {
      plugins = with prev.obs-studio-plugins; [
        obs-gstreamer
        obs-pipewire-audio-capture
        obs-vaapi
        obs-vkcapture
        wlrobs
      ];
    };
    #gamescope = prev.gamescope.overrideAttrs (oldAttrs: rec {
      #version = "3.13.16";
      #src = prev.fetchFromGitHub {
        #owner = "ValveSoftware";
        #repo = "gamescope";
        #rev = "refs/tags/3.13.16";
        #fetchSubmodules = true;
        #hash = "sha256-VxZSRTqsEyEc8C2gNdRxik3Jx1NxB9ktQ3ALUFkDjo0=";
      #};
    #});
  };

  # When applied, the stable nixpkgs set (declared in the flake inputs) will
  # be accessible through 'pkgs.stable'
  stable-packages = final: _prev: {
    stable = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
