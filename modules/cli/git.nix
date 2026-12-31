{ pkgs, ... }: {
  programs.git = {
    enable = true;
    package = pkgs.gitMinimal;
    config = {
      user = {
        name = "falguren";
        email = "120014445+bezydeynost@users.noreply.github.com";
      };
    };
  };
}
