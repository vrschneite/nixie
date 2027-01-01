{ ... }:

let
  config = import ./config.nix;
in
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        name = config.contrib_main.name;
        email = config.contrib_main.email;
      };
      init = {
        defaultBranch = "main";
      };
    };
    includes = [
      {
        condition = "gitdir:~/projects/main/**";
        contents.user = {
          name = config.contrib_main.name;
          email = config.contrib_main.email;
        };
      }
      {
        condition = "gitdir:~/projects/contrib/**";
        contents.user = {
          name = config.contrib.name;
          email = config.contrib.email;
        };
      }
      {
        condition = "gitdir:~/projects/personal/**";
        contents.user = {
          name = config.personal.name;
          email = config.personal.email;
        };
      }
      {
        condition = "gitdir:~/dotfiles/**";
        contents.user = {
          name = config.contrib_main.name;
          email = config.contrib_main.email;
        };
      }
    ];
  };
  services.ssh-agent.enable = true;
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "yes";
        HashKnownHosts = "yes";
        ServerAliveInterval = 60;
        IdentitiesOnly = true;
      };
      "${config.personal.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/personal";
      };
      "${config.contrib_main.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/contrib_main";
      };
      "${config.contrib.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/contrib";
      };
      "vm-g-nixos-super" = {
        HostName = "localhost";
        User = "nixos-super";
        Port = 2222;
      };

      "vm-g-nixos" = {
        HostName = "localhost";
        User = "nixos";
        Port = 2222;
      };
    };
  };
}
