{
  programs.noctalia = {
    enabled = true;
    systemd.enable = true;
    settings = ./noctalia-config.toml;
  };
}
