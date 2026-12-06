{ username, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = username;
      user.email = "179923322+${username}@users.noreply.github.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.pager = "less -FRX";
    };
    ignores = [ ".direnv" "result" ];
  };
}
