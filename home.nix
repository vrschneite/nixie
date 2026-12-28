{ ... }:

{
  imports = [
    ./modules/nvim
    ./modules/git
  ];

  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  home.sessionVariables = {
    SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/ssh-agent";
  };

  programs.home-manager.enable = true;
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.11"; # Please read the comment before changing.
}
