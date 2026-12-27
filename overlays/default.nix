{ inputs, ... }:
final: prev:
let
  freshgram = inputs.freshgram.overlays.default final prev;
  patchelf =
    if final.lib.versionAtLeast final.patchelf.version "0.18" then
      final.patchelf
    else
      final.patchelfUnstable;
in
{
  # Helium browser
  helium = inputs.helium.packages.${prev.stdenv.hostPlatform.system}.default;

  # FreshGram
  freshgram-latest = freshgram.freshgram-latest.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ patchelf ];
    postFixup = (old.postFixup or "") + ''
      service="$out/share/dbus-1/services/io.github.snowy-fluffy.freshgram.service"
      if [ -f "$service" ]; then
        substituteInPlace "$service" \
          --replace-fail "Exec=/usr/bin/freshGram" "Exec=$out/bin/freshGram"
      fi

      wrapProgram "$out/bin/freshGram" \
        --prefix LD_LIBRARY_PATH : "${final.lib.makeLibraryPath [ final.webkitgtk_4_1 ]}" \
        --prefix GIO_EXTRA_MODULES : "${final.glib-networking}/lib/gio/modules" \
        --prefix XDG_DATA_DIRS : "${final.glib-networking}/share"
    '';
  });

  # Tauon
  tauon = prev.tauon.overridePythonAttrs (_: {
    dontCheckPythonMetadata = true;
  });

  # FDM
  free-download-manager = final.nur.repos.MiyakoMeow.free-download-manager.overrideAttrs (old: {
    version = "6.37.0.7199";
    src = final.fetchurl {
      url = "https://debrepo.freedownloadmanager.org/pool/main/f/freedownloadmanager/freedownloadmanager_6.37.0.7199_amd64.deb";
      hash = "sha256-cxPrK6cJbfULF1GQSQJN9wL57vCTOJ22C8Y6Z1O4+mA=";
    };
    autoPatchelfIgnoreMissingDeps = (old.autoPatchelfIgnoreMissingDeps or [ ]) ++ [
      "libmysqlclient.so.21"
    ];
  });
}
