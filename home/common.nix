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

    # VCS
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

    # Development languages & package managers
    nodejs_24
    bun
    pnpm
    uv
  ];

  # Stage 2: config files under home-manager.

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "nujaw";
        email = "54585875+nujaw@users.noreply.github.com";
      };
      credential = {
        "https://github.com".helper = [ "" "!gh auth git-credential" ];
        "https://gist.github.com".helper = [ "" "!gh auth git-credential" ];
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.starship.enable = true;

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.local/share/mise/shims"
  ];

  programs.zsh = {
    enable = true;
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      T3CODE_TELEMETRY_ENABLED = "false";
      T3CODE_OTEL_SDK_DISABLED = "true";
    };
    initContent = ''
      export PATH="$HOME/.local/bin:$PATH"
      eval "$(mise activate zsh)"
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

      export NVM_DIR="$HOME/.nvm"
      [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
      [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
    '';
  };
}
