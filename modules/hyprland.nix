{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
      "$terminal" = "kitty";
      "$fileManager" = "kitty -e yazi";
      "$menu" = "fuzzel";
      "$browser" = "brave";

      # MONITOR
      monitor = [
        "DP-1,2560x1440,0x0,1"
	"HDMI-A-1,1366x768,530x1440,1"
      ];

      # AUTOSTART
      exec-once = [
        "waybar"
	"dunst"
	"wl-paste --type text --watch cliphist store"
	"wl-paste --type image --watch cliphist store"
	# "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
      ];

      # ENVIRONMENT
      general = {
        gaps_in = 5;
	gaps_out = 10;
	border_size = 2;

	# col = {
	"col.active_border" = "rgba(b7bdf8ee)";
	"col.inactive_border" = "rgba(595959aa)";
	# };

	resize_on_border = false;
	allow_tearing = false;
      };
      decoration = {
	rounding = 10;
	rounding_power = 2;

	active_opacity = 1.0;
	inactive_opacity = 1.0;

	shadow = {
	  enabled = true;
	  range = 4;
	  render_power = 3;
	  color = "rgba(1a1a1aee)";
	};

	blur = {
	  enabled = true;
	  size = 3;
	  passes = 1;
	  vibrancy = 0.1696;
	};
      };
      animations = {
	enabled = "no";
      };
      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };
      master = {
        new_status = "master";
      };
      misc = {
	force_default_wallpaper = -1;
	disable_hyprland_logo = false;
      };

      # INPUT
      device = [
        {
          name = "epic-mouse-v1";
          sensitivity = -0.5; # Nilai float/desimal tanpa tanda kutip
        }
        {
          name = "wacom-intuos-pt-s-pen";
          output = "DP-1";     # String wajib pakai tanda kutip
        }
      ];

      # KEYBINDING
      bind = [
        "$mod, RETURN, exec, $terminal"
	"$mod, Q, killactive"
	"$mod, E, exec, $fileManager"
	"$mod, B, exec, $browser"
	"$mod, W, togglefloating"
	"$mod, SPACE, exec, $menu"

	# SCREENSHOT
	"$mod, S, exec, hyprshot -m output --raw | satty --filename -"
	"$mod SHIFT, S, exec, hyprshot -m region -z --raw | satty --filename -"

	# CLIPBOARD
	"$mod, V, exec, cliphist list | fuzzel --dmenu --config ~/.config/fuzzel/clipboard.ini | cliphist decode | wl-copy"

	# COLOR PICKER
	"$mod, C, exec, hyprpicker -a"

	# MOVEFOCUS
	"$mod, H, movefocus, l"
	"$mod, L, movefocus, r"
	"$mod, K, movefocus, u"
	"$mod, J, movefocus, d"

	# RESIZE WINDOW
	"$mod SHIFT, H, resizeactive, -30 0"
	"$mod SHIFT, L, resizeactive, 30 0"
	"$mod SHIFT, K, resizeactive, 0 -30"
	"$mod SHIFT, J, resizeactive, 0 30"

	# MOVEWINDOW
	"$mod SHIFT CTRL, left, swapwindow, l"
	"$mod SHIFT CTRL, right, swapwindow, r"
	"$mod SHIFT CTRL, up, swapwindow, u"
	"$mod SHIFT CTRL, down, swapwindow, d"

	# FULLSCREEN
	"SHIFT, F11, fullscreen, 0"
      ]
      ++(
        builtins.concatLists (builtins.genList (i:
	  let ws = i + 1;
	  in [
	    "$mod, code:1${toString i}, workspace, ${toString ws}"
	    "$mod SHIFT, code:1${toString i}, movetoworkspace, ${toString ws}"
	  ]
	)
	9)
      );

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      # WORKSPACE
      workspace = [
        "1, monitor:DP-1, default:true"
	"2, monitor:DP-1"
	"3, monitor:DP-1"
	"3, layoutopt:direction:right"
	"4, monitor:DP-1"
	"5, monitor:HDMI-A-1, gapsin:2, gapsout:3"
	"6, monitor:HDMI-A-1, gapsin:2, gapsout:3"
	"7, monitor:HDMI-A-1, gapsin:2, gapsout:3"
        "8, monitor:HDMI-A-1"
        "9, monitor:DP-1"
        "10, monitor:DP-1"
      ];

	#      # WINDOW RULE
	#      windowrule = [
	# # PAVUCONTROL
	#        "float, class:(^org.pulseaudio.pavucontrol$)"
	#
	# # STEAM
	# "float, class:(^steam$)"
	# "tile, class:(^steam$) title:(^Steam$)"
	#
	# # DISCORD
	# "workspace 5, class:(^discord$)"
	# "center, class:(^discord$)"
	#
	# # INKSCAPE
	# "float, class:(^org.inkscape.Inkscape$)"
	# "tile, class:(^org.inkscape.Inkscape$) title:(^.*Inkscape.*$)"
	#
	# # SATTY
	# "float, class:(^com.gabm.satty$)"
	#
	# # GIMP
	# "float, class:(^file-png$) title:(^Export.*$)"
	#
	# # LOVE
	# "workspace 1, class:(^love$)"
	# "float, class:(^love$)"
	#      ];
	#    };

    # plugins = [
    #   inputs.hyprland-plugins.packages.${pkgs.stdenv.hostPlatform.system}.<plugin>
    # ];
  };
}
