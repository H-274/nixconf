{
  imports = [
    ./substituters.nix
    ./home-manager.nix
    ./audio.nix
  ];

  services.xserver.enable = true;
  services.xserver.xkb = {
    layout = "ca";
    variant = "multix";
  };

  console.useXkbConfig = true;
}
