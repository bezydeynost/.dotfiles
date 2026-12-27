{config, ...}: {
  programs.ssh = {
    extraConfig = ''
      Host github.com
        user git
        identityFile ${config.age.secrets.github-ssh.path}

      Host codeberg.org
        user git
        identityFile ${config.age.secrets.codeberg.path}
    '';
  };
}
