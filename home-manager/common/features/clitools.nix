{pkgs, ...}:

{
  home.packages = with pkgs; [
    nmap
    htop
    clinfo
    wget
    sshfs
    udiskie
    ripgrep
    iotop
    distrobox
    ouch
    unzip
    p7zip
    duf
    feh
    zathura
    nixosbuild
    git-remote-gcrypt
    git-annex
    mount-zip
    fuse-archive
    spectrogram
    mediainfo
    mktorrent
    gdu
    octave # for calculating stuff
    ghostscript_headless

    replaceSymlinks
    snippetPicker
    balance
    hm-portable
  ];
}
