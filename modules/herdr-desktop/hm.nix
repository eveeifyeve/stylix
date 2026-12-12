{ mkTarget, lib, ... }:
mkTarget {
  config = [
    (
      {
        colors,
        fonts,
        polarity,
      }:
      {
        programs.herdr.desktop = {
          themes.stylix = with colors.withHashtag; {
            background = base00;
            foreground = base05;
            selection = base02;
            cursor = base05;
            ansi = [
              base00
              base08
              base0B
              base0A
              base0D
              base0E
              base0C
              base05
              base03
              base08
              base0B
              base0A
              base0D
              base0E
              base0C
              base07
            ];
            colors = {
              accent = base0D;
              ring = base0D;
              border = base02;
              input = base02;
              selected = base02;
              muted = base04;
              dim = base03;
              idle = base04;
              unknown = base04;
              working = base0A;
              blocked = base08;
              done = base0B;
            };

          };

          settings = {
            theme = "stylix";
            font = fonts.monospace.name;
            ui_font = fonts.sansSerif.name;
          }
          // (lib.optionalAttrs (polarity != "either") { appearance = polarity; });
        };
      }
    )
  ];
}
