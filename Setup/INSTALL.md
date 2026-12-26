27 December 2026

# How to Install and Run in Xfce

## 1. Install FVWM

Choose your operating system below to install FVWM3 (recommended) or FVWM2:

Debian / Ubuntu-based GNU/Linux:
* sudo apt update
* sudo apt install fvwm3
*(Or install `fvwm` for FVWM2)*

Arch Linux:
* sudo pacman -Syu fvwm3
*(Or install `fvwm` for FVWM2)*

Fedora / RHEL-based distros:
* sudo dnf install fvwm3

openSUSE:
* sudo zypper install fvwm3

FreeBSD:
* sudo pkg install fvwm3

Use code with caution.

## 2. Install Extension Dependencies

These packages are required for quick notes, live window thumbnails, screen resolution detection, and application search:

Debian / Ubuntu:
* sudo apt install imagemagick x11-utils zenity xdotool

*(Note: On some Debian/Ubuntu releases, `imagemagick-common` alone does not include the `import` command needed for thumbnails—installing `imagemagick` ensures all tools are present.)*

Arch Linux:
* sudo pacman -Syu imagemagick xorg-xdpyinfo xorg-xprop xorg-xwininfo zenity xdotool

Fedora:
* sudo dnf install ImageMagick xwd xdpyinfo xprop xwininfo zenity xdotool

FreeBSD:
* sudo pkg install ImageMagick7 xprop xwininfo xdpyinfo zenity xdotool

Use code with caution.

## 3. Download and Extract Xfce-FvwmEXT

1. Download the archive from either source:
   * [Xfce-Look](https://www.xfce-look.org/p/1774061)
   * [GitHub Direct Zip](https://github.com/rasatpc/Xfce-FvwmEXT/archive/refs/heads/main.zip)

2. Extract the zip archive, create the ~/.fvwm directory, and copy the extracted contents (Conf/, Extension/, Setup/, User/, images/, and root config files) into `~/.fvwm/`:

  mkdir -p ~/.fvwm
  cp -r Xfce-FvwmEXT-main/* ~/.fvwm/

## 4. Activate FVWM in Xfce

Choose one of the following methods:

* Option A (Automatic): Log out of your current session, select FVWM at your display manager login screen, and log in. At first startup, FvwmEXT automatically copies Fvwm2-3.desktop to ~/.config/autostart/. Log out again.

* Option B (Manual from Xfce): Run the following commands in your terminal while inside Xfce, then log out:

  mkdir -p ~/.config/autostart
  cp ~/.fvwm/Setup/autostart/Fvwm2-3.desktop ~/.config/autostart/

Log back into your Xfce session—FVWM will automatically replace `xfwm4` and be ready to use.

## Optional: Customization & FvwmPanel

* Custom Tweaks (user.conf & autostart.conf): Add personal keybindings, styles, or module overrides to ~/.fvwm/user.conf (copied from Setup/userEXTSAMPLE.conf on first run) and startup applications to ~/.fvwm/autostart.conf. Both files are safely loaded if present without overwriting your changes on future updates.

* Enable FvwmPanel: FvwmPanel adds a Fluxbox-style rounded panel with extra FVWM features.
	1. Move your existing Xfce panel vertically to the left side of the screen.
	2. Open `~/.fvwm/user.conf` and add:

  Read $[EXT_DIR]/Modules/FluxPanel/fluxbox-panel.sys

	3. Restart FVWM to apply changes.

## Notes & Reverting

* Transparency: For pseudo-transparency to blend properly, set the same wallpaper in both FVWM and Xfce.
* Uninstall / Revert to Xfce's default window manager (`xfwm4`):

  rm ~/.config/autostart/Fvwm2-3.desktop
  xfwm4 --replace &
