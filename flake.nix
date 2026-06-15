{
  description = "dicebear development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        beam = pkgs.beam.packages.erlang_27;
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            beam.erlang
            beam.elixir_1_17
            pkgs.glibcLocales
            pkgs.just
          ];

          shellHook = ''
            export LOCALE_ARCHIVE=${pkgs.glibcLocales}/lib/locale/locale-archive
            export MIX_HOME="$PWD/.mix"
            export HEX_HOME="$PWD/.hex"
            export REBAR_CACHE_DIR="$PWD/.cache/rebar3"
          '';
        };
      }
    );
}
