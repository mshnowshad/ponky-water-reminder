#!/bin/bash
# Water Reminder - fullscreen Ubuntu-style hydration popup for Linux Mint
INTERVAL=2700                                   # 45 minutes (in seconds)
RINGTONE="$HOME/.local/bin/water_reminder.mp3"  # put your own sound here (optional)

command -v yad >/dev/null || { echo "yad required: sudo apt install yad"; exit 1; }

# Ubuntu-style CSS (aubergine background + orange button)
CSS=$(mktemp /tmp/water_reminder.XXXXXX.css)
trap 'rm -f "$CSS"; kill $PLAY_PID 2>/dev/null; exit 0' INT TERM EXIT

cat > "$CSS" <<'EOF'
window, dialog, .background {
    background-color: #2C001E;
    background-image: linear-gradient(to bottom, #5E2750, #2C001E);
}
* {
    font-family: "Ubuntu", "Noto Sans", sans-serif;
    color: #FFFFFF;
}
button {
    background-image: none;
    background-color: #E95420;
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    padding: 14px 60px;
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 120px;
}
button:hover {
    background-color: #F47B4B;
}
EOF

# Vertical centering: top padding based on screen height
SCREEN_H=$(xrandr | grep '\*' | head -1 | awk '{print $1}' | cut -d'x' -f2)
PAD_LINES=$((SCREEN_H / 70))       # bigger divisor = text moves up, smaller = text moves down
PAD=$(printf '\n%.0s' $(seq 1 "$PAD_LINES"))

first=1
while true; do
    [ -z "$first" ] && sleep "$INTERVAL"
    first=

    if [ -f "$RINGTONE" ]; then
        paplay "$RINGTONE" 2>/dev/null &
        PLAY_PID=$!
    fi

    yad --title="Water Reminder" \
        --css="$CSS" \
        --fullscreen --on-top --sticky --skip-taskbar \
        --text-align=center \
        --buttons-layout=center \
        --timeout=60 \
        --text="${PAD}<span font_family='Ubuntu' size='72000'>💧</span>

<span font_family='Ubuntu' size='42000' weight='bold' foreground='#FFFFFF'>Time to drink water</span>

<span font_family='Ubuntu' size='24000' foreground='#E95420'>Stay hydrated, stay sharp 🚰</span>

<span font_family='Ubuntu' size='16000' foreground='#AEA79F'>🕒 $(date '+%I:%M %p')   •   Next reminder in $((INTERVAL / 60)) min</span>
" \
        --button="Got it 💧:0"

    [ -n "$PLAY_PID" ] && kill "$PLAY_PID" 2>/dev/null
done
