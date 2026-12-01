{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.colima;
in
{
  # Docker CLI (bundles buildx and compose plugins). The daemon runs inside Colima's VM.
  home.packages = [ pkgs.docker-client ];

  # The upstream module's launchd PATH has no /usr/bin, so colima's `pgrep oahd`
  # check fails and it wrongly reports "Rosetta2 is not installed".
  # Same package list as the module, plus the macOS system dirs at the end.
  launchd.agents.colima-default.config.EnvironmentVariables.PATH = lib.mkForce (
    lib.makeBinPath [
      cfg.package
      cfg.perlPackage
      cfg.dockerPackage
      cfg.sshPackage
      cfg.coreutilsPackage
      cfg.curlPackage
      cfg.bashPackage
      cfg.kubectlPackage
      pkgs.darwin.DarwinTools
    ]
    + ":/usr/bin:/bin:/usr/sbin:/sbin"
  );

  services.colima = {
    enable = true;
    profiles.default = {
      isActive = true;
      isService = true;
      # Colima does not fill in defaults for keys missing from colima.yaml,
      # so every key that matters is spelled out here.
      settings = {
        cpu = 6;
        memory = 10;
        disk = 60;
        rootDisk = 20;
        arch = "host";
        runtime = "docker";
        hostname = null;
        autoActivate = true;
        vmType = "vz";
        mountType = "virtiofs";
        mountInotify = false;
        # Run amd64-only images via Rosetta.
        rosetta = true;
        binfmt = true;
        nestedVirtualization = false;
        cpuType = "host";
        portForwarder = "ssh";
        forwardAgent = false;
        sshConfig = true;
        sshPort = 0;
        # kind provides Kubernetes; keep Colima's built-in k3s off.
        kubernetes.enabled = false;
        network = {
          address = false;
          mode = "shared";
          interface = "en0";
          preferredRoute = false;
          dns = [ ];
          dnsHosts."host.docker.internal" = "host.lima.internal";
          hostAddresses = false;
          gatewayAddress = "192.168.5.2";
        };
        docker = { };
        # kind multi-node clusters hit "too many open files" at the default 128.
        provision = [
          {
            mode = "system";
            script = "sysctl -w fs.inotify.max_user_instances=512";
          }
        ];
        mounts = [ ];
        env = { };
      };
    };
  };
}
