{
  nix.settings = let
    inherit ((import ../../../flake.nix)) nixConfig;
  in
    {
      experimental-features = [
        # keep-sorted start
        "flakes"
        "nix-command"
        # keep-sorted end
      ];
    }
    // nixConfig;

  # the store is de0's, shared by every agentbox and mounted read-only, so nix goes through de0's daemon, which builds, substitutes and collects garbage for all of them
  systemd = {
    services.nix-daemon.enable = false;
    sockets.nix-daemon.enable = false;
  };
}
