{ inputs, pkgs, ... }: let
  system = pkgs.stdenv.hostPlatform.system;
  home = ../../home/profiles/laptop;
  mangowm = ../../system/desktop/mangowm.nix;
in
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05";

  nixpkgs.config.allowUnfree = true;

  imports = [
    inputs.noctalia-greeter.nixosModules.default

    home
    mangowm
  ];

  programs.tack.enable = true;

  environment.systemPackages = with pkgs; [
    nitch
    git
    github-cli
    firefox
  ] ++ [
    inputs.drift.packages.${system}.default
  ];

  # Battery stuff
  services.libinput.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  services.greetd.enable = true;
  services.displayManager.noctalia-greeter.enable = true;

  # Networking
  networking = {
    hostName = "laptop";
    networkmanager.enable = true;
    wireless.enable = true;
  };

  boot.loader.systemd-boot.enable = true;

  # Time zone
  time.timeZone = "America/Toronto";

  # I18N
  i18n.defaultLocale = "en_CA.UTF-8";
}
