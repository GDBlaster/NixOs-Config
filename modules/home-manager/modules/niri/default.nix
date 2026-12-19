{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf (config.desktop == "niri") {
    programs = {
      noctalia.enable = true;
    };

    wayland.windowManager.niri = {
      enable = true;
      settings = {
        binds = {
          "Super".release.spawn-sh = [ "noctalia msg panel-toggle launcher" ];

          "Super+A".spawn = [ "kitty" ];

          "Super+F".spawn = [ "firefox" ];

          "Super+E".spawn = [ "thunar" ];

          "Super+L".spawn-sh = [ "noctalia msg session lock" ];
        };

        spawn-at-startup = [ "noctalia" ];

        clipboard.disable-primary = { };
      };
    };
  };
}
