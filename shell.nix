let
  # This is the tip of nixos-26.11 at the moment.
  nixpkgsCommit = "1a164748c5d5451df848db85587cb879247d700a";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "1h3shra99b1ncy6byn5sfz7i3rp6qm346rymrf7g7z3iv1g0vds8";
  };
  pkgs = import nixpkgsDirectory { };
in
pkgs.mkShell {
  name = "shell-for-working-on-jpch-cargo-config-toml-bug-reproduction";
  hardeningDisable = [ "fortify" ];
  packages = with pkgs; [
    pre-commit
    python315
    rustup
  ];
  UV_NO_BINARY = 1;
}
