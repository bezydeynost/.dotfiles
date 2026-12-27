{...}: {
  programs.skim = {
    enable = true;
    keybindings = true;
  };
  environment.sessionVariables.SKIM_DEFAULT_OPTIONS = "--color=16";
}
