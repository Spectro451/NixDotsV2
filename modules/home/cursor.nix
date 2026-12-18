{pkgs, ...}: {
  home.pointerCursor = {
    enable = true;
    name = "kasane-teto-cursors";
    size = 20;
    gtk.enable = true;
    package = pkgs.kasane-teto-cursors;
  };
}
