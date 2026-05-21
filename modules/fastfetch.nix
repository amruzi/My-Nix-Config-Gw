{ config, pkgs, ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "NixOS_small";
        color = {
          "1" = "magenta";
          "2" = "cyan";
          "3" = "magenta";
          "4" = "cyan";
          "5" = "magenta";
          "6" = "cyan";
        };
        padding = {
          top = 1;
          left = 3;
        };
      };
      modules = [
        {
          type = "title";
          format = "{user-name}";
          color = 35;
        }
        {
          type = "separator";
          string = "──────────";
          color = 90;
        }
        {
          type = "os";
          key = "OS";
          keyColor = "blue";
          valueColor = "white";
        }
        {
          type = "board";
          key = "MoBo";
          keyColor = "cyan";
          valueColor = "white";
        }
        {
          type = "kernel";
          key = "Kernel";
          keyColor = "green";
          valueColor = "white";
        }
        {
          type = "cpu";
          key = "CPU";
          keyColor = "yellow";
          valueColor = "white";
        }
        {
          type = "gpu";
          key = "GPU";
          keyColor = "red";
          valueColor = "white";
        }
        {
          type = "memory";
          key = "Memory";
          keyColor = "magenta";
          valueColor = "white";
        }
        {
          type = "swap";
          key = "Swap";
          keyColor = "cyan";
          valueColor = "white";
        }
        {
          type = "uptime";
          key = "Uptime";
          keyColor = "blue";
          valueColor = "white";
        }
      ];
    };
  };
}
