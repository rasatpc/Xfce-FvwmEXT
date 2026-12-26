# Xfce with FvwmEXT

FvwmEXT integrates the FVWM window manager into existing Desktop Environments (DEs). While Xfce excels at session and application management, FVWM provides unmatched window control and virtual desktop management. Combining the two creates a lightweight, responsive desktop without sacrificing Xfce's convenience.

For Xfce, FvwmEXT is streamlined to replace xfwm4 with the most useful FVWM extensions while leaving your existing Xfce setup and system configurations intact.

[Screenshot:](https://rasatpc.net/Xfce-FvwmEXT/Xfce-FvwmEXT-v4.0.1.png)

## Features
* Modular Configuration: Split into clean, dedicated files inside Conf/ (styles.conf, functions.conf, bindings.conf, menus.conf, and modules.conf) alongside safe user.conf and autostart.conf overrides.

### Extensions (configs)
* Dynamic Menus: XDG application menu, favorite apps, and recent files.
* Iconified Thumbnails: Minimized windows render as live desktop thumbnails.
* Window Overview: Exposé-style overview of all active windows.
* Window Tiling: Automatically snaps windows into non-overlapping grids.
* Full-Screen Maximize: True full-screen maximization mode.

### Window & Workspace Management
* 4-Button Title Bar: Dedicated buttons for Tiling, Iconify, Maximize, and Close.
* Workspace Pager (1x4): Miniature view of your virtual desktops and pages.
* FvwmIconMan: Taskbar window management configured with 4 button managers.
* Auto-Move Windows: Rules to automatically send specific applications to designated desktops or pages.

### Optional Components
* FvwmPanel: A Fluxbox-style rounded panel featuring a taskbar, Zenity text entry, and a quick-access menu (Restart, Identity, and FvwmPrompt).

## How It Works

Upon your first FVWM startup, FvwmEXT automatically creates ~/.config/autostart/Fvwm2-3.desktop executing fvwm --replace. This ensures FVWM seamlessly takes over window management every time you log into your Xfce session.

## Installation

Getting started is straightforward: download, extract, install five dependencies, and switch your session.
👉 See Setup/INSTALL.md for step-by-step instructions.
