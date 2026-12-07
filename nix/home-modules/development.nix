{
  pkgs,
  lib,
  ...
}: let
  # Stable nixpkgs has a much older worktrunk; take it from unstable.
  # TODO(release-26.11): drop this, nixos-26.11 has a current one.
  worktrunk = pkgs.unstablePkgs.worktrunk;
in {
  # Enable mise-en-place
  programs.mise.enable = true;

  # Worktrunk (wt): git worktree manager. https://worktrunk.dev/
  # The shell function is needed so `wt switch` can cd the parent shell.
  #
  # TODO(release-26.11): `programs.worktrunk` isn't in stable yet. On 26.11,
  # replace this, the unstablePkgs `let` above, and the home.packages entry
  # with `programs.worktrunk.enable = true;`.
  programs.zsh.initContent = ''
    eval "$(${lib.getExe worktrunk} config shell init zsh)"
  '';

  # uv is preferred for global python management
  programs.uv.enable = true;

  # We use direnv, mostly just for this flake. Anything that uses nix directly.
  # This will automatially integrate direnv with zsh.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  # TODO: `programs.npm` is in stable as of release-26.05. It could replace
  # NPM_CONFIG_PREFIX below (its default settings set the same prefix), but it
  # makes npmrc a read-only store link, so `npm login` can't save tokens to it.
  # programs.npm = {
  #   enable = true;
  # };

  home.sessionVariables = {
    NPM_CONFIG_PREFIX = "$HOME/.npm";
  };

  home.sessionPath = [
    "$HOME/.npm/bin"
  ];

  home.packages = with pkgs; [
    rustup
    minikube
    vfkit
    hurl
    nil
    nixd
    uv
    watch
    kubectl
    krew
    podman
    podman-compose
    bazelisk
    nodejs
    just
    treehouse
    worktrunk
    #
    # Fancy code highlighting pager
    delta
  ];
}
