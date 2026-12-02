# Farscape Theme Tool

A standalone desktop-downloadable editor for creating Farscape theme styles and colour schemes. It runs a small server on this computer only, opens the editor in your browser, and saves themes into the same per-user data folder used by Farscape. It does not need a radio, an Internet connection, or the Farscape service running.

## Download

Get the Windows x86_64 ZIP or Linux Mint 21+ / Ubuntu 22.04+ x86_64 tarball from the [latest GitHub release](https://github.com/eastmesh/farscape-theme-tool/releases/latest).

- **Windows:** Extract the ZIP and double-click `farscape-theme-editor.exe`. A console window remains open while the editor is running; close it to quit. The executable is unsigned, so SmartScreen may ask for confirmation.
- **Linux Mint:** Extract the tarball, mark `farscape-theme-editor` as executable if your file manager asks, then double-click it or run `./farscape-theme-editor` in a terminal.

The editor opens in your browser and listens only on `127.0.0.1`, starting at port 8899 and trying the next free port if necessary. `--port N` selects a starting port and `--no-open` skips opening a browser.

## Using the editor

On first launch a short guided tour explains the editor; press **?** in the header to replay it. Choose a **Colour scheme** for the palette and a **Theme style** for layout and component treatment; either can be changed independently. The preview is the Farscape web UI running against sample conversations. It never connects to a radio, and sending from the preview does nothing.

Press **Save**, then refresh Farscape and choose the saved items in **Settings → Display**. The editor and service use the same data file:

- Windows: `%APPDATA%\\meshcore-client\\themes.json`
- Linux: `~/.local/share/meshcore-client/themes.json`
- macOS: `~/Library/Application Support/meshcore-client/themes.json`

If Farscape does not show a saved theme, make sure both programs are running as the same user. **Export…** and **Import…** move themes between computers.

See [editor/README.md](editor/README.md) for detailed controls and limitations.

## Build and test

Requirements: stable Rust, Python 3, and Node.js 18+ for editor-library tests.

```sh
cargo build --release --locked --bin farscape-theme-editor
cargo test --locked
node --test editor/*.test.mjs
python3 tools/third_party_notices.py --check
```

The release workflow builds the Linux archive on Ubuntu 22.04 for Linux Mint 21+ compatibility and builds the Windows x86_64 executable on a Windows runner. Release archives include the GPL license and third-party/font notices; `SHA256SUMS.txt` provides checksums.

The preview snapshot is copied from `eastmesh/meshcore-timeline` at the revision recorded in [`PREVIEW_SOURCE_REV`](PREVIEW_SOURCE_REV). To refresh it, run `scripts/sync-preview.sh /path/to/meshcore-timeline-checkout`, then test and commit the updated snapshot.

## Safety and licensing

The editor server binds to loopback and accepts same-origin JSON writes only. Theme CSS is validated and scoped before saving; this is defence in depth, not a sandbox. Themes are your own local files. Do not expose the editor server to other devices or networks.

Farscape Theme Tool is licensed under GPL-3.0-only. See [LICENSE](LICENSE) and [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt) for bundled component and font licences.
