{ lib, ... }: {
  name = "Herdr";
  homepage = "https://herdr.dev";
  maintainers = [ lib.maintainers.eveeifyeve ];
  description = ''
    This target themes the Herdr TUI via its `theme.custom` color tokens.
    It requires Home Manager `programs.herdr.enable = true` and needs no
    manual setup. Only colors are supported — font and opacity come from
    the host terminal.
  '';
}
