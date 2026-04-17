# NIXMAC PRIVILEGED MODULES
# Code in this directory (.nixmac) contains core functionality that must always
# exist in order for Nixmac to function properly. The evolve engine is
# prohibited from modifying any files in this directory.
{ ... }:
{
  imports = [
    ./ssh-fda.nix
  ];
}
