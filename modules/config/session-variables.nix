_: {
  environment.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland";
  };

  xdg.portal.config = {
    common.default = "*";
    hyprland.default = ["hyprland" "gtk"];
  };
}
