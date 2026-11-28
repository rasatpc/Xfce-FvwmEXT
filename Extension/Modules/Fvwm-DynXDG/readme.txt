================================================================================
Fvwm-DynXDG (Extension for Fvwm3)
================================================================================

A lightweight, modular dynamic XDG application and recent-files menu for
Fvwm3. Designed as a self-contained extension to be loaded by a main Fvwm3
configuration via `Read`. It scans installed desktop entries on-the-fly
without external Python or Perl dependencies.


FEATURES
--------------------------------------------------------------------------------
* Modular Design: Built to run as an independent extension sourced from a
  central `local.config` (or main `config`).
* Zero Heavy Dependencies: Uses standard POSIX shell tools (grep, sed, sort)
  instead of external menu generators like fvwm-menu-desktop.
* On-the-Fly Scanning: Submenus are generated dynamically on hover, so newly
  installed apps appear immediately without restarting Fvwm3.
* Flatpak Ready: Automatically scans standard XDG paths (/usr/share,
  /usr/local/share, ~/.local/share) as well as system Flatpak exports.
* File Managers & Recent Files: Combines installed file managers with the
  10 most recently modified files from ~/Documents and ~/Downloads.
* Floating Launcher Button: Includes a sticky, borderless FvwmButtons menu
  trigger alongside a standard desktop right-click binding.


REQUIREMENTS
--------------------------------------------------------------------------------
* Fvwm3
* Standard GNU/POSIX coreutils (grep, sed, sort, ls)
* xdg-utils (for opening recent files via xdg-open)
* An Xft-compatible Sans font


INSTALLATION
--------------------------------------------------------------------------------
1. Place `Fvwm-DynXDG.fvwm` inside your Fvwm3 extensions/config directory
   (e.g., ~/.fvwm/ or ~/.config/fvwm/).

2. Add a `Read` directive to your `local.config` (or main config file):
   Read Fvwm-DynXDG.fvwm
   (Use a relative path from $[FVWM_USERDIR] or a full path if stored in a
   subdirectory, e.g., `Read extensions/Fvwm-DynXDG.fvwm`).

3. Restart Fvwm3 to load the extension.

Note: To test this extension in isolation without loading your full setup:
   fvwm3 -f /path/to/Fvwm-DynXDG.fvwm


USAGE
--------------------------------------------------------------------------------
* Click the floating "Menu" button at the top-left of the screen (100+10).
* Or right-click anywhere on the root desktop background.
* Hover over any category to dynamically populate its application list.


INTEGRATION & CUSTOMIZATION NOTES
--------------------------------------------------------------------------------
* Colorsets: Uses Colorset 10 (normal) and Colorset 11 (active/hover). If
  your main `local.config` already defines Colorsets 10 and 11, update the
  numbers in Section 0 to avoid conflicts.

* Startup Function: Appends `Module FvwmButtons AppMenuBtn` to `StartFunction`
  using `+ I`, safely integrating with existing startup commands in your
  main config.

* Button Position: Edit the geometry line in Section 5:
  *AppMenuBtn: Geometry 76x30+100+10

* Categories & Folders: Modify XDG category regex filters in Section 3 or
  the recent-files `ls -t` directories in Section 2 to suit your workflow.
================================================================================
