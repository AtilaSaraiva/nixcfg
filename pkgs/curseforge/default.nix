{ lib, appimageTools, fetchurl }:

let
  pname = "curseforge";
  version = "1.328.0-43478";

  # Upstream only publishes an unversioned "latest" URL, so this hash breaks
  # whenever Overwolf ships a new release. To update:
  #   nix-prefetch-url https://curseforge.overwolf.com/downloads/curseforge-latest-linux.AppImage
  # then bump `version` (see X-AppImage-Version in the extracted .desktop).
  src = fetchurl {
    url = "https://curseforge.overwolf.com/downloads/curseforge-latest-linux.AppImage";
    sha256 = "0k732y9mzamizarmvlz7367msh3g194gphm1p4jrxswqg6ybj89r";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/curseforge.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/curseforge.desktop \
      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=curseforge %U'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';

  extraPkgs = pkgs: [ pkgs.libsecret ];

  meta = {
    description = "CurseForge mod manager app";
    homepage = "https://www.curseforge.com/download/app";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "curseforge";
  };
}
