{ config, pkgs, ... }:

{

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    extraPackages = with pkgs; [
      curl
      wget
      gcc
      gnumake
      tree-sitter
      ripgrep
      fd
      unzip

      # Formatters / language servers
      lua-language-server
      stylua
      nixd
      nil
      nixfmt

      # Other
      sqlite
      jq
      tmux
      # Fonts
    ];
    extraConfig = ''
      let g:sqlite_clib_path = "${pkgs.sqlite.out}/lib/libsqlite3.so"
    '';
    viAlias = true;
    vimAlias = true;

  };

  fonts.fontconfig.enable = true;

  xdg.configFile."nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/modules/nvim";
  };
}
