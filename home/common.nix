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

    # Shell (trial; login shell stays zsh for now)
    fish
    starship

    # Development languages & package managers
    nodejs_24
    bun
    pnpm
    uv
  ];

  # Fish on trial (login shell stays zsh). Prompt is hydro, like ryoppippi.
  # AI tools (claude / agy / omp) stay mise-managed.
  programs.fish = {
    enable = true;
    plugins = [
      {
        name = "hydro";
        src = pkgs.fishPlugins.hydro.src;
      }
    ];
    shellInit = ''
      fish_add_path $HOME/.nix-profile/bin
      fish_add_path $HOME/.local/bin
    '';
    interactiveShellInit = ''
      if test -x $HOME/.local/bin/mise
          $HOME/.local/bin/mise activate fish | source
      end

      if type -q zoxide
          zoxide init fish | source
      end
    '';
  };
}
