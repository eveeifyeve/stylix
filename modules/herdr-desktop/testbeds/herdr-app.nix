{ lib, pkgs, ... }: {
  stylix.testbed.ui.application = {
    name = "herdr-app";
    package = pkgs.herdr-desktop;
  };

  home-manager.sharedModules = lib.singleton {
    programs.herdr.desktop.enable = true;
  };
}
