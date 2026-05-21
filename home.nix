{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim

    # ./modules/hyprland.nix
    ./modules/kitty.nix
    ./modules/fish.nix
    ./modules/fastfetch.nix
    ./modules/nixvim.nix
  ];

  home.username = "nixuzi";
  home.homeDirectory = "/home/nixuzi";

  home.stateVersion = "25.11";

  home.file.".config/kwalletrc".text = ''
    [Wallet]
    Enabled=false
  '';

  home.packages = with pkgs; [
    alacritty
    lsd
    exfat
    ntfs3g
    btop
    unzip
    zip
    imagemagick
    # kdePackages.spectacle

    python3
    ruby
    lua
    luarocks
    gcc
    gdb
    binutils
    gnumake
    cmake
    rustup
    nodejs_24
    bun

    tree-sitter
    fzf
    vimPlugins.LazyVim

    xclip
    wl-clipboard
    cliphist
    dunst
    satty
    pavucontrol
    networkmanagerapplet
    waybar
    fuzzel
    hyprpaper
    hyprshot
    hyprpicker

    mpv
    imv
    yazi
    discord
    steam
    telegram-desktop

    godot_4
  ];

  services.cliphist = {
    enable = true;
    allowImages = true;
  };
}
