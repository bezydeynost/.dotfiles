{...}: {
  programs.ghostty = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;

    settings = {
      background-opacity = 1.0;
      clipboard-read = "allow";
      clipboard-write = "allow";
      font-family = "Liberation Mono";
      font-family-bold = "Liberation Mono Bold";
      font-family-bold-italic = "Liberation Mono Bold Italic";
      font-family-italic = "Liberation Mono Italic";
      font-size = 13;
      quick-terminal-position = "center";
      theme = "noctalia";
      window-inherit-working-directory = false;
    };
  };
}
