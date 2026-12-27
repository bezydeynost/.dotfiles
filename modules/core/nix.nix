{ config, ... }: {
  chaotic.nyx.cache.enable = false;

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        "bezydeynost"
      ];
      substituters = [
        # Chaotic Nyx
        "https://nyx-cache.chaotic.cx/"
        # CachyOS/EAC-ядра
        "https://cache.lantian.pub/lantian"
        # aagl
        "https://ezkea.cachix.org"
        # Noctalia
        "https://noctalia.cachix.org"
        # Umbriel
        "https://umbriel.cachix.org"
        # ragenix/crane
        "https://crane.cachix.org"
      ];
      trusted-public-keys = [
        # Chaotic Nyx
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        # CachyOS/EAC-ядра
        "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        # aagl
        "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
        # Noctalia
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        # Umbriel
        "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
        # ragenix/crane
        "crane.cachix.org-1:8Scfpmn9w+hGdXH/Q9tTLiYAE/2dnJYRJP7kl80GuRk="
      ];
      auto-optimise-store = true;
      warn-dirty = false;
    };

    optimise = {
      automatic = true;
      dates = "weekly";
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    extraOptions = ''
      !include ${config.age.secrets."github-token".path}
    '';
  };
}
