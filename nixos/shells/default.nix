{nixpkgs}:
nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (
  system: let
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    c = pkgs.mkShell {
      packages = with pkgs; [
        clang
        clang-tools
        gnumake
        gdb
        valgrind
      ];
    };

    dotnet = pkgs.mkShell {
      packages = with pkgs; [
        dotnet-sdk_10
        roslyn-ls
        csharpier
        netcoredbg
      ];

      env = {
        DOTNET_ROOT = "${pkgs.dotnet-sdk_10}";
        DOTNET_CLI_TELEMETRY_OPTOUT = "1";
      };
    };

    elixir = pkgs.mkShell {
      packages = with pkgs; [
        beamPackages.elixir
        beamPackages.elixir-ls
      ];
    };

    golang = pkgs.mkShell {
      packages = with pkgs; [
        go
        gotools
        gopls
        golangci-lint
      ];
    };

    haskell = pkgs.mkShell {
      packages = with pkgs; [
        ghc
        haskell-language-server
        cabal-install
        fourmolu
      ];
    };

    latex = pkgs.mkShell {
      packages = with pkgs; [
        texliveFull
        texlab
        tex-fmt
        pdfpc
      ];
    };

    nodejs = pkgs.mkShell {
      packages = with pkgs; [
        typescript
        nodejs
        pnpm
      ];
    };

    rust = pkgs.mkShell {
      packages = with pkgs; [
        cargo
        rustc
        rust-analyzer
        clippy
        rustfmt
        openssl
        pkg-config
        clang
      ];
    };
  }
)
