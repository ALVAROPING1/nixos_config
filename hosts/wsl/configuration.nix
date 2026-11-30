{ inputs, ... }:

{
  imports = [
    inputs.nixos-wsl.nixosModules.default
  ];
  wsl = {
    enable = true;
    defaultUser = "alvaro";
  };

  security.pki.certificateFiles = [ ./netskope.crt ];

  profiles = {
    perf-tools.enable = true;
    rust = {
      enable = true;
      toolchain = true;
      utils = true;
    };
  };
  services.openssh.enable = true;
  system.autoUpgrade.enable = true;

  environment.variables = {
    SSH_SK_HELPER = "/mnt/c/Windows/System32/OpenSSH/ssh-sk-helper.exe";
  };


  # WSL uses its own bootloader/networking
  boot.loader.systemd-boot.enable = false;
  networking.networkmanager.enable = false;
  services.resolved.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
