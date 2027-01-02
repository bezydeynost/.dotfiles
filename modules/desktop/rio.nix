{ pkgs, ... }: {
  programs.fish.interactiveShellInit = ''
    if test "$TERM_PROGRAM" = rio
      function fastfetch --wraps fastfetch --description 'Use Kitty graphics in Rio'
        command fastfetch --logo-type kitty $argv
      end
    end
  '';

  hjem.users.bezydeynost = {
    packages = [ pkgs.rio ];

    xdg.config.files."rio/config.toml".source = (pkgs.formats.toml { }).generate "rio_config.toml" {
      confirm-before-quit = false;
      cursor = {
        shape = "beam";
        blinking = true;
      };
      effects.trail-cursor = true;
      fonts = {
        size = 16;
        family = "JetBrainsMono Nerd Font";
      };
      navigation = {
        mode = "Plain";
        current-working-directory = false;
      };
      theme = "noctalia";
      use-fork = false;
    };
  };
}
