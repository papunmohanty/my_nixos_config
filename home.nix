{ config, pkgs, inputs, ...  }:

{
  home.username = "pmo";
  home.homeDirectory = "/home/pmo";
  home.stateVersion = "26.05";
  programs.quickshell = {
    enable = true;
  };
  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use hyprland on nixos btw";
    };
    profileExtra = ''
      if uwsm check may-start; then
        exec uwsm start hyprland-uwsm.desktop
      fi
    '';
    initExtra = ''
      if [[ $- == *i* ]]; then
        export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
        eval "$(starship init bash)"
        fastfetch
      fi
    '';
  };
  programs.starship = {
    enable = true;
    enableBashIntegration = true;
  };
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    font-awesome
    material-symbols
  ];
  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [ "~/.config/hypr/wallpapers/wallpaper1.jpg" ];
      wallpaper = [ "Virtual-1, ~/.config/hypr/wallpapers/wallpaper1.jpg" ];
    };
    package = inputs.hyprpaper.packages.${pkgs.stdenv.hostPlatform.system}.hyprpaper;
  };
  home.file.".config/hypr".source = ./config/hypr;
  home.file.".config/starship".source = ./config/starship;
  home.file.".config/vim".source = ./config/vim;
  home.file.".config/quickshell".source = ./config/quickshell;
}
