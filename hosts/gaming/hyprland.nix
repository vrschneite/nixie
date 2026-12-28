{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
  };

  security.polkit.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    # Terminal
    alacritty

    # File manager
    nautilus

    # Application launcher
    rofi

    # Status bar
    waybar

    # Notifications
    mako
    libnotify

    # Hyprland utilities
    hyprpaper
    hyprlock
    hypridle
    hyprpolkitagent

    # Screenshots
    grim
    slurp
    wl-clipboard

    # Network / Bluetooth
    networkmanagerapplet
    blueman

    # Utilities
    brightnessctl
    playerctl
    pavucontrol
    pamixer
    wlogout

    # Fonts
    nerd-fonts.jetbrains-mono
    adwaita-icon-theme
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  services.displayManager.sddm.wayland.enable = true;
  services.displayManager.sddm.enable = true;
}
