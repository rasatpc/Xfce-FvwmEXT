# readme.txt

=================================
Fvwm-DynXDG (Extension for Fvwm3)
=================================

A lightweight, modular dynamic XDG application and recent-files menu for
Fvwm3. Designed as a self-contained extension to be loaded by a main Fvwm3
configuration via `Read`. It scans installed desktop entries on-the-fly
without external Python or Perl dependencies.

FEATURES
---------------------------------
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
---------------------------------
* Fvwm3
* Standard GNU/POSIX coreutils (grep, sed, sort, ls)
* xdg-utils (for opening recent files via xdg-open)
* An Xft-compatible Sans font

INSTALLATION
---------------------------------
To install in .fvwm/Conf/modules.conf

## Add the line below:
Read $[EXT_DIR]/Modules/Fvwm-DynXDG/dynXDG.sys

## For editing and modification, copy it to .fvwm/User and add the line in .fvwm/user.conf
Read $[USER_DIR]/Fvwm-DynXDG/dynXDG.sys

USAGE
--------------------------------
* Click the floating "Menu" button at the top-left of the screen (100+10).
* Or right-click anywhere on the root desktop background.
* Hover over any category to dynamically populate its application list.
