{ lib, stdenvNoCC, pkgs,
  pkgs-bambi-lockscreen, ... }:

let
  runtimeDeps = [
    pkgs-bambi-lockscreen
    pkgs.hypridle
    pkgs.brightnessctl
    pkgs.hyprland-guiutils
    pkgs.libnotify
    pkgs.bash
    pkgs.gawk
    pkgs.procps
    pkgs.hyprlock
    pkgs.hyprland
  ];
in

stdenvNoCC.mkDerivation {
  pname = "hypridle";
  version = "1.0";

  src = ./src;

  #dontUnpack = true;
  #dontBuild = true;
  #dontPatchShebangs = true;
  #dontWrapQtApps = true;

  nativeBuildInputs = [ pkgs.makeWrapper ];
  propagatedBuildInputs = runtimeDeps;

  installPhase = ''
    mkdir -p "$out"/
    cp -r . "$out"/

    makeWrapper "${pkgs.hypridle}/bin/hypridle" \
      $out/bin/hypridle \
      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
  '';
}
