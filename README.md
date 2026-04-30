<p align="center">
  <img src="https://cdn.ibzz.uk/img/png/ss2cdn.png"
       alt="SS 2 CDN Logo"
       width="75%"
       height="50%">
</p>

<h1 align="center">Screenshots to CDN</h1>


SS2CDN is a little script that captures screenshots and auto uploads them to a server via RSync. This server must have a publicly facing domain (such as a CDN - I have `python3 -m http.server PORTNUMBER` public) that exposes the directory where the image is sent to. This script uses no system resources as it is just an executable file with a keyboard bind shortcut. This script was developed for Linux, on Ubuntu GNOME.

---

## What You Need

- A domain with a directory exposed
- A seperate server (recommended)
- RSync installed
- Keyboard Bind Shortcut in Settings pointing to the file

---
## About the file

- Bash executable
- upload -> share link workflow
-  `FILE="$(head /dev/urandom | tr -dc a-z0-9 | head -c 6).png"`
This command pulls random letters from `/dev/urandom` and generates a 6 character filename
- The LOCAL, REMOTE, and URL variables set where the SS is saved locally, where it should be sent, and the URL to the public domain

## Example Usage
Discord has file upload limits for images, videos, and all files. If you have a server and a domain, you can use this tool to host your own CDN that bypasses Discord. This means unlimited file sizes and uploads, and also means that your files are not stored by Discord for privacy reasons.
---
*This tool uploads screenshots to a user-controlled server and generates a public link for easy sharing. By using this tool, you acknowledge that any content you capture may be transmitted to and stored on a remote server that you control or have access to. The author is not responsible for any misuse of this tool, including but not limited to accidental exposure of personal data, misuse of generated links, or unauthorized access to uploaded files due to user misconfiguration or insecure server setup.*
