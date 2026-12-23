_: {
  programs.fish.enable = true;

  # Other modules still write into fish/functions (e.g. lazygit's `lg`),
  # so link file by file instead of owning the whole directory.
  xdg.configFile = {
    "fish/functions" = {
      source = ./functions;
      recursive = true;
    };
    "fish/conf.d" = {
      source = ./conf.d;
      recursive = true;
    };
  };
}
