{
  description = "";

  outputs =
    { self, disko, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or {}; };
    in
    {
      nixosConfigurations = {
        laptop = inputs.nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/laptop
            ./home/profiles/laptop

            disko.nixosModules.disko
          ];
        };
      };
    };
}
