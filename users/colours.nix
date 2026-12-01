{ pkgs, ... }: {
  users.users.colours = {
    isNormalUser = true;
    descriptor = "colours";
    initialPassword = "12345";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };
}
