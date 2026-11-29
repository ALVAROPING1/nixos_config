{ config, lib, ... }:

let
  cfg = config.profiles.yubikey;
in
{
  options = {
    profiles.yubikey = {
      enable = lib.mkEnableOption "yubikey profile";
      management = lib.mkEnableOption "management of yubikeys";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.yubikey-manager.enable = cfg.management;

    # users.users."alvaro".packages = with pkgs; [
    #   yubioath-flutter
    # ];
  };
}
