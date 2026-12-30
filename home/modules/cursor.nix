
{ osConfig, ... }:

let
  cursor = osConfig.my.cursor;
in
{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    name = cursor.name;
    package = cursor.package;
    size = cursor.size;
  };

  home.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
  };

  systemd.user.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
  };
}
