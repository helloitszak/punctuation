{
  pkgs,
  nixpkgs,
  dotroot,
  ...
}: {
  imports = [
    ./vim.nix
    ./git.nix
    ./shell.nix
    ./darwin.nix
    ./misc.nix
    ./development.nix
  ];

  nix = {
    registry.nixpkgs.flake = nixpkgs;

    registry.nixpkgs-unstable = {
      from = {
        id = "nixpkgs-unstable";
        type = "indirect";
      };
      to = {
        owner = "NixOS";
        ref = "nixpkgs-unstable";
        repo = "nixpkgs";
        type = "github";
      };
    };
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  home.packages = with pkgs; [
    nvd
    punct
  ];

  # Home manager always manages itself
  programs.home-manager.enable = true;
}
