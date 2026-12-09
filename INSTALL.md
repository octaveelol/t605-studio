# Installation
On Debian or Ubuntu with keyd 2.5 or later available, download the .deb and run:

```sh
sudo apt install ./t605-studio_2.0.0_all.deb
```

On other systemd desktops install keyd, pkexec, Python 3 and Tk. Extract the portable archive and run ./install.sh. Install the system helper from the same release with:

```sh
sudo install -Dm755 usr/libexec/t605-apply /usr/libexec/t605-apply
```

Disable any old Input Remapper profile and its autoload for the T605 to release the device, then reconnect it. Open Studio T605, choose AZERTY if appropriate, and click Apply. Authenticate to install the system-wide keyboard mappings. keyd loads them on reconnect. Only the keyboard interface of the tablet is selected. Custom output names follow keyd's physical keyboard names; the AZERTY option swaps A/Q and Z/W.
To revert, remove /etc/keyd/t605-studio.conf as administrator and reload keyd. Previous custom profiles can be re-entered manually.
