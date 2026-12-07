{inputs, ...}: {
  imports = ["${inputs.nixos-dotfiles}/hosts/common/features/nix/gc.nix"]; # the store shares the disk of de0 with every agentbox, so `min-free` alone reacts only when de0 is nearly full
}
