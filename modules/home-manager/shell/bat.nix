{ lib, ... }: {
  programs.bat = {
    enable = true;
    config = lib.mkForce { };
  };
}
