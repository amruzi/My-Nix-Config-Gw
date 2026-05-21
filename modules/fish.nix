{ config, pkgs, ... }:

{
  home.sessionVariables = {
    ANDROID_HOME = "$HOME/Android/Sdk";
    ANDROID_SDK_ROOT = "$HOME/Android/Sdk";
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting
      fastfetch
      set -g fish_color_normal cad3f5
      set -g fish_color_command 8aadf4
      set -g fish_color_param f0c6c6
      set -g fish_color_keyword c6a0f6
      set -g fish_color_quote a6da95
      set -g fish_color_redirection f5bde6
      set -g fish_color_end f5a97f
      set -g fish_color_comment 8087a2
      set -g fish_color_error ed8796
      set -g fish_color_gray 6e738d
      set -g fish_color_selection --background=363a4f
      set -g fish_color_search_match --background=363a4f
      set -g fish_color_option a6da95
      set -g fish_color_operator f5bde6
      set -g fish_color_escape ee99a0
      set -g fish_color_autosuggestion 6e738d
      set -g fish_color_cancel ed8796
      set -g fish_color_cwd eed49f
      set -g fish_color_user 8bd5ca
      set -g fish_color_host 8aadf4
      set -g fish_color_host_remote a6da95
      set -g fish_color_status ed8796
      set -g fish_pager_color_progress 6e738d
      set -g fish_pager_color_prefix f5bde6
      set -g fish_pager_color_completion cad3f5
      set -g fish_pager_color_description 6e738d
    '';

    shellInit = ''
      fish_add_path /usr/lib/jvm/java-17-openjdk/bin
      fish_add_path $HOME/Android/Sdk/platform-tools
      fish_add_path $HOME/Android/Sdk/cmdline-tools/latest/
      fish_add_path $HOME/Android/Sdk/cmdline-tools/latest/bin
      fish_add_path $HOME/.local/bin/flutter/bin/
      fish_add_path $HOME/.cargo/bin
    '';

    shellAliases = {
      ls = "${pkgs.lsd}/bin/lsd"; # Memastikan lsd terpanggil dari store Nix
      mount-data2 = "sudo mkdir -p /run/media/amruzi/Data2 && sudo mount -t ntfs-3g /dev/sda1 /run/media/amruzi/Data2";
      note = "cd $HOME/Documents/MyNotes/ && nvim .";
      hyprcfg = "cd $HOME/.config/hypr/ && nvim .";
    };

  };
}
