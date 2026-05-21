{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
   
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 9;
    };

    settings = {
      shell = "fish";

      # Font Styles
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";

      # Cursor
      cursor_shape = "beam";
      cursor_blink_interval = 0;

      # Scrollback
      scrollback_lines = 10000;

      # Performance
      enable_audio_bell = "no";
      repaint_delay = 10;
      input_delay = 3;
      sync_to_monitor = "yes";

      # Window Customization (Hanya ditulis satu kali di sini)
      background_opacity = "0.9";

      # Color Scheme
      foreground = "#cad3f5";
      background = "#24273a";
      selection_foreground = "#24273a";
      selection_background = "#f4dbd6";

      cursor = "#f4dbd6";
      cursor_text_color = "#24273a";

      url_color = "#f4dbd6";

      active_border_color = "#b7bdf8";
      inactive_border_color = "#6e738d";

      bell_border_color = "#eed49f";

      # Tab Bar Colors
      active_tab_foreground = "#cad3f5";
      active_tab_background = "#1e2030";
      inactive_tab_foreground = "#cad3f5";
      inactive_tab_background = "#181926";
      tab_bar_background = "#181926";
    };
  };
}
