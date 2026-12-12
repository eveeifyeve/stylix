{ lib, ... }: {
  stylix.testbed.ui.command = {
    text = "herdr";
    useTerminal = true;
  };

  home-manager.sharedModules = lib.singleton { programs.herdr.enable = true; };
}
