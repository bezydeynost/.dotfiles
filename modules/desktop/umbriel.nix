{inputs, ...}: {
  imports = [inputs.umbriel.nixosModules.default];

  programs.umbriel.enable = true;

  hjem.users.bezydeynost.programs.umbriel = {
    enable = true;

    settings = {
      include.optional.files = ["~/.config/umbriel/noctalia.toml"];

      general = {
        autostart = [
          "noctalia"
          "wl-clip-persist --clipboard both"
          "wl-paste --type text --watch cliphist store"
          "wl-paste --type image --watch cliphist store"
        ];
        mod_key = "Super";
        xwayland = true;
        xwayland_primary_output = "DP-1";
        show_cheatsheet = false;
      };

      environment = {
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
        QT_QPA_PLATFORM = "wayland;xcb";
      };

      output."DP-1" = {
        mode = "2560x1440@180";
        scale = 1.0;
        #vrr = "fullscreen";
        focus_at_startup = true;
      };
      output."HDMI-A-1".enabled = false;

      input = {
        keyboard = {
          layout = "us,ru";
          options = "grp:alt_shift_toggle";
          numlock_toggle = true;
        };
        mouse = {
          accel_profile = "flat";
          sensitivity = -0.3;
        };
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
        };
        focus.follows_mouse = "sloppy";
      };

      layout = {
        mode = "scrolling";
        gap = 4;
        extent_presets = [
          0.333
          0.5
          0.667
          0.9
          1.0
        ];
        scrolling.default_extent_fraction = 0.5;
        dwindle.preserve_split = true;
      };

      hot_corners.top_left = {
        enabled = true;
        delay_ms = 500;
        action = "overview-open";
      };

      colors.shadow = "#0000007F";

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        outer_border_width = 0;
        corner_radius = 0;
        drag_opacity = 0.75;
        blur = {
          enabled = true;
          optimized = true;
          passes = 2;
          radius = 3;
          noise = 0.0;
          brightness = 0.7;
          contrast = 0.9;
          saturation = 1.1;
        };
        shadow = {
          enabled = true;
          softness = 5;
          offset_x = 6;
          offset_y = 6;
        };
      };

      animation.layers.enabled = false;

      keybinds = {
        "Mod+Return" = "spawn ghostty";
        "Mod+E" = "spawn dolphin";
        "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Shift+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
        "Mod+Shift+A" = "spawn noctalia msg screenshot-annotate";
        "Alt+P" = "spawn noctalia msg screenshot-fullscreen";
        "Mod+Shift+L" = "spawn noctalia msg session lock";

        "Mod+Q" = "window-close";
        "Mod+Shift+Q" = {
          action = "window-kill";
          repeat = false;
        };
        "Mod+F" = "window-toggle-maximize-to-edges";
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+V" = "window-toggle-floating";
        "Mod+T" = "column-toggle-tabbed";
        "Mod+C" = "column-center";
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Minus" = "window-modify-primary-extent -0.02";
        "Mod+Equal" = "window-modify-primary-extent +0.02";
        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";

        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Down" = "window-focus-or-workspace-down";
        "Mod+Up" = "window-focus-or-workspace-up";
        "Mod+H" = "window-focus-left";
        "Mod+L" = "window-focus-right";
        "Mod+J" = "window-focus-or-workspace-down";
        "Mod+K" = "window-focus-or-workspace-up";
        "Mod+Tab" = "window-focus-last";

        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Right" = "column-move-right";
        "Mod+Shift+Up" = "window-move-or-workspace-up";
        "Mod+Shift+Down" = "window-move-or-workspace-down";
        "Mod+Ctrl+Up" = "window-move-to-workspace-previous";
        "Mod+Ctrl+Down" = "window-move-to-workspace-next";
        "Mod+Ctrl+Left" = "window-move-to-output-left";
        "Mod+Ctrl+Right" = "window-move-to-output-right";

        "Mod+WheelUp" = "window-focus-left";
        "Mod+WheelDown" = "window-focus-right";
        "Mod+Shift+WheelUp" = "window-focus-right";
        "Mod+Shift+WheelDown" = "window-focus-left";
        "Mod+Ctrl+WheelUp" = "workspace-previous";
        "Mod+Ctrl+WheelDown" = "workspace-next";

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+0" = "workspace-switch 10";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";
        "Mod+Shift+0" = "window-move-to-workspace 10";

        "Mod+W" = "overview-toggle";
        "Mod+Shift+I" = "workspace-set-layout toggle scrolling dwindle";
        "Mod+Alt+T" = "layout-toggle-split";
        "Mod+S" = "scratchpad-toggle";
        "Mod+Alt+S" = "window-toggle-scratchpad";
        "Mod+Shift+Tab" = "scratchpad-focus-next";

        "Mod+Escape" = "session-quit";
        "Mod+Shift+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+Ctrl+R" = "config-reload";
        "Mod+Shift+Slash" = "cheatsheet-toggle";

        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioNext" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };
        "XF86AudioPrev" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };
      };

      window_rule = [
        {
          match.app_id = [
            "^foot$"
            "^com[.]mitchellh[.]ghostty$"
            "^org[.]kde[.]dolphin$"
            "^org[.]nicotine_plus[.]Nicotine$"
          ];
          opacity = 0.8;
          blur = true;
        }
        {
          match.app_id = "freshgram";
          opacity = 0.88;
          blur = true;
        }

        {
          match.app_id = [
            "^firefox$"
            "^zen"
            "^discord$"
            "^equibop$"
            "^org[.]telegram[.]desktop$"
            "freshgram"
            "^steam$"
            "^spotify$"
            "^tauonmb$"
          ];
          default_maximize = true;
        }

        {
          match.title = [
            "^Picture-in-Picture$"
            "^Картинка в картинке$"
          ];
          default_floating = true;
          default_position = {
            x = 32;
            y = 32;
            anchor = "top_right";
          };
          default_focused = false;
        }

        {
          match.app_id = [
            "^org[.]gnome[.]Calculator$"
            "^qalculate-gtk$"
            "^org[.]quickshell$"
            "^(megasync|MEGAsync)$"
            "^(pavucontrol|blueman-manager|nm-connection-editor)$"
            "^xdg-desktop-portal-gtk$"
          ];
          default_floating = true;
          default_position = {
            x = 0;
            y = 0;
            anchor = "center";
          };
        }
        {
          match.app_id = [
            "^org[.]kde[.]dolphin$"
            "^org[.]gnome[.]Nautilus$"
            "^ru[.]linux_gaming[.]PortProtonQt$"
          ];
          default_floating = true;
          default_floating_size_px = {
            width = 1300;
            height = 1100;
          };
        }
        {
          match.app_id = "^mpv$";
          default_floating = true;
          default_floating_size_px = {
            width = 1920;
            height = 1080;
          };
        }
        {
          match.app_id = "^dev[.]noctalia[.]Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 1020;
            height = 900;
          };
        }
        {
          match.app_id = "^dev[.]noctalia[.]UmbrielSharePicker$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }

        {
          match.app_id = "^(steam|Steam|com[.]valvesoftware[.]Steam)$";
          match.title = "^.*(Settings|Properties|Controller|Storage Manager|Server Browser|Friends|Screenshot Uploader|CD Key|Backup and Restore).*$";
          default_maximize = false;
          default_floating = true;
          default_floating_size_px = {
            width = 1200;
            height = 800;
          };
          default_position = {
            x = 0;
            y = 0;
            anchor = "center";
          };
        }
        {
          match.title = "^notificationtoasts_.+_desktop";
          default_position = {
            x = 10;
            y = 10;
            anchor = "bottom_right";
          };
          default_focused = false;
          default_pinned = true;
        }

        {
          match.xdg_tag = "^proton-game$";
          default_fullscreen = true;
        }
        {
          match.content_type = "game";
          shadow = false;
        }
      ];

      layer_rule = [
        {
          match.namespace = "^noctalia-(bar-|dock)";
          blur = true;
          blur_ignore_alpha = 0.5;
          blur_popups = true;
        }
        {
          match.namespace = "^noctalia-(notification|panel|attached-panel|osd)$";
          blur = true;
          blur_ignore_alpha = 0.5;
          blur_popups = true;
          blur_optimized = false;
        }
      ];
    };
  };
}
