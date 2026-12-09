{
  pkgs,
  lib,
  ...
}: {
  # Enable mise-en-place
  programs.mise.enable = true;

  # Worktrunk (wt): git worktree manager. https://worktrunk.dev/
  # Installs the package and the zsh shell function, which `wt switch` needs
  # to cd the parent shell.
  programs.worktrunk.enable = true;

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

  # Writes ~/.npmrc with prefix = ${HOME}/.npm by default, so global
  # `npm install -g` lands in ~/.npm (bin added to PATH below).
  programs.npm.enable = true;

  home.sessionPath = [
    "$HOME/.npm/bin"
    # kubectl plugins installed by krew (default KREW_ROOT)
    "$HOME/.krew/bin"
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
    # minikube >= 1.39 ships bin/kubectl -> minikube; prefer the real one.
    (lib.hiPrio kubectl)
    krew
    podman
    podman-compose
    azure-cli
    bazelisk
    nodejs
    just
    treehouse
    #
    # Fancy code highlighting pager
    delta
  ];
}
