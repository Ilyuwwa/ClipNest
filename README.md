# ClipNest — My Downloads

## What is it?

The **Audio**, **Video**, and **GIF** tabs now show **your own files only**, rather than macOS system media files.

ClipNest automatically includes:

- MP3, MP4, MOV, and GIF files in `~/Downloads` and its subfolders.
- Media files elsewhere on your Mac that still have download metadata (`com.apple.metadata:kMDItemWhereFroms` or `com.apple.quarantine`). These attributes often remain attached to a file after you move it.
- Media files in folders **you choose to include**, as well as **individual files you add manually**.

**Important limitation:** macOS cannot determine with 100% accuracy whether every individual file was downloaded. For example, files saved by `yt-dlp` and some other applications may not have download metadata. If a file does not appear, use **Add Folder** (to include a folder and all its subfolders) or **Add Files** (for specific files). These choices are saved between app launches. Included folders are scanned when you refresh the list or reopen the app.

ClipNest does **not** copy or duplicate your media files. It displays paths to the original files. The search field at the top filters the list, and the refresh button scans for files again.

## Installation

1. ## [Download ClipNest](https://github.com/Ilyuwwa/ClipNest/releases/latest/download/ClipNest.zip)
2. Extract `ClipNest.zip` into your Downloads folder. The extracted folder is named `ClipNest`.
3. Open Terminal and run:

```bash
bash ~/Downloads/ClipNest/install.command
```

You will be able to update ClipNest from the application itself when the update is available.

## Notes

Access to certain folders may be restricted by macOS **Privacy & Security** settings. ClipNest uses the standard macOS folder picker to add folders, so no administrator password is required for that action.

Download metadata may be lost when files are extracted from archives or converted to another format. In those cases, use **Add Folder** to include the files.

<img width="1046" height="1242" alt="photo_2026-11-30 12 07 23" src="https://github.com/user-attachments/assets/8f7f40bb-9ab6-4249-9f41-35e2dbc15aa4" />
