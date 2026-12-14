<h1 align="center">mqvpn-desktop</h1>

<p align="center">
  <strong>All your connections. One stronger connection.</strong><br>
  The <a href="https://github.com/mqvpn/mqvpn">mqvpn</a> client app for Linux, macOS and Windows.
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#connect">Connect</a> ·
  <a href="https://github.com/mqvpn/mqvpn#installation">Set up a server</a> ·
  <a href="docs/DEVELOPING.md">Build and develop</a>
</p>

<p align="center">
  <img src="docs/screenshots/hero.png" width="880" alt="Three screens of the app. Home: Connected, download and upload speed, and the share of each connection. Paths: Wi-Fi and Cellular set to Use, Ethernet not connected. Statistics: download and upload charts per connection, data sent and received, latency and packet loss.">
</p>

mqvpn-desktop lets you use multiple internet connections together through
one VPN. For example, you can use Wi-Fi and a USB-tethered phone at the same
time, or keep the phone as a backup if Wi-Fi drops.

**Before you install**, make sure you have access to an mqvpn server.
If someone else runs it, ask them for your `mqvpn://` connection link.
If you're starting from scratch, [set up a server](https://github.com/mqvpn/mqvpn#installation)
first.

## Install

Download **one installer** for your system from **Assets** on the
[latest release](https://github.com/mqvpn/mqvpn-desktop/releases/latest).
All installers include the mqvpn engine.

| System | Installer |
|---|---|
| Windows 10/11 on Intel or AMD (x64) | `mqvpn-desktop_<version>_x64-setup.exe` |
| Windows 10/11 on Arm (arm64) | `mqvpn-desktop_<version>_arm64-setup.exe` |
| macOS 15 or later on Apple silicon | `mqvpn-desktop_<version>_aarch64.dmg` |
| Debian/Ubuntu on Intel or AMD (amd64) | `mqvpn-desktop_<version>_amd64.deb` |

### Windows

1. Run the installer. It is unsigned. If SmartScreen warns you, check that
   you downloaded it from the release page above before selecting
   **More info** → **Run anyway**.
2. Open the app and approve the request to add your account to the `mqvpn` group.
3. **Sign out of Windows and sign back in**, then reopen the app.

### macOS

You need a Mac administrator account.

1. Open the `.dmg`, drag the app to **Applications**, then try to open it.
2. The app is not notarized. If macOS blocks it, check that you downloaded it
   from the release page above, then go to **System Settings → Privacy & Security**
   and click **Open Anyway**.
3. Enter your administrator password when the app asks to install its background service.

### Debian/Ubuntu

Open a terminal in the folder where you downloaded the file. Replace
`<version>` with the version in the filename.

```sh
sudo apt install ./mqvpn-desktop_<version>_amd64.deb
```

Open the app and approve the request to join the `mqvpn` group.
**Sign out of your desktop session and sign back in**, then reopen the app.

See the [installation guide](docs/INSTALL.md) for updates, removal and log locations on all platforms.

## Connect

1. Copy your `mqvpn://` link. If you manage the server, run
   `sudo mqvpn-server-info` **on the server** to get it.
   **Keep the link private.** It contains your authentication key.
2. In the app, click **Get Started** → **Paste connection link**.
   Check the server details, then click **Use server** → **Continue**.
3. Set at least one connection to **Use**. Choose **Off** for any connection
   you want to leave out, such as a phone with a limited data plan.
   Click **Finish Setup**.
4. On **Home**, click the power button and wait for **Connected**.
   Click the same button to disconnect.

## Choose which connections to use

Disconnect before changing your connections in **Paths** or your server in
**Settings → Server**.

- **Use both connections together.** Select **Throughput** under
  **Settings → Advanced → How traffic is split**, then set both connections
  to **Use** in **Paths**.
  You can see how much traffic each carries on **Home**.
- **Keep one connection in reserve.** Go to **Settings → Advanced → How traffic is split**
  and select **Backup**. Click **Choose backup connections**, then set your
  main connection to **Use** and the other to **Backup**. The backup stays
  idle until all connections marked **Use** fail.

Return to **Home** and click the power button to reconnect.

You can also monitor speed from the system tray or menu bar and adjust the
kill switch and DNS in **Settings**.

## License

[Apache-2.0](LICENSE), the same as mqvpn.
