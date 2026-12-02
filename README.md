# 💧 Water Reminder for Linux Mint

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
| `pulseaudio-utils` | `paplay`, plays the ringtone |
| `x11-xserver-utils` | `xrandr`, detects screen size |
| `fonts-ubuntu` | Ubuntu font (optional, falls back to Noto Sans) |

---

## Installation

### 1. Install dependencies

```bash
sudo apt update
sudo apt install yad pulseaudio-utils x11-xserver-utils fonts-ubuntu
```

### 2. Clone the repo

```bash
git clone https://github.com/YOUR_USERNAME/water-reminder.git
cd water-reminder
```

### 3. Copy the script and make it executable

```bash
mkdir -p ~/.local/bin
cp water_reminder.sh ~/.local/bin/
chmod +x ~/.local/bin/water_reminder.sh
```

### 4. (Optional) Add a ringtone

Copy any `.mp3` or `.wav` file you like to:

```bash
cp /path/to/your/sound.mp3 ~/.local/bin/water_reminder.mp3
```

If the file does not exist, the script simply runs without sound.

### 5. Test it

```bash
~/.local/bin/water_reminder.sh
```

The popup appears immediately. Click **Got it 💧** (or wait 60 seconds) and the next one comes after 45 minutes. Press `Ctrl+C` in the terminal to stop.

---

## Start automatically on login

### Option A: Startup Applications (GUI)

1. Open **Menu → Startup Applications**
2. Click **+ → Custom command**
3. Name: `Water Reminder`
4. Command: `/home/YOUR_USERNAME/.local/bin/water_reminder.sh`
5. Click **Add**

### Option B: Terminal (one command)

```bash
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/water-reminder.desktop <<EOF
[Desktop Entry]
Type=Application
Name=Water Reminder
Exec=$HOME/.local/bin/water_reminder.sh
X-GNOME-Autostart-enabled=true
EOF
```

Log out and log in again, and it will start in the background.

To stop it: `pkill -f water_reminder.sh`

---

## Customization

Edit the variables at the top of `water_reminder.sh`:

| Setting | Default | What it does |
|---|---|---|
| `INTERVAL` | `2700` | Seconds between reminders (2700 = 45 min) |
| `RINGTONE` | `~/.local/bin/water_reminder.mp3` | Sound file to play |
| `--timeout=60` | 60 | Seconds before the popup closes itself |
| `PAD_LINES=$((SCREEN_H / 70))` | `70` | Vertical position of the text |

**Moving the text up or down:** change only the `70`.
- Text too **high** → use a **smaller** number (`60`, `55`)
- Text too **low** → use a **bigger** number (`80`, `90`)

Colors are in the `CSS` block: `#2C001E` / `#5E2750` (background) and `#E95420` (Ubuntu orange).

---

## Troubleshooting

**`yad required` error**: run `sudo apt install yad`.

**No sound**: check that the ringtone path exists, and test with `paplay ~/.local/bin/water_reminder.mp3`.

**Text is not centered vertically**: adjust the `70` value as described above. Different screen resolutions may need a different number.

**Popup does not appear or `xrandr` fails**: make sure you are on an X11 session (Mint Cinnamon default). On Wayland sessions `xrandr` may not report the correct size.

**Emoji show as empty boxes**: `sudo apt install fonts-noto-color-emoji`

---

## Uninstall

```bash
pkill -f water_reminder.sh
rm ~/.local/bin/water_reminder.sh ~/.local/bin/water_reminder.mp3
rm ~/.config/autostart/water-reminder.desktop
```

---

## License

MIT. Free to use and modify.
