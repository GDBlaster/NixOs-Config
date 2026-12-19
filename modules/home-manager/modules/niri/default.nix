{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkif (config.desktop == "niri") {
    programs = { noctalia.enable = true;

    niri = {
      enable = true;
    };
  };
}
