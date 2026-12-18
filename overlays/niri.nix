{
  nixpkgs.overlays = [
    (final: prev: {
      niri = prev.niri.overrideAttrs (
        finalAttrs: old: {
          version = "26.04-unstable";

          src = final.fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "87b894424e1e190517690de099542679a0eddb97";
            hash = "sha256-HBdZ+IRbdb74XDYTrJYAf0iVL8wj6y48eXt6D/otzes=";
          };

          cargoDeps = final.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) src;
            hash = "sha256-al1roOd4uqpldF7vlPK9BO2KUZ7xvMpq1VMsr88cM0k=";
          };

          env = (old.env or { }) // {
            NIRI_BUILD_COMMIT = finalAttrs.src.rev;
          };

          # the version check may not match an unreleased build
          doInstallCheck = false;
        }
      );
    })
  ];
}
