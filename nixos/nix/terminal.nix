{ pkgs, lib, ... }:

{
  environment.systemPackages = [
    pkgs.bash
  ];

  environment.shells = [
    pkgs.bash
  ];

  users.defaultUserShell = lib.mkDefault pkgs.bash;
}
