{ osConfig, ... }:

let
  cursor = osConfig.my.cursor;
in
{
  # XCursor для GTK/X11/XWayland
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    name = cursor.name;
    package = cursor.package;
    size = cursor.size;
  };

  home.packages = [ cursor.hypr.package ];

  home.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
    HYPRCURSOR_THEME = cursor.hypr.name;
    HYPRCURSOR_SIZE = toString cursor.size;
  };

  systemd.user.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
    HYPRCURSOR_THEME = cursor.hypr.name;
    HYPRCURSOR_SIZE = toString cursor.size;
  };
}
