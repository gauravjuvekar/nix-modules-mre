{ config, lib, ...}:
let
  cfg = config.myModule;
in
{
  options.myModule = {
    isA = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
    isB = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
    isAorB = lib.mkOption {
      type = lib.types.bool;
      default = cfg.isA || cfg.isB;
    };
    isAandB = lib.mkOption {
      type = lib.types.bool;
      default = cfg.isA && cfg.isB;
    };
  };
}
