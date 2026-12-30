{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    sbctl
    librewolf
    passt 
  ];

  services.flatpak.enable = true;
}
