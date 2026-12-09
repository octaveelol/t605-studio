# Install Studio T605 on Linux

The portable archive contains the Python application, translations, desktop launcher and installer. Use it on a Linux desktop with Python 3 and Tk, GLib's `gdbus`, and the Input Remapper **2.x** system service. The installer works within your home directory. Install the system dependencies first.

### Fedora Workstation

```sh
sudo dnf install python3-tkinter glib2 input-remapper
sudo systemctl enable --now input-remapper
```

### Arch Linux, EndeavourOS and Manjaro

Install Python, Tk and GLib. Install Input Remapper 2.x from the AUR using your usual AUR workflow. For example, with yay installed:

```sh
sudo pacman -S --needed python tk glib2
yay -S input-remapper-git
sudo systemctl enable --now input-remapper
```

### Void Linux

```sh
sudo xbps-install -S python3-tkinter glib input-remapper
[ -e /var/service/input-remapper ] || sudo ln -s /etc/sv/input-remapper /var/service/
sudo sv up input-remapper
```

### Debian, Ubuntu and Mint

Install the .deb from [Releases](https://github.com/octaveelol/t605-studio/releases/latest) using `sudo apt install ./t605-studio_1.3.0_all.deb` in the download directory. This installs the application and its dependencies together.

### Other distributions and immutable desktops

Install Python 3 with Tk and the GLib command-line utilities through your distribution. Install and enable Input Remapper 2.x **on the host** so that it can access the USB device and system D-Bus. Use the distribution's service manager and [Input Remapper's installation instructions](https://github.com/sezanzeb/input-remapper#installation) if a package is unavailable. On declarative systems, include the dependencies and service in the host configuration. The portable archive requires a working host service to apply profiles.

### Install the portable archive

Download [studio-t605-linux.tar.gz](https://github.com/octaveelol/t605-studio/releases/download/v1.3.0/studio-t605-linux.tar.gz). In the download directory run:

```sh
tar -xzf studio-t605-linux.tar.gz
cd studio-t605-linux
./install.sh
```

Open **Studio T605** from your applications menu or run `~/.local/bin/t605-studio`. Connect the tablet and click **Apply to tablet**. To update, repeat the install from a newer release.

The portable desktop installer works across distributions that provide Python 3 with Tk, GLib D-Bus utilities, and Input Remapper 2.x. Install Input Remapper as a host system service. Sandbox-only Snap or Flatpak packages are not provided because the app must update a host-owned device profile and contact its privileged system service. A classic Snap would require store approval, and Flathub acceptance for this host-dependent utility is uncertain.

Ubuntu App Center listing requires publishing through a PPA or Snap Store. AppStream metadata and a desktop icon are included in this release, but a PPA and Snap Store listing have not been published.

If applying fails, check whether D-Bus can reach the system service:

```sh
gdbus introspect --system --dest inputremapper.Control --object-path /inputremapper/Control
```

If the name is unavailable, check your distribution's Input Remapper service. Hardware verification to date is limited to the T605 on Ubuntu/KDE.

### Remove the portable installation

```sh
rm -f ~/.local/bin/t605-studio ~/.local/share/t605-studio/fr.json ~/.local/share/doc/t605-studio/LICENSE ~/.local/share/metainfo/io.github.octaveelol.T605Studio.metainfo.xml ~/.local/share/icons/hicolor/scalable/apps/io.github.octaveelol.T605Studio.svg
rm -f "${XDG_DATA_HOME:-$HOME/.local/share}/applications/io.github.octaveelol.T605Studio.desktop"
```

Your saved tablet profiles remain in Input Remapper.
