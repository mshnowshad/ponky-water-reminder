# 💧 Water Reminder for Linux

<p align="center">
  <img src="water-reminder.png" alt="Water Reminder preview" width="600">
</p>


A tiny Bash script that shows a **fullscreen, Ubuntu-styled popup** every 45 minutes to remind you to drink water. It plays an optional sound, closes itself after 60 seconds, and starts automatically when you log in.

- Aubergine gradient background and Ubuntu-orange button
- Text centered on screen
- Shows the current time and the next reminder interval
- Optional ringtone (stops when you dismiss the popup)
- Lightweight: one Bash script, no background services

---

## Why this exists

When you work at a computer for hours, you forget to drink water. A small notification is easy to ignore, so this script uses a **fullscreen popup** that you have to click away. That small interruption is the reminder.

**Why `yad` instead of `zenity`?** `zenity` can only change text styling. `yad` supports fullscreen mode, centered buttons and custom CSS themes, which is what makes the Ubuntu-style look possible.

**Why Linux Mint?** Mint's default Cinnamon desktop runs on X11, where `xrandr` (used to detect screen height for vertical centering) and fullscreen popups work reliably.

---

## Requirements

| Package | Used for |
|---|---|
| `yad` | the popup window |
| `unzip` | extracting `water_reminder.sh.zip` |
| `pulseaudio-utils` | `paplay`, plays the ringtone |
| `x11-xserver-utils` | `xrandr`, detects screen size |
| `fonts-ubuntu` | Ubuntu font (optional, falls back to Noto Sans) |

---

## Installation

### 1. Install dependencies

```bash
sudo apt update
sudo apt install git unzip yad pulseaudio-utils x11-xserver-utils fonts-ubuntu
```

### 2. Clone the repo

```bash
git clone https://github.com/mshnowshad/ponky-water-reminder.git
cd ponky-water-reminder
```

### 3. Unzip the script

The script is shipped as a zip file. Extract it **inside the repo folder**:

```bash
unzip water_reminder.sh.zip
chmod +x water_reminder.sh
```

### 4. (Optional) Add a ringtone

Put any `.mp3`, `.wav` or `.ogg` file **in the same folder as `water_reminder.sh`**. The script automatically uses the first sound file it finds next to it:

```bash
cp /path/to/your/sound.mp3 .
```

If there is no sound file in that folder, the script simply runs without sound.

Your folder should look like this:

```
ponky-water-reminder/
├── README.md
├── water_reminder.sh.zip
├── water_reminder.sh      <- extracted
└── your_sound.mp3         <- your ringtone (same folder as the .sh)
```

### 5. Test it

```bash
./water_reminder.sh
```

The popup appears immediately. Click **Got it 💧** (or wait 60 seconds) and the next one comes after 45 minutes. Press `Ctrl+C` in the terminal to stop.

> Do not move `water_reminder.sh` away from its sound file. If you move the script, move the ringtone with it.

---

## Start automatically on login

Run these from inside the `ponky-water-reminder` folder.

### Option A: Terminal (one command)

```bash
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/water-reminder.desktop <<EOF
[Desktop Entry]
Type=Application
Name=Water Reminder
Exec=$PWD/water_reminder.sh
X-GNOME-Autostart-enabled=true
EOF
```

### Option B: Startup Applications (GUI)

1. Open **Menu → Startup Applications**
2. Click **+ → Custom command**
3. Name: `Water Reminder`
4. Command: full path to the script, for example `/home/YOUR_USERNAME/ponky-water-reminder/water_reminder.sh`
5. Click **Add**

Log out and log in again, and it will start in the background.

To stop it: `pkill -f water_reminder.sh`

---

## Customization

Edit the variables at the top of `water_reminder.sh`:

| Setting | Default | What it does |
|---|---|---|
| `INTERVAL` | `2700` | Seconds between reminders (2700 = 45 min) |
| Sound file | first `.mp3/.wav/.ogg` next to the script | Ringtone |
| `--timeout=60` | 60 | Seconds before the popup closes itself |
| `PAD_LINES=$((SCREEN_H / 70))` | `70` | Vertical position of the text |

**Moving the text up or down:** change only the `70`.
- Text too **high** → use a **smaller** number (`60`, `55`)
- Text too **low** → use a **bigger** number (`80`, `90`)

Colors are in the `CSS` block: `#2C001E` / `#5E2750` (background) and `#E95420` (Ubuntu orange).

---

## Troubleshooting

**`yad required` error**: run `sudo apt install yad`.

**`unzip: command not found`**: run `sudo apt install unzip`.

**No sound**: make sure the sound file is in the same folder as `water_reminder.sh`, and test it with `paplay your_sound.mp3`.

**Text is not centered vertically**: adjust the `70` value as described above. Different screen resolutions may need a different number.

**Popup does not appear or `xrandr` fails**: make sure you are on an X11 session (Mint Cinnamon default). On Wayland sessions `xrandr` may not report the correct size.

**Emoji show as empty boxes**: `sudo apt install fonts-noto-color-emoji`

---

## Uninstall

```bash
pkill -f water_reminder.sh
rm ~/.config/autostart/water-reminder.desktop
rm -r ~/path/to/ponky-water-reminder     # delete the repo folder
```

---

## License

MIT. Free to use and modify.
