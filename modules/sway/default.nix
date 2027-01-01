{ config, ... }:
{
  programs.swaylock.enable = false;

  services.swayidle.timeouts = [
    {
      timeout = 600;
      command = "swaymsg 'output * power off'";
      resumeCommand = "swaymsg 'output * power on'";
    }
  ];
  xdg.configFile."sway" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/modules/sway";
  };
}
