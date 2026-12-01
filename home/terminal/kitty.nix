{ pkgs, config, ...}: {
  programs.kitty = {
    enable = true;
    font = {
      name = "AtkynsonMono Nerd Font";
      package = pkgs.nerd-fonts.atkynson-mono;
    };
    settings.shell = "fish";

    shellIntegration.enableFishIntegration = config.programs.fish.enable;
    settings = {
      background_opacity = 0.75;
    };
  };
}
