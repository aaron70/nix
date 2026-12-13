{
  lib,
  self,
  ...
}:
with lib; {
  flake.dotfiles.niri.default = {config, ...}: let
    terminal = getExe config.terminal;
    appLauncher = getExe config.appLauncher;
    browser = getExe config.browser;
    desktopShell = getExe config.desktopShell;
    monitorName = m: "${m.selectors.make} ${m.selectors.model} ${m.selectors.serial}";
    monitors = config.monitorsByPriority;
    primaryMonitor = self.lib.getMonitorName monitors 0 "DP-1" monitorName;
    secondMonitor = self.lib.getMonitorName monitors 1 primaryMonitor monitorName;
    thirdMonitor = self.lib.getMonitorName monitors 2 secondMonitor monitorName;
    monitorConfigurations =
      concatMapStringsSep "\n\n" (
        monitor: let
          name = monitorName monitor;
          mode = "${toString monitor.width}x${toString monitor.height}@${toString monitor.refreshRate}";
        in ''
          output "${name}" {
            ${
            if monitor.enabled
            then ""
            else "off"
          }
            mode "${mode}"
            position x=${toString monitor.x} y=${toString monitor.y}
            scale ${toString monitor.scale}
            variable-refresh-rate on-demand=true
            ${
            if monitor.primary
            then "focus-at-startup"
            else ""
          }

            hot-corners {
              bottom-right
            }
          }
        ''
      )
      config.monitors;
  in ''
    spawn-at-startup "xwayland-satellite"
    spawn-at-startup "${desktopShell}"

    ${monitorConfigurations}

    environment {
      DISPLAY ":0"
      ELECTRON_OZONE_PLATFORM_HINT "auto"
    }

    debug {
      honor-xdg-activation-with-invalid-serial
    }


    screenshot-path "~/Pictures/Screenshots/Screenshot_%Y-%m-%d_%H-%M-%S.png"
    prefer-no-csd
    hotkey-overlay {
      skip-at-startup
    }


    cursor {
      hide-when-typing
      hide-after-inactive-ms 1000
    }

    input {
      mod-key "${config.modKey}"
      mod-key-nested "${config.modKeyAlt}"
      warp-mouse-to-focus
      focus-follows-mouse max-scroll-amount="5%"

      keyboard {
        xkb {
          layout "us"
          variant ""
          options "compose:ralt"
        }
        numlock
      }

      touchpad {
        tap
        natural-scroll
        accel-speed 0.2
        scroll-factor 0.9
      }

      mouse {
        accel-speed -0.7
      }
    }

    layout {
      gaps 10
      center-focused-column "on-overflow"
      always-center-single-column
      default-column-width { proportion 0.5; }

      struts {
        left 10
        right 10
      }

      focus-ring {
        width 2
        active-color "#7fc8ff"
        inactive-color "#50505000"
      }

      border {
        off
        width 4
        active-color "#7aa2f7"
        inactive-color "#505050"
        urgent-color "#9b0000"
      }

      preset-column-widths {
        proportion 0.33333
        proportion 0.5
        proportion 0.66667
        proportion 1.0
      }

      preset-window-heights {
        proportion 0.33333
        proportion 0.5
        proportion 0.66667
        proportion 1.0
      }

      tab-indicator {
          gap 4
          length total-proportion=0.5
          position "left"
          place-within-column
          hide-when-single-tab
      }
    }

    animations {
      workspace-switch {
        off
      }
    }

    window-rule {
      open-maximized true
      geometry-corner-radius 2
      clip-to-geometry true

      draw-border-with-background false
      opacity 0.75
      variable-refresh-rate true
      // on-xdg-activate "focus" # NOTE: This isn't released yet

      background-effect {
        blur true
        xray true
      }

      popups {
        opacity 1.0
        background-effect {
          blur false
          xray false
        }
      }
    }

    window-rule {
      match is-focused=true
      opacity 0.85
    }

    window-rule {
      match title="^Picture-in-Picture$"

      open-floating true
      opacity 1.0
      // on-xdg-activate "set-urgent" # NOTE: This isn't released yet
    }

    // Remove transparency from youtube windows
    window-rule {
      match title=r#"(?i)youtube"#
      opacity 1.0
      background-effect {
        blur false
        xray false
      }
    }

    // Block out sensitive windows from screencast
    window-rule {
        match app-id=r#"^org\.keepassxc\.KeePassXC$"#
        match app-id=r#"^org\.gnome\.World\.Secrets$"#
        match title=r#"(?i)bit(-)?warden"#
        match title=r#"(?i)gmail"#

        block-out-from "screencast"
    }

    // Indicate screencasted windows with red colors.
    window-rule {
        match is-window-cast-target=true

        focus-ring {
            active-color "#f38ba8"
            inactive-color "#7d0d2d"
        }

        border {
            inactive-color "#7d0d2d"
        }

        shadow {
            color "#7d0d2d70"
        }

        tab-indicator {
            active-color "#f38ba8"
            inactive-color "#7d0d2d"
        }
    }

    window-rule {
        match at-startup=true app-id=r#"(?i)spotify"#
        open-on-workspace "multimedia"
        open-maximized true
    }

    window-rule {
        match at-startup=true app-id=r#"(?i)discord"#
        match at-startup=true app-id=r#"(?i)vesktop"#
        open-on-workspace "chat"
        open-maximized true
    }

    window-rule {
        match at-startup=true app-id=r#"(?i)steam"#
        open-on-workspace "gaming"
        open-maximized true
    }

    // Steam notifications
    window-rule {
        match app-id="steam" title=r#"^notificationtoasts_\d+_desktop$"#
        default-floating-position x=10 y=10 relative-to="bottom-right"
        open-floating true
    }

    // Steam games on fullscreen
    window-rule {
        match app-id=r#"^steam_app_.*$"#

        open-fullscreen true
        open-on-workspace "gaming"
    }

    // Noctalia backgroun on overview mode
    layer-rule {
      match namespace="^noctalia-backdrop"
      place-within-backdrop true
    }

    layer-rule {
      match namespace="^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$"

      background-effect {
        xray false
        blur false
      }

      popups {
        opacity 1.0
        // geometry-corner-radius 15

        background-effect {
            xray false
            blur false
        }
      }
    }


    workspace "terminal" {
      // open-on-output "${primaryMonitor}"  TODO: Uncomment this when the next release of niri 26.04 is released
      open-on-output "${primaryMonitor}"
    }
    workspace "browser" {
      open-on-output "${secondMonitor}"
      // open-on-output "${secondMonitor}" TODO: Uncomment this when the next release of niri 26.04 is release
    }
    workspace "chat" {
      open-on-output "${thirdMonitor}"
      // open-on-output "${thirdMonitor}" TODO: Uncomment this when the next release of niri 26.04 is release
    }
    workspace "multimedia" {
      open-on-output "${thirdMonitor}"
      // open-on-output "${thirdMonitor}" TODO: Uncomment this when the next release of niri 26.04 is release
    }
    workspace "gaming" {
      // open-on-output "${primaryMonitor}" TODO: Uncomment this when the next release of niri 26.04 is release
      open-on-output "${primaryMonitor}"
    }
    workspace "temporal" {
      open-on-output "${secondMonitor}"
      // open-on-output "${secondMonitor}" TODO: Uncomment this when the next release of niri 26.04 is release
    }


    binds {
      Mod+Space repeat=false hotkey-overlay-title="Spawn a Terminal" { spawn "${terminal}"; }
      Mod+X hotkey-overlay-title="Close current window" { close-window; }
      Mod+D hotkey-overlay-title="Toggles the Application Launcher" { spawn "${appLauncher}"; }
      Mod+Escape hotkey-overlay-title="Quit" { quit; }
      Mod+Shift+Escape allow-inhibiting=false hotkey-overlay-title="Toggle keyboard shortcuts inhibit" { toggle-keyboard-shortcuts-inhibit; }
      Mod+Return repeat=false hotkey-overlay-title="Toggle overview" { toggle-overview; }
      Mod+Shift+Slash hotkey-overlay-title="Show this hotkey overlay" { show-hotkey-overlay; }
      Mod+W hotkey-overlay-title="Set Random Wallpaper" { spawn-sh "${desktopShell} msg wallpaper-random"; }

      Mod+Left  { focus-column-left; }
      Mod+Down  { focus-window-down; }
      Mod+Up    { focus-window-up; }
      Mod+Right { focus-column-right; }
      Mod+H     { focus-column-left; }
      Mod+J     { focus-window-down; }
      Mod+K     { focus-window-up; }
      Mod+L     { focus-column-right; }

      Mod+Shift+Left  { move-column-left; }
      Mod+Shift+Down  { move-window-down; }
      Mod+Shift+Up    { move-window-up; }
      Mod+Shift+Right { move-column-right; }
      Mod+Shift+H     { move-column-left; }
      Mod+Shift+J     { move-window-down; }
      Mod+Shift+K     { move-window-up; }
      Mod+Shift+L     { move-column-right; }

      Mod+F { maximize-column; }
      Mod+Shift+F { fullscreen-window; }
      Mod+Ctrl+F repeat=false {
          spawn-sh "if [ \"$(niri msg -j focused-window | jq -r .is_floating)\" = \"false\" ]; then niri msg action toggle-window-floating && niri msg action set-window-width -- 60% && niri msg action set-window-height -- 60%; else niri msg action toggle-window-floating; fi"
      }
      Mod+Ctrl+Shift+F { switch-focus-between-floating-and-tiling; }

      Mod+S { switch-preset-column-width; }
      Mod+Shift+S { switch-preset-column-width-back; }

      Mod+Minus { set-window-width "-10%"; }
      Mod+Equal { set-window-width "+10%"; }
      Mod+Shift+Minus { set-window-height "-10%"; }
      Mod+Shift+Equal { set-window-height "+10%"; }

      Mod+Comma { move-workspace-to-monitor-previous; }
      Mod+Period { move-workspace-to-monitor-next; }

      Mod+1 { focus-workspace 1; }
      Mod+2 { focus-workspace 2; }
      Mod+3 { focus-workspace 3; }
      Mod+4 { focus-workspace 4; }
      Mod+5 { focus-workspace 5; }
      Mod+6 { focus-workspace 6; }
      Mod+7 { focus-workspace 7; }
      Mod+8 { focus-workspace 8; }
      Mod+9 { focus-workspace 9; }

      Mod+U { focus-workspace "terminal"; }
      Mod+I { focus-workspace "browser"; }
      Mod+O { focus-workspace "chat"; }
      Mod+P { focus-workspace "multimedia"; }
      Mod+G { focus-workspace "gaming"; }
      Mod+T { focus-workspace "temporal"; }

      Mod+Shift+1 { move-column-to-workspace 1; }
      Mod+Shift+2 { move-column-to-workspace 2; }
      Mod+Shift+3 { move-column-to-workspace 3; }
      Mod+Shift+4 { move-column-to-workspace 4; }
      Mod+Shift+5 { move-column-to-workspace 5; }
      Mod+Shift+6 { move-column-to-workspace 6; }
      Mod+Shift+7 { move-column-to-workspace 7; }
      Mod+Shift+8 { move-column-to-workspace 8; }
      Mod+Shift+9 { move-column-to-workspace 9; }

      Mod+Shift+U { move-column-to-workspace "terminal"; }
      Mod+Shift+I { move-column-to-workspace "browser"; }
      Mod+Shift+O { move-column-to-workspace "chat"; }
      Mod+Shift+P { move-column-to-workspace "multimedia"; }
      Mod+Shift+G { move-column-to-workspace "gaming"; }
      Mod+Shift+T { move-column-to-workspace "temporal"; }

      Mod+Ctrl+Tab { toggle-column-tabbed-display; }
      Mod+Ctrl+H { consume-or-expel-window-left; }
      Mod+Ctrl+L { consume-or-expel-window-right; }

      XF86AudioRaiseVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05+ -l 1.0"; } // "-l 1.0" limits the volume to 100%.
      XF86AudioLowerVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05-"; }
      XF86AudioMute        allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; }
      XF86AudioMicMute     allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"; }

      XF86AudioPlay        allow-when-locked=true { spawn-sh "playerctl play-pause"; }
      XF86AudioStop        allow-when-locked=true { spawn-sh "playerctl stop"; }
      XF86AudioPrev        allow-when-locked=true { spawn-sh "playerctl previous"; }
      XF86AudioNext        allow-when-locked=true { spawn-sh "playerctl next"; }

      XF86MonBrightnessUp allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "+5%"; }
      XF86MonBrightnessDown allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "5%-"; }

      Mod+V hotkey-overlay-title="Open the clipboard history" { spawn "clipboard-history"; }

      Ctrl+Shift+3 { spawn-sh "noctalia msg screenshot-region"; }
      Ctrl+Shift+4 { spawn-sh "noctalia msg screenshot-fullscreen pick"; }
      Ctrl+Shift+5 { spawn-sh "noctalia msg screenshot-annotate"; }
    }
  '';
}
