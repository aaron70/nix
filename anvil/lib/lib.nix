{
  self,
  config,
  lib,
  ...
}:
with lib; {
  flake.lib.getMonitor = monitors: at: default:
    if length monitors > at
    then elemAt monitors at
    else default;
  flake.lib.getMonitorName = monitors: at: default: converter: let
    m = self.lib.getMonitor monitors at null;
  in
    if m == null
    then default
    else converter m;
}
