# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/bezydeynost/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./gui-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    audio.spectrum_frame_rate = 100;
    bar.default = {
      end = [
        "keyboard_layout"
        "tray"
        "notifications"
        "network"
        "bluetooth"
        "volume"
        "brightness"
        "control-center"
        "session"
      ];
      start = [ "launcher" "wallpaper" "workspaces" "widget" ];
    };
    brightness = {
      enable_ddcutil = true;
      monitor.DP-1.ddc_bus = 13;
    };
    config_version = 20;
    lockscreen_widgets = {
      enabled = true;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget."lockscreen-login-box@DP-1" = {
        box_height = 196.0;
        box_width = 810.0;
        cx = 1280.0;
        cy = 1258.0;
        output = "DP-1";
        placement_height = 1440.0;
        placement_width = 2560.0;
        rotation = 0.0;
        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };
        type = "login_box";
      };
      widget_order = [ "lockscreen-login-box@DP-1" ];
    };
    osd.kinds = {
      caffeine = false;
      custom = false;
      dnd = false;
      keyboard_backlight = false;
      keyboard_layout = false;
      lock_keys = false;
      media = false;
      nightlight = false;
      power_profile = false;
      privacy = false;
    };
    plugin_settings."oldirtty/color_picker".picker_tool = "grim_slurp";
    plugins.enabled = [
      "alexander/screen-toolkit"
      "decksters-lab/palette-creator"
      "weinguyen/opencode-companion"
      "aristides/udiskie"
      "dmopp/settings-to-nix"
    ];
    shell = {
      clipboard_history_max_entries = 1000;
      font_family = "Adwaita Sans";
    };
    theme = {
      builtin = "Tokyo-Night";
      custom_palette = "0fx31qp-79f7577e5fc9ec06-ts";
      source = "wallpaper";
      templates = {
        builtin_ids = [
          "btop"
          "foot"
          "gtk3"
          "gtk4"
          "ghostty"
          "helix"
          "kcolorscheme"
          "luciole"
          "niri"
          "qt"
          "umbriel"
        ];
        community_ids = [
          "opencode"
          "tauon"
          "zen-browser"
          "discord"
          "telegram"
          "lazyvim"
          "neovim"
          "obsidian"
          "fastfetch"
          "bat"
          "lazygit"
          "yazi"
        ];
      };
    };
    wallpaper.directory = "/home/bezydeynost/Pictures/Wallpapers/wallpapers";
    widget = {
      network.show_label = false;
      widget.type = "oldirtty/color_picker:widget";
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
