{pkgs, ...}: {
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    neovim

    gcc
    tree-sitter

    lazygit
    delta
    trash-cli
    sqlite

    fd
    ripgrep

    lua-language-server
    stylua
    shfmt
    shellcheck
    marksman
    taplo
    bash-language-server
    biome
    uv

    antigravity-cli

    alejandra
    nixd
  ];
}
