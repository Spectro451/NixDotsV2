_: {
  programs.noctalia.settings = {
    control_center = {
      shortcuts = [
        {type = "wifi";}
        {type = "bluetooth";}
        {type = "dark_mode";}
        {type = "notification";}
        {type = "caffeine";}
        {type = "wallpaper";}
      ];
    };

    desktop_widgets.enabled = false;

    lockscreen_widgets = {
      enabled = true;
      schema_version = 2;
      widget_order = [];
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      widget = {};
    };

    notification = {
      offset_x = 2;
      offset_y = 0;
      scale = 1.0;
      filter_order = ["no_sound"];
      filter.no_sound = {
        enabled = true;
        match_content = ".*";
        show_toast = true;
        play_sound = false;
      };
    };

    osd = {
      monitors = [];
      position = "top_right";
      kinds.lock_keys = false;
      kinds.media = false;
    };
  };
}
