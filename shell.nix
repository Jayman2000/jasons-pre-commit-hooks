let
  # This is the tip of nixos-26.11 at the moment.
  nixpkgsCommit = "1fbe61b5b2777efca71359c92e61e1a638760997";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "0vv3cwqzms32d2qhqdjp9dk935w166qyd1fs3hi7y74p761654dw";
  };
  pkgs = import nixpkgsDirectory { };
in
pkgs.mkShell {
  name = "shell-for-working-on-jpch-cargo-config-toml-bug-reproduction";
  hardeningDisable = [ "fortify" ];
  packages = with pkgs; [
    python315
    rustup
  ];
  UV_NO_BINARY = 1;
}
