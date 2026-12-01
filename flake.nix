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
          system = "x86_64-linux";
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
