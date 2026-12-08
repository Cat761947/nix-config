# Nix Configuration

## Repo Mirrors

- **Codeberg** _\<Main Repo\>_ (<https://codeberg.org/Cat_761947/nix-config>)
- **GitHub** _\<Live Mirror Repo\>_ (<https://github.com/Cat761947/nix-config>)
- **GitLab** _\<Daily Mirror Repo\>_ (<https://gitlab.com/Cat_761947/nix-config>)

## Commands

### Universal

#### Run Bundled Package

```bash
nix run --extra-experimental-features "nix-command flakes" \
"tarball+https://codeberg.org/Cat_761947/nix-config/archive/main.tar.gz\
#shell-fish-main"
```

### Darwin

#### Install Nix

```zsh
rm -i ~/nix-installer.sh
curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install \
-o ~/nix-installer.sh &&
sh ~/nix-installer.sh &&
rm ~/nix-installer.sh
```

#### Install Homebrew

```zsh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### Load Configuration

```zsh
sudo mv /etc/bashrc /etc/bashrc.before-nix-darwin &&
sudo mv /etc/zshrc /etc/zshrc.before-nix-darwin &&
sudo nix run --extra-experimental-features "nix-command flakes" \
"tarball+https://codeberg.org/Cat_761947/nix-config/archive/main.tar.gz\
#darwin-rebuild" -- switch --flake \
"tarball+https://codeberg.org/Cat_761947/nix-config/archive/main.tar.gz\
#main"
```

## Configuration Information

### Folder Structure Info

- `/modules` contains all the modules imported by `flake.nix`
- `/modules/hosts` contains the host configurations
- `/modules/packages` contains all the wrapped packages
  - Wrapped packages are packages which have the
    configuration file(s) embedded in the application by
    making the main executable a shell script which applies flags and
    environment variables to the application before launching the executable.
    These flags and environment variables are usually used to
    set configuration values, or to point to a
    configuration file stored inside of the
    same nix store folder where the application is stored
- `/modules/bundles` contain wrapped packages which also have
  many other packages bundled with the application
  - These are usually used to create fully configured
    shell/terminal environments which are fully self contained
- `/modules/configs` contains general configurations importable by other modules
  - An example would be a file which adds the options for XDG Directories,
    or which adds the basic configuration for home-manager integration
- `/modules/features` contains configurations importable by
  host configurations which add features to the system
  - An example would be a file which installs a set of packages
- `/modules/extras` contains modules which are imported by `flake.nix`,
  but are not used by any host configurations
  - An example would be the home-manager package,
    which is not installed during the first configuration rebuild

### Module Naming Info

- `feature-<name>` are modules stored under `/modules/features`
- `config-<name>` are modules stored under `/modules/configs`
- `host-<host-config-name>-<name>` are module stored under `/modules/hosts`.
  These modules should only be used by the host specified by the `<host-config-name>`
- `wrapper-<wrapper-name>-<name>` are modules stored under `/modules/packages`
  These modules should only be used by the wrapper specified by the `<wrapper-name>`

### Bundle Naming Info

- `terminal-<terminal-type>-<name>` are wrapped terminal emulators bundled
  with other packages. The terminal emulator used is specified by the `<terminal-type>`
  - Usually these bundles will run a bundled shell. If this is the case,
    the terminals colour scheme will be taken from the shell bundle
- `shell-<shell-type>-<name>` are wrapped shells bundled with other packages.
  The shell used is specified by the `<shell-type>`

## Manually Changed Settings

### MacOS Settings

#### Wi-Fi

- Ask to join networks `Off`
- Ask to join hotspots `Never`

#### Battery

- Charge Limit `80%`
- Slightly dim the display on battery `Off`

#### Login Items & Extensions

##### Open at Login

- `Bitwarden.app`
- `LinearMouse.app`
- `realTimeSync.sh`
- `Rectangle.app`
- `Tuta Mail.app`

##### Extensions

###### File Providers

- Keka `Enable`

###### Sharing

- AirDrop
- Mail

#### Device Management

- **Quad9** `DNSSEC, Threat Blocking, DoH` (<https://docs.quad9.net/Setup_Guides/MacOS/Big_Sur_and_later_(Encrypted)>)

#### Desktop & Dock

- Default web browser `LibreWolf.app`

#### Displays

- Resolution `More Space`
- Automatically adjust brightness `Off`

#### Menu Bar

- Recent documents, applications, and servers `None`
- Show suggestions in Control Gallery `Off`
- Control Center `Empty`
- Spotlight `Off`

#### Wallpaper

- Wallpaper `Ventura (Dark)`
- Start Screen Saver `5 minute`
- Show large clock `On Screen Saver and Lock Screen`

#### Notifications

- Show notifications when display is sleeping `On`
- App Notification Settings

#### Lock Screen

- Turn display off on battery when inactive `5 minutes`
- Turn display off on power adapter when inactive `10 minutes`
- Require password after screen saver begins `Immediately`

#### Privacy & Security

- Apple Intelligence Report Duration `Off`

#### Users & Groups

- Profile Pictures

#### Keyboard

- Turn keyboard backlight off after inactivity `5 minutes`
- Keyboard Layout `Colemak DH ANSI`
- Keyboard Shortcuts
- Text Replacements `None`

#### Finder

- Sidebar Items

### LibreWolf

#### Settings

##### Search

- Additional Search Engines `None`

##### Privacy & Security

###### Clear History Exceptions

- **(+)** `https://codeberg.org`
- **(+)** `https://duckduckgo.com`
- **(+)** `https://roblox.com`
- **(+)** `https://github.com`
- **(+)** `https://youtube.com`

##### Downloads

###### Files and applications

- AVIF `Save File`
- XML `Save File`
- PDF `Always Ask`
- SVG `Save File`
- WebP `Save File`

#### Extensions

- **uBlock Origin** (<https://addons.mozilla.org/en-US/firefox/addon/ublock-origin/>)
- **Bitwarden** (<https://addons.mozilla.org/en-US/firefox/addon/bitwarden-password-manager/>)
- **SponsorBlock** (<https://addons.mozilla.org/en-US/firefox/addon/sponsorblock/>)
- **Volume Control** (<https://addons.mozilla.org/en-US/firefox/addon/volume-control-boost-volume/>)
- **Video Speed Controller** (<https://addons.mozilla.org/en-US/firefox/addon/videospeed/>)

#### uBlock Origin

##### Advanced Settings

- I am an advanced user `Enable`

##### My Rules

- **(+)** `* * 3p-script block`
- **(+)** `* * 3p-frame block`
- **(+)** `youtube.com * 3p-script noop`
- **(+)** `roblox.com * 3p-script noop`
- **(+)** `github.com * 3p-script noop`

##### My Filters

- **(+)** `youtube.com##:matches-path(/^(?!\/feed\/history)/) ytd-rich-section-renderer:has(span#title:has-text(/^Shorts$/))`
- **(+)** `youtube.com##:matches-path(/^(?!\/feed\/history)/) grid-shelf-view-model:has(span.ytAttributedStringHost:has-text(/^Shorts$/))`
- **(+)** `youtube.com##ytd-guide-entry-renderer:has(yt-formatted-string:has-text(/^Shorts$/))`
- **(+)** `youtube.com##ytd-mini-guide-entry-renderer:has(span:has-text(/^Shorts$/))`

#### Video Speed Controller

- Preferred Speed `2`

### OBS

#### MacOS

##### General

- Language `English`
- Show confirmation dialog when stopping recording `On`

##### Output

- Output Mode `Advanced`

###### Recording

- Recording Format `Hybrid MP4`
- Video Encoder `Apple VT HEVC Hardware Endoder`
- Audio Encoder `FFmpeg Opus`
- Rate Control `CRF`
- Quality `100`
- Keyframe Interval `0`

##### Video

- Base (Canvas) Resolution `Max Dropdown Value`
- Output (Scaled) Resolution `Same as Base`
