{ lib, ... }: {
  name = "Herdr App";
  homepage = "https://github.com/herdrdev/herdr-app";
  maintainers = [ lib.maintainers.eveeifyeve ];
  description = ''
    This target themes the Herdr desktop (`pkgs.herdr-desktop`) via Home
    Manager `programs.herdr.desktop`. It requires
    `programs.herdr.desktop.enable = true`, which also installs herdr-core.
    Colors and fonts are supported. `settings.json` is merged, never
    replaced, via the module's `mutableSettings` merger: app-owned keys such
    as `zoom`, `sounds`, and `layouts.*` are preserved, while Stylix keys are
    re-asserted; values set in `stylix.targets.herdr-app.settings` win over
    the Stylix defaults. Opacity is not supported, as upstream exposes
    `terminal_opacity` only on layout nodes, not in `settings.json`.
  '';
}
