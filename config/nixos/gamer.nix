{config, pkgs, lib, ...}:
 #vibeo game/gamer stuff

with pkgs; let
  patchDesktop = pkg: appName: from: to: lib.hiPrio (
    pkgs.runCommand "$patched-desktop-entry-for-${appName}" {} ''
      ${coreutils}/bin/mkdir -p $out/share/applications
      ${gnused}/bin/sed 's#${from}#${to}#g' < ${pkg}/share/applications/${appName}.desktop > $out/share/applications/${appName}.desktop
      '');
  GPUOffloadApp = pkg: desktopName: patchDesktop pkg desktopName "^Exec=" "Exec=nvidia-offload ";
in
{
    environment.systemPackages = with pkgs; [
        (GPUOffloadApp steam "steam")
        (GPUOffloadApp prismlauncher "org.prismlauncher.PrismLauncher")

        vesktop     #discord
        prismlauncher   #minecraft
        #lutris      #gaming compat
    ];

    programs.steam.enable = true;
    hardware.nvidia.prime.offload.enable = true;
    hardware.nvidia.prime.offload.enableOffloadCmd = true;
}
