{
  description = "RISC-V processor writen in verilog";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils"; 
  };

  outputs = { self, nixpkgs, flake-utils }: 
    flake-utils.lib.eachDefaultSystem (system:
      let 
        pkgs = import nixpkgs { inherit system; };
      in rec {
        devShell = pkgs.pkgsCross.riscv64-embedded.mkShell {
          packages = [
            pkgs.iverilog
            pkgs.gtkwave
            pkgs.gnumake
          ];
        };
      }
    );
}
