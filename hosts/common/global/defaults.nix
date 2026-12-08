{ inputs, outputs, pkgs, lib, ... }:

{
  nixpkgs = {
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.stable-packages

      # You can also add overlays exported from other flakes:
      inputs.gog2steam.overlays.default
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
      permittedInsecurePackages = [
        "aspnetcore-runtime-6.0.36"
        "aspnetcore-runtime-wrapped-6.0.36"
        "dotnet-sdk-6.0.428"
        "dotnet-sdk-wrapped-6.0.428"
        "qtwebengine-5.15.19"
      ];
    };
  };

  hardware = {
    graphics = {
      enable = true;
    };
  };

  services.dbus.enable = true;

  # this enables mounting phones through USB MTP
  services.gvfs.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 3;
  boot.loader.systemd-boot.memtest86.enable = true;
  boot.loader.grub.useOSProber = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };

  fonts = {
    enableDefaultPackages = true; # Those fonts you expect every distro to have.
    packages = with pkgs; [
      borg-sans-mono
      cantarell-fonts
      fira
      fira-code
      fira-code-symbols
      font-awesome_4
      font-awesome_5
      noto-fonts
      noto-fonts-cjk-sans
      open-fonts
      roboto
      ubuntu-classic
    ];
    fontconfig = {
      cache32Bit = true;
      defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Roboto" ];
        monospace = [ "Fira Code" ];
      };
    };
  };


  programs.zsh.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # This setups a SSH server. Very important if you're setting up a headless system.
  # Feel free to remove if you don't need it.
  services.openssh = {
    enable = true;
    openFirewall = false;
    settings = {
      # Opinionated: forbid root login through SSH.
      PermitRootLogin = "no";
      X11Forwarding = false;
      LoginGraceTime = 10;
      AllowStreamLocalForwarding = false;
      AuthenticationMethods = "publickey";
      # Opinionated: use keys only.
      # Remove if you want to SSH using passwords
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  systemd.oomd.enable = true;

  services.udisks2.enable = true;

  security.sudo.extraConfig = ''
    Defaults passwd_timeout=0
  '';

  programs.nix-ld = {
    enable = lib.mkDefault true;
    libraries = with pkgs; [
      hwloc
    ];
  };


  security.pam.loginLimits = [
    { domain = "*"; item = "memlock"; type = "hard"; value = "unlimited"; }
    { domain = "*"; item = "memlock"; type = "soft"; value = "unlimited"; }
    # giving realtime priority for any program ran by users
    { domain = "@users"; item = "rtprio"; type = "-"; value = 1; }
  ];

  boot.kernel.sysctl = {
    "abi.vsyscall32" = 0;
    "vm.swappiness"  = 3;
    "kernel.sysrq"   = 1;
    "vm.vfs_cache_pressure" = 50;
  };

  systemd.coredump.enable = true;
  # systemd.tpm2.enable=false only drops tpm2.target from the unit set; it does
  # not stop systemd-tpm2-generator, which still pulls tpm2.target (and with it
  # dev-tpm0.device / dev-tpmrm0.device) into sysinit.target whenever the
  # firmware advertises a TPM2 that the kernel never exposes -> ~90s boot stall.
  # systemd.tpm2_wait=0 tells the generator not to insert that wait.
  # See systemd-tpm2-generator(8).
  systemd.tpm2.enable = false;
  boot.kernelParams = [ "systemd.tpm2_wait=0" ];

  environment.systemPackages = with pkgs; [
    xdg-utils
  ];

  system.autoUpgrade = {
    enable = lib.mkDefault true;
    flake = "github:AtilaSaraiva/nixcfg";
    persistent = true;
    operation = lib.mkDefault "boot";
    dates = lib.mkDefault "daily";
  };

  services.upower.enable = true;

  powerManagement.cpuFreqGovernor = lib.mkDefault "performance";

  services.fwupd.enable = true;

  security.tpm2.enable = false;
}
