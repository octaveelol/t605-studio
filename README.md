# Studio T605

[Documentation en français](README.fr.md)

Configure the six tablet buttons and two pen buttons on the SZ PENG YI T605 USB drawing tablet. Studio T605 uses Input Remapper 2.x and includes shortcuts for drawing, zoom and video playback.

## Other Linux distributions

See the [Linux installation guide](INSTALL.md) for the portable release and distribution-specific dependencies.

## Install on Debian or Ubuntu

Download the Debian package from [Releases](https://github.com/octaveelol/t605-studio/releases/latest), then run this command from your downloads folder:

```sh
sudo apt install ./t605-studio_1.3.1_all.deb
```

Connect the tablet and open **Studio T605** from your application menu. Select an action or type a shortcut such as `Control_L + s`, then click **Apply to tablet**. Enable automatic activation to reload the profile when the tablet connects.

## Language

The interface follows your system language on first launch. French locales use French, and other locales use English. To override this, choose English or Français at the bottom of the window and reopen the app. Existing shortcuts and profiles work in either language.

## Build or run from source

Run `make deb` with dpkg-deb installed. The package is written to `dist/`. To run directly from a checkout, use `./usr/bin/t605-studio`. Runtime dependencies are Python 3, Tk, gdbus and the Input Remapper 2.x system service.

The mappings target the USB T605 used on Ubuntu with KDE. Other devices and distributions have not been verified. See the [MIT license](LICENSE).
