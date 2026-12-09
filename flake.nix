{
  description = "jupyter notebook";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        pythonEnv = pkgs.python313.withPackages (
          ps: with ps; [
            jupyter
            jupyterlab
            ipykernel
            numpy
            pandas
            matplotlib
            scipy
            scikit-learn
            tensorflow
            keras
          ]
        );
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pythonEnv
          ];

          shellHook = ''
            echo "Jupyter ready"
            echo "Run 'jupyter notebook' or 'jupyter lab'"
          '';
        };
      }
    );
}
