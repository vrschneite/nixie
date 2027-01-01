{ pkgs, ... }:

{
  imports = [
    ./modules/nvim
    ./modules/git
    ./modules/sway
    ./modules/foot
  ];

  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  home.sessionVariables = {
    SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/ssh-agent";
  };
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];
  fonts.fontconfig.defaultFonts = {
    monospace = [
      "JetBrainsMono Nerd Font Mono"
      "Noto Color Emoji"
    ];
  };

  programs.home-manager.enable = true;
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.11"; # Please read the comment before changing.
}
