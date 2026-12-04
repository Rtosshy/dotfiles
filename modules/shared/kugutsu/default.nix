{ inputs, pkgs, ... }:
{
  imports = [ inputs.kugutsu.homeManagerModules.default ];

  programs.kugutsu = {
    enable = true;
    # Nixのサンドボックスには等幅フォントが無く、サイドバーのクリック系テスト
    # (workspace_view::tests) が3件落ちてビルドが止まるのでcheckを飛ばす
    package = inputs.kugutsu.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (_: {
      doCheck = false;
    });
    initLua = builtins.readFile ./init.lua;
  };
}
