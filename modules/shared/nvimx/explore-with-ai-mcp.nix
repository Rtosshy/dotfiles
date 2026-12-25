# MCP server of explore-with-ai.nvim. Built from the plugin source pinned in
# nvimx-lock, so the server and the Lua side always come from the same commit.
{
  pkgs,
  nvimx,
  lockDir,
}:

let
  plugin = import "${nvimx}/nix/lib/sources.nix" { inherit lockDir; } "explore-with-ai-nvim";
  version = "0-unstable-${plugin.shortRev}";
in
pkgs.buildGoModule {
  pname = "explore-with-ai-mcp";
  inherit version;
  src = "${plugin}/mcp";

  # Update when mcp/go.mod or mcp/go.sum changes upstream: set this to
  # lib.fakeHash, build, and copy the hash from the error.
  vendorHash = "sha256-dt1Fpzd+dkN6iqG6h9xhcgw3dDTZe9uvgDesoC3iJAQ=";

  subPackages = [ "cmd/explore-with-ai-mcp" ];
  ldflags = [
    "-X github.com/Rtosshy/explore-with-ai.nvim/mcp/internal/server.Version=${version}"
  ];

  meta.mainProgram = "explore-with-ai-mcp";
}
