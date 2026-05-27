let
    pkgs = import <nixpkgs> {};
    unstable = import (pkgs.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        rev = "7df7ff7d8e00218376575f0acdcc5d66741351ee";
        hash = "sha256-gTrEEp5gEspIcCOx9PD8kMaF1iEmfBcTbO0Jag2QhQs=";
    }){ config = pkgs.config; };
in pkgs.mkShell {
    packages = with pkgs; [
        uv
        ruff
        oauth2l
        tailwindcss_4
        watchexec
        # bug in podman-compose 1.3 with path resolution in the -f flag
        # once >1.3 is on stable can unpin from unstable
        unstable.podman-compose
        unstable.pyrefly
        (python313.withPackages (ps: with ps; [
            tkinter
        ]))
    ];
    shellHook = with pkgs; ''
        # This exposes libstdc++ to the google libraries in the nix shell
        export LD_LIBRARY_PATH=${stdenv.cc.cc.lib}/lib/

        source .venv/bin/activate || alias venv="source .venv/bin/activate"
        alias tw="tailwindcss -i config.tailwind.css -o static/global.css"

        git config core.hooksPath .githooks
        source .env
    '';
}
