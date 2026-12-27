{
  inputs,
  pkgs,
  ...
}: let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
in {
  hjem.users.bezydeynost.programs.spicetify = {
    enable = true;
    wayland = true;
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      aiBandBlocker
      fullAlbumDate
      featureShuffle
      simpleBeautifulLyrics
      hidePodcasts
      shuffle
    ];
  };
}
