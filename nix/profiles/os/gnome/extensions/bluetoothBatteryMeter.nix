{
  pkgs,
  user,
  ...
}:

{
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    gnomeExtensions.bluetooth-battery-meter
  ];

  home-manager.users.${user} =
    { lib, ... }:
    {

      dconf.settings = {
        "org/gnome/shell" = {
          enabled-extensions = [ "Bluetooth-Battery-Meter@maniacx.github.com" ];
        };

        "org/gnome/shell/extensions/Bluetooth-Battery-Meter" = {
        };
      };
    };
}
