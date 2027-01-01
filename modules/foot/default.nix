{ config, ... }:
{
  xdg.configFile."foot" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/modules/foot";
  };
}
