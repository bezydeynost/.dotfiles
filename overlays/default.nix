{ inputs, ... }: {
  # This one brings our custom packages from the 'pkgs' directory
  additions = final: _prev: import ../pkgs final.pkgs;

  # freshGram's upstream module overlays the consumer's nixpkgs. On nixpkgs
  # with patchelf 0.15.2 in stdenv, autoPatchelfHook moves .init/.plt but does
  # not update direct calls to their old addresses, so freshGram crashes with
  # SIGILL. Apply upstream's overlay but force a patchelf that preserves the
  # ELF layout.
  freshgram =
    final: prev:
    let
      base = inputs.freshgram.overlays.default final prev;
      patchelf =
        if final.lib.versionAtLeast final.patchelf.version "0.18" then
          final.patchelf
        else
          final.patchelfUnstable;
    in
    {
      freshgram-latest = base.freshgram-latest.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ patchelf ];
      });
    };

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: {
    # example = prev.example.overrideAttrs (oldAttrs: rec {
    # ...
    # });
  };

  # When applied, the unstable nixpkgs set (declared in the flake inputs) will
  # be accessible through 'pkgs.unstablePkgs'
  stable-packages = final: _prev: {
    stable = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
