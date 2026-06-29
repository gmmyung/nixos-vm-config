{ pkgs, ... }:

{
  home.username = "gmmyung";
  home.homeDirectory = "/home/gmmyung";
  home.stateVersion = "26.05";
  home.packages = [
    pkgs.codex
    pkgs.gh
    pkgs.home-manager
    pkgs.lazygit
    pkgs.nodejs
  ];

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "TTY";
      truecolor = true;
      theme_background = false;
      rounded_corners = false;
    };
  };

  programs.bash.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Gyungmin Myung";
        email = "gmmyung@kaist.ac.kr";
      };
      init.defaultBranch = "main";
      color.ui = "auto";
      pull.ff = "only";
      push.default = "simple";
      safe.directory = "/etc/nixos";
      credential."https://github.com".helper = "!gh auth git-credential";
    };
  };

  programs.home-manager.enable = true;
}
