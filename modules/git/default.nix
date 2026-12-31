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
        name = config.p1.name;
        email = config.p1.email;
      };
      init = {
        defaultBranch = "main";
      };
    };
    includes = [
      {
        condition = "gitdir:~/projects/gh/**";
        contents.user = {
          name = config.p1.name;
          email = config.p1.email;
        };
      }
      {
        condition = "gitdir:~/projects/gl/**";
        contents.user = {
          name = config.p2.name;
          email = config.p2.email;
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
      "${config.default.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/default";
      };
      "${config.p1.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/gh";
      };
      "${config.p2.provider}" = {
        User = "git";
        IdentityFile = "~/.ssh/gl";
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
