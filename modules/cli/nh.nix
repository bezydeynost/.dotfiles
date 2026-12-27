{ config, ... }: {
  programs.nh = {
    enable = true;
    flake = "${config.hjem.users.bezydeynost.directory}/.dotfiles";
  };
}
