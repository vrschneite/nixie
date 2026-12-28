{ config, pkgs, ... }:

{

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    extraPackages = with pkgs; [
      git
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
      rust-analyzer
      nixfmt

      # Other
      sqlite
      jq
      tmux
    ];
    extraConfig = ''
      let g:sqlite_clib_path = "${pkgs.sqlite.out}/lib/libsqlite3.so"
    '';
    viAlias = true;
    vimAlias = true;
  };

  fonts.fontconfig.enable = true;

  xdg.configFile."nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/home-manager/modules/nvim";
  };
}
