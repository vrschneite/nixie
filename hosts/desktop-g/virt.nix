{
  pkgs,
  ...
}:

{

  nixpkgs.overlays = [
    (final: prev: {
      virglrenderer = prev.virglrenderer.overrideAttrs (old: {
        mesonFlags = (old.mesonFlags or [ ]) ++ [
          (prev.lib.mesonOption "drm-renderers" "amdgpu-experimental")
        ];
      });

      qemu_kvm = prev.qemu_kvm.override {
	  virglSupport = true;
	  openGLSupport = true;
	  virglrenderer = final.virglrenderer;
      };
    })
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;   
  users.users.nixos.extraGroups = [
    "kvm"
  ];

  environment.systemPackages = with pkgs; [
    qemu_kvm
  ];
}
