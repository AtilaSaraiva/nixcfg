# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
pkgs: rec {
  # example = pkgs.callPackage ./example { };
  amdgpu-fan = pkgs.callPackage ./amdgpu-fan { };
  curseforge = pkgs.callPackage ./curseforge { };
  i3empty = pkgs.callPackage ./i3empty { };
  madagascar = pkgs.callPackage ./madagascar { };
  nixosbuild = pkgs.callPackage ./nixosbuild { };
  vl = pkgs.callPackage ./scripts { scriptName = "vl"; };
  vg = pkgs.callPackage ./scripts { scriptName = "vg"; };
  fl = pkgs.callPackage ./scripts { scriptName = "fl"; };

  finances = pkgs.callPackage ./scripts {
    scriptName = "finances";
    substitutions = {
    };
  };
  balance = pkgs.callPackage ./scripts {
    scriptName = "balance";
    substitutions = {
    };
  };
  snippetPicker = pkgs.callPackage ./scripts {
    scriptName = "snippetPicker";
    substitutions = {
      "$(which fzf)" = "${pkgs.fzf}/bin/fzf";
      "$(which grep)" = "${pkgs.gnugrep}/bin/grep";
      "$(which notify-send)" = "${pkgs.libnotify}/bin/notify-send";
      "$(which echo)" = "${pkgs.coreutils}/bin/echo";
      "$(which wl-copy)" = "${pkgs.wl-clipboard}/bin/wl-copy";
      "$(which basename)" = "${pkgs.coreutils}/bin/basename";
      "$(which cut)" = "${pkgs.coreutils}/bin/cut";
    };
  };
  replaceSymlinks = pkgs.callPackage ./scripts {
    scriptName = "replaceSymlinks";
    substitutions = {
      "$(which trash)" = "${pkgs.trash-cli}/bin/trash";
    };
  };
  latexit = pkgs.callPackage ./scripts {
    scriptName = "latexit";
    substitutions = {
      "$(which pdflatex)" = "${pkgs.texliveFull}/bin/pdflatex";
      "$(which pdfcrop)" = "${pkgs.texliveFull}/bin/pdfcrop";
    };
  };
  center = pkgs.callPackage ./scripts {
    scriptName = "center";
    substitutions = {
      "$(which kitty)" = "${pkgs.kitty}/bin/kitty";
    };
  };
  rgf = pkgs.callPackage ./scripts {
    scriptName = "rgf";
    substitutions = {
      "$(which rg)" = "${pkgs.ripgrep}/bin/rg";
      "$(which bat)" = "${pkgs.bat}/bin/bat";
    };
  };
  multissh = pkgs.callPackage ./scripts {
    scriptName = "multissh";
    substitutions = {
      "tmux" = "${pkgs.tmux}/bin/tmux";
    };
  };
  rgff = pkgs.callPackage ./scripts {
    scriptName = "rgff";
    substitutions = {
      "rgf" = "${rgf}/bin/rgf";
    };
  };
  spectrogram = pkgs.callPackage ./scripts {
    scriptName = "spectrogram";
    substitutions = {
      "sox" = "${pkgs.sox}/bin/sox";
    };
  };
  sway-display-swap = pkgs.callPackage ./scripts { scriptName = "sway-display-swap.sh"; };
  toggleFreesync = pkgs.callPackage ./scripts { scriptName = "toggleFreesync"; };
  hm-portable = pkgs.callPackage ./scripts { scriptName = "hm-portable"; };

  #aftergameopen = pkgs.callPackage ./scripts { scriptName = "aftergameopen"; };
  #animatedWallpaper = pkgs.callPackage ./scripts { scriptName = "animatedWallpaper"; };
  #bookmarkadd = pkgs.callPackage ./scripts { scriptName = "bookmarkadd"; };
  #energyPlan = pkgs.callPackage ./scripts { scriptName = "energyPlan"; };
  #i3empty = pkgs.callPackage ./scripts { scriptName = "i3empty.py"; };
  #kill4game = pkgs.callPackage ./scripts { scriptName = "kill4game"; };
  #oguriWallpaper = pkgs.callPackage ./scripts { scriptName = "oguriWallpaper"; };
  #pmenu_g = pkgs.callPackage ./scripts { scriptName = "pmenu_g"; };
  #portSwitch = pkgs.callPackage ./scripts { scriptName = "portSwitch"; };
  #remote = pkgs.callPackage ./scripts { scriptName = "remote"; };
  #bigsteam = pkgs.callPackage ./scripts { scriptName = "bigsteam"; };
}
