{ lib, ... }:

{
  virtualisation.docker.enable = lib.mkForce true;
}
