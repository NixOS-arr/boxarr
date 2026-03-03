# Boxarr

Description TBD.

## Installation
### Ubuntu / Raspberry Pi OS

TBD

### NixOS

To your flake, add:

```nix
{
  description = "Your flake here";

  inputs = {
    # [...]
    boxarr.url = "github:NixOS-Arr/boxarr/main"
  };

  outputs = {
    self,
    nixpkgs,
    boxarr,
    ...
  }@inputs: {
    # [...]
  }
}
```

And in your configuration add:

```nix
{
  imports = [
    inputs.boxarr.nixosModules.server
  ];
}
```

## Generating Secrets

For sonarr and radarr API Keys, they use the C# NewGuid method for generating, removing the hyphens.

An equivalent would be to generate a 32 character alphanumeric password with your password manager.
