{pkgs, ...}: {
  programs.git = {
    enable = true;
    settings.user = {
      email = "git@rabbit.garden";
      name = "Zak Kristjanson";
    };
    settings.init.defaultBranch = "main";
    settings.pull.ff = "only";
    settings.url."git@github.com:".pushInsteadOf = [
      "https://github.com/"
      "http://github.com/"
    ];
  };

  home.packages = with pkgs; [
    git-gud
    gh
    forgejo-cli
  ];

  # OAuth client IDs so `fj auth login` works on our own Forgejo.
  xdg.configFile."forgejo-cli/client_ids".text = ''
    git.blr.network da91852f-6718-44ad-b93e-8f18d45fdd43
  '';
}
