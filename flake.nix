{
  description = "Boxarr";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs }@inputs: {
    nixosModules = [
      server = import ./nixos/nix/default.nix
    ]
  };
}
