# Flake-parts modules - aggregates all flake-level configuration
{
  imports = [
    ./darwin.nix
    ./packages.nix
    ./dev-shells.nix
  ];
}

