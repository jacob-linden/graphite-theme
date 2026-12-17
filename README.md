# Graphite

An unofficial appearance patch for Lumo Desktop 0.5.12 on Windows. Graphite uses softer text on charcoal surfaces, a narrower sidebar and a wider composer. The original logo and Windows icons are rendered in grayscale. No icons, executables or account data are bundled.

The patch hides the welcome animation, plan badge, footer links and Windows menu bar. Right-click the tray icon for Settings, updates and Quit. A small set of sidebar labels is translated when the interface is Czech. Web styling runs only in the top-level document at https://lumo.proton.me. The patch adds no network requests.

## Build in a fresh checkout

Use PowerShell 7 on Windows with Git, Node.js 22, npm, stable Rust (MSVC), Visual Studio C++ Build Tools, the Windows SDK and WebView2. Review the patch and scripts before running them. Run these commands from this repository's root.

```powershell
git clone https://github.com/ProtonLumo/lumo-desktop.git
Set-Location lumo-desktop
git checkout --detach 54d374ad3db80d844e22fe67ba352b788728ac31
git apply --check ../graphite.patch
git apply ../graphite.patch
npm ci --ignore-scripts
npm run typecheck
npm run build:webview
& ../icons.ps1
$env:LUMO_URL = 'https://lumo.proton.me'
cargo build --manifest-path src-tauri/Cargo.toml --release --locked --bin lumo-desktop --features tauri/custom-protocol
```

Stop if any step fails. Keep the production URL setting in the same shell as the build. Upstream defaults to a development host. Never bypass a certificate warning.

The local executable is normally at `src-tauri/target/release/lumo-desktop.exe`. It is unsigned. Quit the official app from the tray first. Both versions use the same application identifier and may share login state and preferences. To switch back, quit the custom build and launch the official client.

## Maintenance

The web interface can change independently of the desktop release. Verify selectors after updates. The original updater does not maintain this patch. Review upstream security fixes before choosing a version. This patch targets one revision only.

[Proposal for native theme support](THEMES.md)

## License

Modified 2026-12-17. This patch changes the webview build, main window, Windows menu and display styles. The optional icon script transforms local upstream assets. Distributed under [GPL-3.0-only](LICENSE). Original work and existing notices belong to the upstream contributors. No affiliation with or endorsement by Proton. Product names identify compatibility.
