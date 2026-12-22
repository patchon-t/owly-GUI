# Owly AirDrop: AirDrop for Linux

Send and receive files between Linux and iPhones, iPads and Macs, in a window
that works like AirDrop. It's a small app on top of
[Owly](https://github.com/t4t5/owly), and runs the `owly` command for you.

- **Nearby devices** appear as round pictures on a blue radar. Drop files on
  one, or click it, to send. A ring shows how far the transfer has got.
- **Allow me to be discovered by**, as on an iPhone:
  - **No One**: you can send, but nobody can send to you.
  - **Known Devices for 10 minutes**: only devices you've told it to
    remember can send to you; others are declined without asking (like
    "Contacts Only"). Tick **Remember this device** when you accept from
    someone, or add names under the menu, then **Known Devices…**.
  - **Everyone for 10 minutes** and **Everyone for 1 hour**.
  - **+10 min** adds ten minutes without starting again.

  Incoming files pop up with **Accept** / **Decline** and end up in the
  **Received** list (the download button at the top).
- **Share…** sends **Files…**, a **Link…** (it opens on the iPhone), or
  whatever is on the **Clipboard**: a copied link goes as a link, copied text
  as a .txt file, copied files as files. You can also right-click files in
  your file manager and choose **Send with AirDrop**.
- **In English or Thai (ภาษาไทย)**, following your system language. To choose
  one, open the menu and set **Language**.
- **Your Wi-Fi is borrowed only while you're using AirDrop.** The radio turns
  on while you're discoverable or sharing. It turns itself off when the time
  runs out, or after 3 minutes unused, and your Wi-Fi comes back. **Turn Off
  AirDrop Now** gives it back at once.

### About your Wi-Fi

Whether Wi-Fi stays connected while AirDrop is on depends on your Wi-Fi card,
not on this app. The window tells you which kind you have (from `owly doctor`):

- **Most Realtek and MediaTek cards** ("shared" mode): Wi-Fi stays connected.
- **Intel cards** ("exclusive" mode): the card can't do both, so Wi-Fi pauses
  while AirDrop is on. A cheap USB Wi-Fi adapter can run AirDrop instead, so
  the built-in card stays connected: see Owly's README, under "Modes".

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

1. On the iPhone, open Control Centre, press and hold the network buttons, tap
   **AirDrop** and choose **Everyone for 10 minutes**.
2. **To send:** open **AirDrop (Owly)** and drop files on the iPhone's picture,
   or click **Share…**, or right-click files in your file manager:
   - Dolphin (KDE): right-click, then **Send with AirDrop**.
   - Files/Nautilus (GNOME) and Nemo: right-click, then **Scripts**, then **Send with AirDrop**.
3. **To receive:** set **Allow me to be discovered by** to **Everyone for 10
   minutes** (or 1 hour, or Known Devices). On the iPhone, tap Share, then
   AirDrop, then your computer's name, and click **Accept** on the computer.

Known devices are recognised by the name they send, which anyone can copy, so
use **Known Devices** where you trust the people around you.

Closing the window turns AirDrop off and gives your Wi-Fi back.

## If something doesn't work

- **"AirDrop couldn't turn on":** click **Show Details**, or ☰ then
  **Check my Wi-Fi card…**, to see what Owly says about your card. Some
  cards aren't supported yet (see Owly's hardware table).
- **"Receiving stopped: Another AirDrop receiver is already running":**
  something else holds port 8771, such as `owly receive` left running in a
  terminal, or Omdrop. Close it, or run `pkill -x owly` (owlyd isn't
  affected). Sending still works meanwhile.
- **The iPhone doesn't see the computer:** your firewall may be blocking it.
  Allow TCP port 8771 on `awdl0`. Restarting the iPhone also helps sometimes.
- **The iPhone isn't on the radar:** unlock it and check AirDrop is set to
  "Everyone for 10 minutes".

## Details

- **Owly versions:** works with Owly 0.5.0 (today's packages) and newer. With 0.5.0 it reads Owly's normal text output; newer versions use the `--json` interface.
- **Requirements:** Python 3 with GTK 4 (`python3-gi` and `gir1.2-gtk-4.0` on
  Debian/Ubuntu). With Python's cairo bindings (`python3-gi-cairo`) it draws
  the radar and progress rings; without them it uses plain styling.
- **Settings file:** `~/.config/owly-gui/settings.ini`.
- **Another `owly` binary:** set `OWLY_BIN=/path/to/owly`.
- **One window at a time:** `owly-gui FILE...` opens the window, or reuses the
  open one, with those files ready to send.
