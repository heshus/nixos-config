{ username, ... }:

{
  systemd.tmpfiles.rules = [
    "L+ /home/${username}/Documents - - - - /home/${username}/docs/доки"
    "L+ /home/${username}/Pictures - - - - /home/${username}/docs/архив/Изображения"
  ];
}
