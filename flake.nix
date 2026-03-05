{
  description = "Declarative Python demo";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        python = pkgs.python311;

        pythonEnv = python.withPackages (ps: [
          ps.numpy
        ]);

      in {
        devShells.default = pkgs.mkShell {
          packages = [
            pythonEnv
            pkgs.hello
          ];
        };

        packages.default = pkgs.python311Packages.buildPythonApplication {
          pname = "demo-app";
          version = "0.1.0";
          src = ./.;

          propagatedBuildInputs = [
            pkgs.python311Packages.numpy
          ];
        };
      });
}
