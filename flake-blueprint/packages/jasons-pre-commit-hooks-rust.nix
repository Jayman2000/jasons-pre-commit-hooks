# SPDX-License-Identifier: CC0-1.0
# SPDX-FileCopyrightText: 2025–2026 Jason Yundt <jason@jasonyundt.email>
{
  inputs,
  pname,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage (
  finalAttrs:
  let
    inherit (pkgs.lib.strings) escapeNixString;
    cargoTOMLData = pkgs.lib.trivial.importTOML "${finalAttrs.src}/Cargo.toml";
  in
  {
    pname =
      assert pkgs.lib.asserts.assertMsg (pname == cargoTOMLData.package.name)
        "pname (${escapeNixString pname}) and Rust package name (${escapeNixString cargoTOMLData.package.name}) don’t match";
      pname;
    inherit (cargoTOMLData.package) version;

    src =
      let
        root = ../..;
      in
      pkgs.lib.fileset.toSource {
        inherit root;
        fileset = pkgs.lib.fileset.unions [
          (root + /.cargo)
          (root + /Cargo.toml)
          (root + /Cargo.lock)
          (root + /src)
        ];
      };
    cargoHash = "sha256-QxYN9+cdjQsCeEuN5s6wjX1gaA+eIRa/C+NrUx00L7U=";

    nativeBuildInputs = [ pkgs.perl ];

    passthru.tests.matchingMSRV = inputs.jasons-nix-flake-style-guide.lib.mkMatchingMSRVTest {
      inherit pkgs;
      packageThatsBeingTested = finalAttrs.finalPackage;
    };
  }
)
