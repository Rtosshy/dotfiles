_: {
  programs.git = {
    enable = true;
    includes = [ { path = "${./gitconfig}"; } ];
  };

  xdg.configFile."git/ignore".source = ./ignore;
}
