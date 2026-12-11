{
  appearance = {
    blur = {
      radius = 3;
    };
  };
  general = {
    autostart = [
      "noctalia"
      "kanshi"
    ];
  };
  hot_corners = {
    top_left = {
      action = "overview-open";
      delay_ms = 500;
      enabled = true;
    };
  };
  include = {
    files = [ ];
    optional = {
      files = [ "noctalia.toml" ];
    };
  };
  input = {
    keyboard = {
      numlock_toggle = true;
      layout = "us,de";
      options = "caps:escape";
      track_layout = "global";
    };
    touchpad = {
      tap = true;
      natural_scroll = true;
    };
  };
  keybinds = {

    "Alt+Space" = {
      action = "keyboard-layout-next";
      repeat = false;
    };

    Mod = "spawn noctalia msg panel-toggle launcher";
    "Mod+1" = "workspace-switch --index 1";
    "Mod+2" = "workspace-switch --index 2";
    "Mod+3" = "workspace-switch --index 3";
    "Mod+4" = "workspace-switch --index 4";
    "Mod+5" = "workspace-switch --index 5";
    "Mod+6" = "workspace-switch --index 6";
    "Mod+7" = "workspace-switch --index 7";
    "Mod+8" = "workspace-switch --index 8";
    "Mod+9" = "workspace-switch --index 9";
    "Mod+Alt+F" = {
      action = "window-toggle-windowed-fullscreen";
      repeat = false;
    };
    "Mod+Alt+Left" = "column-focus-tab-previous";
    "Mod+Alt+Right" = "column-focus-tab-next";
    "Mod+Comma" = "window-consume-left";
    "Mod+Ctrl+Comma" = "window-consume-from-left";
    "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
    "Mod+Ctrl+F" = {
      action = "window-toggle-maximize";
      repeat = false;
    };
    "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
    "Mod+Ctrl+Period" = "window-consume-from-right";
    "Mod+Ctrl+Space" = {
      action = "window-restore-from-scratchpad";
      repeat = false;
    };
    "Mod+Ctrl+WheelDown" = "zoom-out";
    "Mod+Ctrl+WheelUp" = "zoom-in";
    "Mod+Down" = "window-focus-down";
    "Mod+Equal" = "window-modify-primary-extent +0.02";
    "Mod+Escape" = "session-quit";
    "Mod+F" = {
      action = "window-toggle-fullscreen";
      repeat = false;
    };
    "Mod+F1" = "window-focus-next";
    "Mod+H" = "window-focus-left";
    "Mod+J" = "window-focus-down";
    "Mod+K" = "window-focus-up";
    "Mod+L" = "window-focus-right";
    "Mod+Left" = "window-focus-left";
    "Mod+M" = {
      action = "window-toggle-maximize-to-edges";
      repeat = false;
    };
    "Mod+Minus" = "window-modify-primary-extent -0.02";
    "Mod+O" = {
      action = "overview-toggle";
      repeat = false;
    };
    "Mod+P" = {
      action = "window-toggle-pinned";
      repeat = false;
    };
    "Mod+Period" = "window-consume-right";
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    "Mod+R" = "window-cycle-primary-extent";
    "Mod+Return" = {
      action = "spawn kitty";
      repeat = false;
    };
    "Mod+Right" = "window-focus-right";
    "Mod+Shift+1" = "window-move-to-workspace --index 1";
    "Mod+Shift+2" = "window-move-to-workspace --index 2";
    "Mod+Shift+3" = "window-move-to-workspace --index 3";
    "Mod+Shift+4" = "window-move-to-workspace --index 4";
    "Mod+Shift+5" = "window-move-to-workspace --index 5";
    "Mod+Shift+6" = "window-move-to-workspace --index 6";
    "Mod+Shift+7" = "window-move-to-workspace --index 7";
    "Mod+Shift+8" = "window-move-to-workspace --index 8";
    "Mod+Shift+9" = "window-move-to-workspace --index 9";
    "Mod+Shift+Down" = "window-move-down";
    "Mod+Shift+Escape" = {
      action = "shortcuts-inhibit-toggle";
      allow_when_inhibited = true;
      repeat = false;
    };
    "Mod+Shift+Left" = "column-move-left";
    "Mod+Shift+R" = "window-cycle-primary-extent-back";
    "Mod+Shift+Right" = "column-move-right";
    "Mod+Shift+Space" = {
      action = "window-move-to-scratchpad";
      repeat = false;
    };
    "Mod+Shift+T" = {
      action = "window-focus-switch-floating";
      repeat = false;
    };
    "Mod+Shift+Up" = "window-move-up";
    "Mod+Space" = "scratchpad-toggle";
    "Mod+T" = {
      action = "window-toggle-floating";
      repeat = false;
    };
    "Mod+Tab" = "scratchpad-focus-next";
    "Mod+Up" = "window-focus-up";
    "Mod+W" = {
      action = "column-toggle-tabbed";
      repeat = false;
    };
    "Mod+WheelDown" = "window-focus-right";
    "Mod+WheelUp" = "window-focus-left";
    XF86AudioLowerVolume = {
      action = "spawn noctalia msg volume-down";
      allow_when_locked = true;
    };
    XF86AudioMute = {
      action = "spawn noctalia msg volume-mute";
      allow_when_locked = true;
      repeat = false;
    };
    XF86AudioNext = {
      action = "spawn noctalia msg media next";
      allow_when_locked = true;
    };
    XF86AudioPlay = {
      action = "spawn noctalia msg media toggle";
      allow_when_locked = true;
      repeat = false;
    };
    XF86AudioPrev = {
      action = "spawn noctalia msg media previous";
      allow_when_locked = true;
    };
    XF86AudioRaiseVolume = {
      action = "spawn noctalia msg volume-up";
      allow_when_locked = true;
    };
    XF86MonBrightnessDown = {
      action = "spawn noctalia msg brightness-down";
      allow_when_locked = true;
    };
    XF86MonBrightnessUp = {
      action = "spawn noctalia msg brightness-up";
      allow_when_locked = true;
    };
  };
  layer_rule = [
    {
      blur = true;
      blur_ignore_alpha = 0.4;
      blur_popups = true;
      match = {
        namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
      };
    }
    {
      blur_optimized = false;
      match = {
        namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
      };
    }
  ];
  layout = {
    extent_presets = [
      0.333
      0.5
      0.667
    ];
    scrolling = {
      default_extent_fraction = 0.5;
    };
    stacking = { };
  };
  window_rule = [
    { blur = true; }
    {
      default_floating = true;
      default_floating_size_px = {
        height = 900;
        width = 1020;
      };
      match = {
        app_id = "^dev.noctalia.Noctalia$";
      };
    }
    {
      default_floating = true;
      default_floating_size_px = {
        height = 600;
        width = 800;
      };
      match = {
        app_id = "^dev.noctalia.UmbrielSharePicker$";
      };
    }
    {
      default_floating = true;
      default_floating_size_px = {
        height = 640;
        width = 940;
      };
      match = {
        app_id = "^dev.noctalia.UmbrielShortcuts$";
      };
    }
    {
      default_floating = true;
      default_maximize = false;
      default_position = {
        anchor = "bottom_right";
        x = 20;
        y = 20;
      };
      match = {
        title = "^(Picture-in-Picture|Picture in picture)$";
      };
    }
    {
      default_focused = false;
      default_pinned = true;
      default_position = {
        anchor = "bottom_right";
        x = 0;
        y = 0;
      };
      match = {
        title = "^notificationtoasts_.+_desktop";
      };
    }
  ];
}
