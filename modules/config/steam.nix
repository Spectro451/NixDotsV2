{pkgs, ...}: {
  boot.kernel.sysctl."vm.max_map_count" = 2147483642;

  hardware.graphics.extraPackages = [pkgs.libvdpau];

  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    remotePlay.openFirewall = true;
  };
  programs.gamemode.enable = true;
}
