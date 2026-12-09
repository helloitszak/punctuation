{
  pkgs,
  lib,
  ...
}:
# macOS-only conveniences. Everything here is a no-op on Linux hosts.
lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
  # Finder / Quick Look / new-tab helpers, ported from the old Prezto `osx`
  # functions to standalone executables (see nix/pkgs/macos-funcs).
  home.packages = [
    pkgs.macos-funcs

    # GNU `timeout`, which macOS lacks. Only this one binary is exposed so the
    # rest of GNU coreutils doesn't shadow the BSD ls/cp/etc.
    (pkgs.runCommand "timeout" {} ''
      mkdir -p $out/bin
      ln -s ${pkgs.coreutils}/bin/timeout $out/bin/timeout
    '')
  ];

  # The ergonomic wrappers that used to live in gui-interaction.zsh. These are
  # the bits that must run in the current shell (cd/pushd), so they stay as
  # shell aliases rather than moving into the package.
  programs.zsh.shellAliases = {
    o = "open";
    cdf = ''cd "$(pfd)"'';
    pushdf = ''pushd "$(pfd)"'';
    pbc = "pbcopy";
    pbp = "pbpaste";
  };
}
