{ pkgs, ... }:

{
  home.username = "pedroc";
  home.homeDirectory = "/home/pedroc";
  home.stateVersion = "26.11";

  targets.genericLinux.enable = true;

  home.packages = with pkgs; [
    devenv
    nix-output-monitor
    nvd
    nixfmt
    nil
  ];

  programs.home-manager.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config.global = {
      hide_env_diff = true;
      warn_timeout = "30s";
    };
  };

  programs.nh = {
    enable = true;
    flake = "/home/pedroc/repos/personal/dotfiles/nix";
    clean = {
      enable = true;
      extraArgs = [ "--keep" "5" "--keep-since" "7d" ];
    };
  };

  programs.nix-index-database.comma.enable = true;
}
