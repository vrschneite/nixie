{ pkgs, ... }:
let
  vmnetXml = pkgs.writeText "vmnet.xml" ''
    <network>
      <name>vmnet</name>
      <bridge name='virtbrvm' stp='on' delay='0'/>
      <ip address='192.168.250.1' netmask='255.255.255.0'>
        <dhcp>
          <range start='192.168.250.10' end='192.168.250.254'/>
        </dhcp>
      </ip>
    </network>
  '';
in
{

  networking.hostName = "space";
  networking.networkmanager.enable = true;

  systemd.services.libvirt-vmnet = {
    description = "Define and start libvirt vmnet network";
    after = [ "libvirtd.service" ];
    wants = [ "libvirtd.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.libvirt}/bin/virsh net-define ${vmnetXml} && ${pkgs.libvirt}/bin/virsh net-start vmnet";
      ExecStop = "${pkgs.libvirt}/bin/virsh net-destroy vmnet";
    };
  };
  virtualisation.libvirtd.allowedBridges = [ "virtbrvm" ];
  networking.networkmanager.unmanaged = [ "virtbrvm" ];

  networking.nftables = {
    enable = true;

    tables.vm_isolation = {
      family = "inet";
      content = ''
        chain input {
          type filter hook input priority -10; policy accept;

          iifname "virtbrvm" ct state established,related accept

          iifname "virtbrvm" ip daddr {
            10.0.0.0/8,
            172.16.0.0/12,
            192.168.0.0/16,
            169.254.0.0/16,
            100.64.0.0/10
          } reject

          iifname "virtbrvm" meta nfproto ipv6 reject
          iifname "virtbrvm" reject
        }

        chain forward {
          type filter hook forward priority -10; policy accept;

          iifname "virtbrvm" ip daddr {
            10.0.0.0/8,
            172.16.0.0/12,
            192.168.0.0/16,
            169.254.0.0/16,
            100.64.0.0/10
          } reject

          iifname "virtbrvm" meta nfproto ipv6 reject
        }
      '';
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
    extraInputRules = ''
      iifname "virtbrvm" udp dport 67 accept
      iifname "virtbrvm" ip daddr 192.168.250.1 udp dport 53 accept
      iifname "virtbrvm" ip daddr 192.168.250.1 tcp dport 53 accept
    '';
  };
}
