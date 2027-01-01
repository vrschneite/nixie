{ ... }:
{

  users.users."master" = {
    isNormalUser = true;
    description = "master";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  users.users."nixos" = {
    isNormalUser = true;
    initialPassword = "nixin";
    description = "nixos";
    extraGroups = [ "networkmanager" ];
  };

  users.users."nixplay" = {
    isNormalUser = true;
    initialPassword = "nixin";
    description = "Nixplay";
    extraGroups = [ "networkmanager" ];
  };
}
