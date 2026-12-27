let
  me = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAXTJ9j2M7DwF4X5pLGS09OM0oCiIsdErt8BW0zLNg9T";
in {
  "github-ssh.age".publicKeys = [me];
  "codeberg.age".publicKeys = [me];
  "tg-ws-proxy.age".publicKeys = [me];
  "password.age".publicKeys = [me];
  "github-token.age".publicKeys = [me];
}
