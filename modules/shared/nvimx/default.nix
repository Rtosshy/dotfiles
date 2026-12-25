{
  pkgs,
  nvimx,
  ...
}:

let
  lockDir = ./nvim/nvimx-lock;

  languageServers = with pkgs; [
    lua-language-server
    pyright
    gopls
    kotlin-language-server
    terraform-ls
    rust-analyzer
    nixd
    haskell-language-server
    clang-tools
    vtsls
    astro-language-server
    # astro-ls fallback tsdk when the project has no usable local typescript.
    # TypeScript 7 (Go) lacks tsserverlibrary.js, so pin v5 here.
    typescript_5
  ];

  # External commands invoked by conform.nvim.
  formatters = with pkgs; [
    prettier
  ];

  # External commands invoked by diagram.nvim / image.nvim.
  diagramTools = with pkgs; [
    d2
    imagemagick
  ];

  extraPackages = languageServers ++ formatters ++ diagramTools;

  treesitterGrammars = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
    astro
    bash
    c
    cpp
    css
    fish
    go
    haskell
    html
    javascript
    json
    lua
    nix
    rust
    terraform
    tsx
    typescript
    yaml
  ];

  nvimConfig = pkgs.runCommandLocal "nvimx-config" { } ''
    mkdir -p "$out"
    cp -R ${./nvim}/. "$out/"

    mkdir -p "$out/assets"
    ln -s ${../../../assets/frames} "$out/assets/frames"

    mkdir -p "$out/parser"
    ${pkgs.lib.concatMapStringsSep "\n" (
      grammar: ''ln -s ${grammar}/parser/*.so "$out/parser/"''
    ) treesitterGrammars}
  '';

  exploreWithAiMcp = import ./explore-with-ai-mcp.nix { inherit pkgs nvimx lockDir; };
in
{
  home.packages = [ exploreWithAiMcp ];

  programs.nvimx = {
    enable = true;
    configDir = nvimConfig;
    inherit lockDir extraPackages;
    env = import ./env.nix {
      inherit
        pkgs
        nvimx
        lockDir
        extraPackages
        ;
    };

    lock = {
      projectDir = "~/ghq/github.com/Rtosshy/dotfiles";
      configDirRelative = "modules/shared/nvimx/nvim";
      lockDirRelative = "modules/shared/nvimx/nvim/nvimx-lock";
    };
  };
}
