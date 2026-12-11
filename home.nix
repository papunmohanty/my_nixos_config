{ config, pkgs, inputs, ...  }:

{
  home.username = "pmo";
  home.homeDirectory = "/home/pmo";
  home.stateVersion = "26.05";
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
        fastfetch
      fi
    '';
  };
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    font-awesome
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
}
