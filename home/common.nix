{ pkgs, ... }:
{
  # Let home-manager manage itself
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    # Search & file utilities
    ripgrep
    fd
    fzf
    zoxide
    bat
    eza
    jq
    dust
    delta

    # VCS
    git
    git-lfs
    gh
    ghq
    lazygit

    # Essentials
    tmux
    curl
    direnv
    nix-direnv
    comma # `, <command>` runs a package without installing it
    trash-cli

    # Editor (config stays LazyVim, unmanaged here)
    neovim

    # Shell prompt (zsh)
    starship

    # Development languages & package managers
    nodejs_24
    bun
    pnpm
    uv
  ];
}
