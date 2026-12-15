{ ... }:
{
  imports = [ ../home/common.nix ];

  # Taken from the environment so no user name is written in the repo.
  # Applying therefore needs: home-manager switch --impure --flake .#wsl
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  home.stateVersion = "25.05";
}
