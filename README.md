<p align="center">
  <img src="https://cdn.ibzz.uk/img/png/ss2cdn.png"
       alt="SS2CDN Logo"
       width="75%">
</p>

<h1 align="center">Screenshots to CDN</h1>

<p align="center">
  Capture a screenshot, upload it to your own server, and instantly get a shareable CDN URL.
</p>

---

## What is SS2CDN?

**SS2CDN (Screenshots to CDN)** is a lightweight Bash-based screenshot uploader for **Ubuntu GNOME**.

It uses [Flameshot](https://flameshot.org/) to capture and edit a screenshot, then automatically:

1. Generates a random 6-character filename.
2. Saves the screenshot locally.
3. Uploads it to your server using **rsync over SSH**.
4. Copies the public CDN URL to your clipboard.
5. Sends a desktop notification containing the URL.

The goal is simple:

> **Take screenshot → save → automatically upload → paste the link anywhere.**

SS2CDN is designed to be triggered from a keyboard shortcut, so the entire process can be extremely quick.

---

## Requirements

SS2CDN currently targets:

* **Ubuntu**
* **GNOME**
* **Wayland**
* SSH access to a server
* A publicly accessible directory for the uploaded screenshots

The installer automatically installs the required local packages:

* **Flameshot** - screenshot capture and editing
* **rsync** - transfers screenshots to the server
* **xclip** - copies the generated URL to the clipboard
* **libnotify-bin** - desktop notifications

You will also need a server with:

* SSH access
* A directory where screenshots can be uploaded
* A web server or CDN exposing that directory publicly
* Appropriate permissions for your SSH user

### Server example

Your server might expose:

```text
/media/nvme/sites/cdn/ss/
```

as:

```text
https://cdn.example.com/ss/
```

The exact setup is entirely up to you.

---

## Installation

### Automatic installation

The easiest method is to use the SS2CDN installer:

```bash
curl -fsSL https://cdn.ibzz.uk/sh/cdn-install.sh | bash
```

The installer will:

* Verify that you are running Ubuntu
* Check for a GNOME environment
* Install the required dependencies
* Ask for your SSH destination
* Ask for the remote screenshot directory
* Ask for your public CDN URL
* Ask which keyboard shortcut you want to use
* Install the `ss2cdn` script
* Create the GNOME keyboard shortcut
* Verify the installation

For example:

```text
SSH destination: ibrahim@v8
Remote directory: /media/nvme/sites/cdn/ss/
CDN URL: https://cdn.example.com/ss
Shortcut: <Super><Shift>s
```

After installation, pressing the configured shortcut will launch Flameshot.

### Manual installation

If the automatic installer doesn't work on your system, follow the manual setup instructions in this repository.

Install the dependencies:

```bash
sudo apt update
sudo apt install flameshot rsync xclip libnotify-bin
```

Create the screenshot directory:

```bash
mkdir -p ~/Pictures/Screenshots/cdn
```

Then configure the SS2CDN script with your own:

* SSH destination
* Remote directory
* Public CDN URL

Finally, create a GNOME custom keyboard shortcut pointing to the script.

---

## The Screenshot Script

The core script is a Bash executable.

A simplified version looks like:

```bash
#!/bin/bash

FILE="$(head /dev/urandom | tr -dc a-z0-9 | head -c 6).png"

LOCAL="$HOME/Pictures/Screenshots/cdn/$FILE"
REMOTE="user@server:/path/to/cdn/ss/$FILE"
URL="https://cdn.example.com/ss/$FILE"

mkdir -p "$(dirname "$LOCAL")"

flameshot gui --path "$LOCAL"

[ ! -f "$LOCAL" ] && exit

rsync -az "$LOCAL" "$REMOTE"

echo -n "$URL" | xclip -selection clipboard

notify-send "SS2CDN" "Screenshot uploaded: $URL"
```

### Filename generation

The following command generates a random 6-character filename:

```bash
FILE="$(head /dev/urandom | tr -dc a-z0-9 | head -c 6).png"
```

For example:

```text
k8x2qa.png
m7p0fz.png
a91xkc.png
```

The filename uses lowercase letters and numbers.

### Configuration variables

The script uses three main variables:

```bash
LOCAL="..."
REMOTE="..."
URL="..."
```

**`LOCAL`**

Where the screenshot is temporarily stored on your computer.

**`REMOTE`**

Where rsync uploads the screenshot on your server.

**`URL`**

The public URL that corresponds to the uploaded file.

For example:

```text
LOCAL
~/Pictures/Screenshots/cdn/k8x2qa.png

REMOTE
username@hostname:/media/nvme/sites/cdn/ss/k8x2qa.png

URL
https://cdn.example.com/ss/k8x2qa.png
```

---

## SSH Configuration

SS2CDN uses rsync over SSH.

Your computer therefore needs to be able to connect to the server.

Test your connection with:

```bash
ssh user@server
```

For the best experience, configure **SSH keys** so that the connection doesn't require a password every time a screenshot is uploaded.

You should also verify that your SSH user has permission to write to the remote screenshot directory.

---

## Keyboard Shortcuts

SS2CDN is intended to be launched using a keyboard shortcut.

For example:

```text
Super + Shift + S
```

The automatic installer can configure the shortcut for you.

You can also configure it manually through:

**Settings → Keyboard → View and Customize Shortcuts → Custom Shortcuts**

Set the command to:

```text
~/.local/bin/ss2cdn
```

---

## Example Usage

A typical workflow looks like this:

```text
Super + Shift + S
        ↓
    Flameshot
        ↓
 Select screenshot area
        ↓
     Edit image
        ↓
       Save
        ↓
      rsync
        ↓
      Server
        ↓
  Public CDN URL
        ↓
     Clipboard
```

The resulting URL can immediately be pasted into Discord, a browser, a message, a website, or anywhere else.

---

## Why Use Your Own CDN?

Services such as Discord have file upload limits and may retain uploaded files on their infrastructure.

With SS2CDN, screenshots are uploaded to a server **you control**.

This gives you:

* Control over where screenshots are stored
* Control over how long they remain available
* Your own domain
* Direct image URLs
* No need to manually upload files through a browser
* A fast screenshot-to-link workflow

It can also be useful for developers, homelab users, server administrators, and anyone who frequently needs to share screenshots.

**Note:** Using your own server does not automatically make files private. If the directory is publicly accessible, anyone who obtains the URL may be able to access the screenshot.

---

## Privacy & Security

SS2CDN transfers screenshots to the remote server configured by the user.

By using this software, you acknowledge that screenshots may contain sensitive or personal information and may be transmitted to and stored on a remote server.

You are responsible for configuring your server securely, including:

* File permissions
* SSH authentication
* Web server configuration
* HTTPS
* Access controls
* File retention
* Removal of unwanted uploads

The author is not responsible for accidental exposure of personal information, unauthorized access, leaked URLs, server misconfiguration, or misuse of the software.

---

## Troubleshooting

### Screenshot does not appear

Make sure Flameshot works:

```bash
flameshot gui
```

If Flameshot itself does not work, resolve that before troubleshooting SS2CDN.

### Upload fails

Test SSH:

```bash
ssh user@server
```

Then test whether you can write to the destination directory.

You can also test rsync manually:

```bash
rsync -av test.png user@server:/path/to/cdn/ss/
```

### URL is copied but doesn't work

Check that your public URL maps to the same directory that rsync is uploading to.

For example:

```text
rsync destination:
/var/www/cdn/ss/

Public URL:
https://cdn.example.com/ss/
```

Those two paths need to correspond through your web server configuration.

---

## License

See the repository's license file for licensing information.

---

<p align="center">
  <b>SS2CDN - Screenshot → Upload → Share</b>
</p>

<p align="center">
  Built for Linux, homelabs, and people who are tired of manually uploading screenshots.
</p>
