{pkgs, ...}: {
  services.flatpak.enable = true;

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };

  systemd.services.flatpak-sober-install = {
    description = "Install Sober (Roblox) from Flathub";
    wantedBy = ["multi-user.target"];
    after = ["network-online.target" "flatpak-system-helper.service"];
    wants = ["network-online.target"];
    path = [pkgs.flatpak];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
      flatpak install -y --noninteractive flathub org.vinegarhq.Sober
    '';
  };
}
