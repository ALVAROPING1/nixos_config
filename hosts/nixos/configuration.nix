# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  # Console font. Variant format: ter-<codepage><height><style>
  # v32n = all codepages, 32px, normal
  console.font = "${pkgs.terminus_font}/share/consolefonts/ter-v32n.psf.gz";

  # Disable swap partitions for now
  boot.kernelParams = [ "systemd.swap=0" ];
  zramSwap.enable = true;

  hardware.wooting.enable = true;

  users.users."alvaro".packages = with pkgs; [
    piper
    qbittorrent
  ];
  environment.systemPackages = with pkgs; [
    borgbackup
    ffmpeg
    nvtopPackages.nvidia
    yt-dlp
  ];

  profiles = {
    desktop.kde.enable = true;
    games = {
      enable = true;
      osu = true;
      livesplit = true;
      recording = true;
    };
    nvidia.enable = true;
    perf-tools.enable = true;
    rust = {
      enable = true;
      toolchain = true;
      utils = true;
    };
    vm.enable = true;
    yubikey = {
      enable = true;
      management = true;
    };
  };
  services = {
    openssh.enable = true;
    syncthing = {
      enable = true;
      dataDir = "/home/alvaro";
      user = "alvaro";
      openDefaultPorts = true;
    };
  };
  system.autoUpgrade.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
