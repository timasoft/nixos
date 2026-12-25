{
  config,
  lib,
  pkgs,
  rustingstrataPkg,
  ...
}:

let
  cfg = config.services.rustingstrata;
  stateDir = "/var/lib/rustingstrata";

  serveArgs = [
    "--model"
    cfg.model
    "--ctx"
    (toString cfg.ctx)
    "--kv"
    cfg.kv
  ]
  ++ lib.optionals (cfg.mtpModel != "") [
    "--mtp-model"
    cfg.mtpModel
  ]
  ++ lib.optionals (cfg.mtpDrafts != null) [
    "--mtp"
    (toString cfg.mtpDrafts)
  ]
  ++ lib.optionals (cfg.mmproj != "") [
    "--mmproj"
    cfg.mmproj
  ]
  ++ [
    "--device"
    (lib.concatMapStringsSep "," toString cfg.gpus)
    "--alias"
    cfg.modelName
  ]
  ++ cfg.engineArgs;

  # `calibration_path()` in the engine: cache_dir()/strata-<model stem>[-<backend>][-dev<a-b>].json,
  # one file per model, backend and device order, so only this model's result skips the run.
  modelStem = lib.removeSuffix ".gguf" (baseNameOf cfg.model);
  auxName = if cfg.mtpModel == "" then "" else baseNameOf cfg.mtpModel;
  calibFiles =
    map
      (
        backend:
        "${stateDir}/.cache/rusting_strata/strata-${modelStem}"
        + lib.optionalString (backend != "cuda") "-${backend}"
        +
          lib.optionalString (lib.length cfg.gpus > 1)
            "-dev${lib.concatMapStringsSep "-" toString cfg.gpus}"
        + ".json"
      )
      [
        "cuda"
        "vulkan"
      ];

  # A workload depth of 4096 or more is required, otherwise
  # the chunk search is dropped as every size ties the default.
  calibrateArgs = [
    "--model"
    cfg.model
    "--ctx"
    (toString cfg.ctx)
    "--kv"
    cfg.kv
    "--pp"
    "512,4096"
    "--device"
    (lib.concatMapStringsSep "," toString cfg.gpus)
  ]
  ++ lib.optionals (cfg.mtpModel != "") [
    "--mtp-model"
    cfg.mtpModel
  ];

  nvidiaLibs = lib.makeLibraryPath [ config.hardware.nvidia.package.out ];

in
{
  options.services.rustingstrata = {
    enable = lib.mkEnableOption "RustingStrata inference server";

    host = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
      description = "Address to bind to.";
    };

    port = lib.mkOption {
      type = lib.types.port;
      default = 8080;
      description = "Port to listen on.";
    };

    model = lib.mkOption {
      type = lib.types.str;
      description = "The GGUF the engine loads (--model).";
    };

    modelName = lib.mkOption {
      type = lib.types.str;
      default = "rustingstrata";
      description = "Name the API reports (--alias).";
    };

    ctx = lib.mkOption {
      type = lib.types.int;
      default = 131072;
      description = "GPU context length in tokens (--ctx).";
    };

    kv = lib.mkOption {
      type = lib.types.enum [
        "f16"
        "q8"
        "q4"
        "q2"
      ];
      default = "q4";
      description = "KV cache format (--kv).";
    };

    mtpModel = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Standalone MTP draft head GGUF; no speculative decoding when empty.";
    };

    mtpDrafts = lib.mkOption {
      type = lib.types.nullOr lib.types.int;
      default = null;
      description = ''
        MTP drafts per step (--mtp). Left null the flag is not passed, so the engine uses the
        count its calibration measured, else its own default. Set it to pin the depth; strata's
        --spec is the same depth.
      '';
    };

    mmproj = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Vision projector; no picture reader when empty.";
    };

    calibrate = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Tune chunk size, draft count and the short-prompt threshold once, before the first
        start, and keep the result for this model in the engine's cache dir.
      '';
    };

    gpus = lib.mkOption {
      type = lib.types.listOf lib.types.int;
      default = [ 0 ];
      description = "Cards the engine may use, as nvidia-smi numbers them (--device). More than one splits the layers over them; --split in engineArgs weights the share.";
    };

    engineArgs = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Extra serve arguments, one per element.";
      example = [
        "--parallel"
        "2"
        "--pin"
      ];
    };

    env = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = { };
      description = "Environment for the engine.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ rustingstrataPkg ];
    environment.variables.STRATA_URL = "http://${cfg.host}:${toString cfg.port}";

    users.groups.rustingstrata = { };

    users.users.rustingstrata = {
      isSystemUser = true;
      group = "rustingstrata";
      home = stateDir;
    };

    systemd.services.rustingstrata = {
      description = "RustingStrata inference server (${cfg.modelName})";

      # The engine asks the driver for the card's compute capability,
      # and the unit's default PATH has no driver tools.
      path = [ config.hardware.nvidia.package.bin ];

      conflicts = [ "strata.service" ];

      wants = lib.optional cfg.calibrate "rustingstrata-calibrate.service";
      after = lib.optional cfg.calibrate "rustingstrata-calibrate.service";

      serviceConfig = {
        ExecStart = "${rustingstrataPkg}/bin/rustingstrata serve --addr ${cfg.host}:${toString cfg.port} --gpu ${lib.escapeShellArgs serveArgs}";

        User = "rustingstrata";
        Group = "rustingstrata";
        StateDirectory = "rustingstrata";
        StateDirectoryMode = "0770";

        Environment = [ "LD_LIBRARY_PATH=${nvidiaLibs}" ];

        DevicePolicy = "closed";
        DeviceAllow = [
          "/dev/nvidiactl"
          "/dev/nvidia-uvm"
        ]
        ++ map (i: "/dev/nvidia${toString i}") cfg.gpus;

        Restart = "on-failure";
        RestartSec = 30;
      };
    };

    systemd.services.rustingstrata-calibrate = lib.mkIf cfg.calibrate {
      description = "RustingStrata calibration (${cfg.modelName})";

      conflicts = [ "strata.service" ];
      unitConfig.RequiresMountsFor = [
        (builtins.dirOf cfg.model)
      ]
      ++ lib.optional (cfg.mtpModel != "") (builtins.dirOf cfg.mtpModel);

      # Same reason as the server: the engine asks the driver for the card's compute capability
      # and the unit's default PATH has no driver tools.
      path = [ config.hardware.nvidia.package.bin ];

      serviceConfig = {
        Type = "oneshot";
        User = "rustingstrata";
        Group = "rustingstrata";
        StateDirectory = "rustingstrata";
        StateDirectoryMode = "0770";
        Environment = [ "LD_LIBRARY_PATH=${nvidiaLibs}" ];
        TimeoutStartSec = "90min";

        ExecStart = pkgs.writeShellScript "rustingstrata-calibrate" ''
          aux=${lib.escapeShellArg auxName}
          for f in ${lib.escapeShellArgs calibFiles}; do
            [ -f "$f" ] || continue
            # The engine only applies a draft count measured with this same draft file.
            if [ -z "$aux" ] || grep -qF "\"$aux\"" "$f"; then
              echo "already calibrated: $f"
              exit 0
            fi
            echo "recalibrating: $f was measured with another draft head"
          done
          exec ${rustingstrataPkg}/bin/rustingstrata calibrate ${lib.escapeShellArgs calibrateArgs}
        '';
      };
    };
  };
}
