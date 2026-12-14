# Owly AirDrop: a window for Owly

Send and receive files between Linux and iPhones and Macs without the terminal.
This is a small app on top of [Owly](https://github.com/t4t5/owly). It runs the
`owly` command for you through Owly's [JSON interface](https://github.com/t4t5/owly/blob/main/docs/cli-json.md).

- **One switch** turns AirDrop on and off. While it's on, iPhones nearby can
  see your computer. Turning it off gives your Wi-Fi back.
- **Nearby devices** show up in a list. Drag files onto a device, or click **Send…**.
- **Incoming files** pop up with **Accept** / **Decline**, and also as a desktop
  notification. Received files are listed with **Open** and **Show folder** buttons.
- **Right-click files** in your file manager and choose **Send with AirDrop**.
- **Settings** (☰ menu): the folder received files go to, whether to ask before
  accepting, the name others see, and **Check my Wi-Fi card…** (`owly doctor`).

## Install

1. Install Owly itself first: <https://github.com/t4t5/owly#install>.
2. Install this app. It only touches your home folder, so no `sudo` is needed:

   ```sh
   ./install.sh
   ```

   If it says GTK 4 is missing, install the package it names and run it again.

3. Open **AirDrop (Owly)** from your app menu.

To remove it: `./install.sh --uninstall`.

## Using it

1. Open **AirDrop (Owly)** and flip the switch on.
2. On the iPhone, open Control Centre, long-press the Wi-Fi tile, tap
   **AirDrop** and choose **Everyone for 10 minutes**.
3. **To send:** drag files onto the iPhone in the list, or right-click files in
   your file manager and choose **Send with AirDrop**.
   - Dolphin (KDE): right-click, then **Send with AirDrop**.
   - Files/Nautilus (GNOME) and Nemo: right-click, then **Scripts**, then **Send with AirDrop**.
4. **To receive:** on the iPhone, tap Share, then AirDrop, then your computer's
   name. Click **Accept** on the computer.

Closing the window turns AirDrop off.

## If something doesn't work

- **"AirDrop stopped" when turning on:** click **Show details**, or ☰ then
  **Check my Wi-Fi card…**, to see what Owly says about your card. Some
  cards aren't supported yet (see Owly's hardware table).
- **"Another AirDrop receiver is already running":** something else holds
  port 8771, such as `owly receive` left running in a terminal, or Omdrop.
  Close it, or run `pkill -x owly` (owlyd isn't affected), then turn AirDrop on again.
- **The iPhone doesn't see the computer:** your firewall may be blocking it.
  Allow TCP port 8771 on `awdl0`. Restarting the iPhone also helps sometimes.
- **The iPhone isn't in the list:** unlock it and check AirDrop is set to
  "Everyone for 10 minutes".

## Details

- **Owly versions:** works with Owly 0.5.0 (today's packages) and newer. With 0.5.0 it reads Owly's normal text output; newer versions use the `--json` interface.
- **Requirements:** Python 3 with GTK 4 (`python3-gi` and `gir1.2-gtk-4.0` on
  Debian/Ubuntu). libadwaita is used for styling when present.
- **Settings file:** `~/.config/owly-gui/settings.ini`.
- **Another `owly` binary:** set `OWLY_BIN=/path/to/owly`.
- **One window at a time:** `owly-gui FILE...` opens the window, or reuses the
  open one, with those files ready to send.
