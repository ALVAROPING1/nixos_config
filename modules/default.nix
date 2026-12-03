{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  # Bootloader.
  boot.loader = {
    systemd-boot = {
      enable = lib.mkDefault true;
      editor = false;
      configurationLimit = 16;
      bootCounting.enable = true;
    };
    efi.canTouchEfiVariables = true;
    timeout = 0;
  };

  # Set your time zone.
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties
  console.keyMap = "es"; # Configure console keymap
  i18n =
    let
      locale = "es_ES.UTF-8";
    in
    {
      defaultLocale = locale;
      extraLocaleSettings = {
        LC_ADDRESS = locale;
        LC_IDENTIFICATION = locale;
        LC_MEASUREMENT = locale;
        LC_MONETARY = locale;
        LC_NAME = locale;
        LC_NUMERIC = locale;
        LC_PAPER = locale;
        LC_TELEPHONE = locale;
        LC_TIME = locale;
      };
    };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    file
    git
    time
    unzip
    vim
    wget
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.mutableUsers = true;
  users.users."alvaro" = {
    isNormalUser = true;
    description = "Alvaro";
    extraGroups = [ "wheel" ]; # Enable `sudo` for the user
    initialPassword = "changethis";
    openssh.authorizedKeys.keyFiles =
      let
        dir = "${inputs.self}/secrets/ssh";
      in
      map (file: "${dir}/${file}") (lib.attrNames (lib.readDir dir));
  };

  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    // Allow udisks2 to mount devices without authentication
    // for users in the "wheel" group.
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
           action.id == "org.freedesktop.udisks2.filesystem-mount" ||
           action.id == "org.freedesktop.udisks2.encrypted-unlock-system" ||
           action.id == "org.freedesktop.udisks2.encrypted-unlock") &&
           subject.isInGroup("wheel"))
        return polkit.Result.YES;
    });
  '';
}
