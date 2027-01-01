{ pkgs, ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";

  networking.networkmanager.enable = true;
  networking.hostName = "dev";

  time.timeZone = "Europe/London";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.users.nixos = {
    isNormalUser = true;
    initialPassword = "nix";
    extraGroups = [
      "wheel"
      "networkmanager"
    ];

    packages = with pkgs; [
      tree
    ];

    # Automatically launch Sway on the local TTY.
    shell = pkgs.bash;
  };

  users.users."sunixos" = {
    isNormalUser = true;
    description = "sunixos";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];
  };

  # Automatically log in as nixos on TTY1.

  services.displayManager.ly = {
    enable = true;
  };
  services.displayManager.autoLogin = {
    enable = true;
    user = "nixos";
  };

  # Start Sway automatically after getty autologin.
  environment.loginShellInit = ''
    if [ "$(tty)" = "/dev/tty1" ] && [ -z "$WAYLAND_DISPLAY" ]; then
      exec  ${pkgs.sway}/bin/sway
    fi
  '';

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  environment.systemPackages = with pkgs; [
    nixfmt
    vim
    wget
    git
    sway
    foot
    waybar
    rofi
    swaylock
    swayidle
    wl-clipboard
    grim
    slurp
    thunar
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
  };

  services.openssh.enable = true;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  services.qemuGuest.enable = true;

  boot.initrd.kernelModules = [
    "amdgpu"
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;

  system.stateVersion = "26.11";
}
