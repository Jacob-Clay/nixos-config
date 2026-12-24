{ self, inputs, ... }: {
  flake.modules.nixos.framework = { ... }: {
    imports = [
      ./framework/_hardware-configuration.nix
      inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
    ];
    networking.hostName = "framework";
    # from the installer's configuration.nix; never change it
    system.stateVersion = "26.11";
    my.flakePath = "/home/jacobc/nixos-config";

    boot = {

      # Swap partition (own LUKS container). The installer put this in
      # configuration.nix, not hardware-configuration.nix
      initrd.luks.devices = {
        "luks-0f4bc567-605b-46c7-ae42-f93459a0ddaa".device =
          "/dev/disk/by-uuid/0f4bc567-605b-46c7-ae42-f93459a0ddaa";

        "luks-0d785c0a-427a-4fa0-a449-6611ba6149d7".crypttabExtraOpts = [ "tpm2-device=auto" ];
        "luks-0f4bc567-605b-46c7-ae42-f93459a0ddaa".crypttabExtraOpts = [ "tpm2-device=auto" ];
      };

      # Unlock swap after root, so it reuses root's cached passphrase instead of prompting
      initrd.systemd.services."systemd-cryptsetup@luks\\x2d0f4bc567\\x2d605b\\x2d46c7\\x2dae42\\x2df93459a0ddaa" =
        {
          overrideStrategy = "asDropin";
          after = [
            "systemd-cryptsetup@luks\\x2d0d785c0a\\x2d427a\\x2d4fa0\\x2da449\\x2d6611ba6149d7.service"
          ];
        };

      # Hibernate into that swap, resuming from it in the initrd
      resumeDevice = "/dev/mapper/luks-0f4bc567-605b-46c7-ae42-f93459a0ddaa";

      blacklistedKernelModules = [ "tiny_power_button" ];
    };

    services = {
      automatic-timezoned.enable = true;
      logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
      logind.settings.Login.HandlePowerKey = "ignore";
    };

    systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";

    # btrfs: merged with the subvol= options from the hardware config
    fileSystems = {
      "/".options = [
        "compress=zstd"
        "noatime"
      ];
      "/home".options = [
        "compress=zstd"
        "noatime"
      ];
      "/nix".options = [
        "compress=zstd"
        "noatime"
      ];
    };

    zramSwap.enable = true;
  };

  flake.nixosConfigurations.framework = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      base
      framework
      desktop
      niri
      noctalia
      umbriel
      limine
      snapper
    ];
  };
}
