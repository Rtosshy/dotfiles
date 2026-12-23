{ inputs, ... }:

let
  omniwm = inputs.omniwm.lib;
  overrides = builtins.fromTOML (builtins.readFile ./overrides.toml);
in
{
  # programs.omniwm は Home Manager 内蔵版をこのモジュールが置き換える
  # (upstream 側が disabledModules で無効化している)。
  imports = [ inputs.omniwm.homeManagerModules.default ];

  programs.omniwm = {
    enable = true;

    # overrides.toml に書いたキーだけが、パッケージ版に同梱された OmniWM の
    # 完全な defaults へ深いマージで重なる。hotkeys は id 単位でマージされ、
    # 未知の id は評価時に落ちる。OmniWM は不完全な settings.toml を
    # ファイルごと破棄するが、その完全形の追従は flake 側の仕事になった。
    settings = overrides // {
      hotkeys = omniwm.hotkeys overrides.hotkeys;
    };
  };
}
