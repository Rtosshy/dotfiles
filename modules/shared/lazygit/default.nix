{ lib, pkgs, ... }:
let
  # Same path the Home Manager module uses: macOS reads ~/Library/Application Support.
  configPath =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Application Support/lazygit/config.yml"
    else
      ".config/lazygit/config.yml";
in
{
  programs.lazygit.enable = true;

  # The module owns this path and disables it while `settings` is empty,
  # so force our native file in.
  home.file.${configPath} = {
    enable = lib.mkForce true;
    source = lib.mkForce ./config.yml;
  };
}
