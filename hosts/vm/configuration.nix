{
  pkgs,
  ...
}:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";

  networking.networkmanager.enable = true;
  networking.hostName = "station";

  time.timeZone = "Europe/London";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.users.nixos = {
    isNormalUser = true;
    initialPassword = "nix";
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      tree
    ];
  };
  services.getty.autologinUser = "nixos";

  environment.systemPackages = with pkgs; [
    vim
    wget
    cage
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  services.openssh.enable = true;
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  services.qemuGuest.enable = true;
  boot.initrd.kernelModules = [
    "amdgpu"
  ];
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}
