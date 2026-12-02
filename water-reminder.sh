#!/bin/bash
INTERVAL=2700
RINGTONE="/home/mshnowshad/.local/bin/pomu_water_reminder.mp3"

command -v yad >/dev/null || { echo "yad required"; exit 1; }

# Ubuntu-style CSS (aubergine background + orange button)
CSS=$(mktemp /tmp/water_reminder.XXXXXX.css)
trap 'rm -f "$CSS"; exit 0' INT TERM EXIT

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
PAD_LINES=$((SCREEN_H / 70))       # beshi line = text niche nambe    # adjust if text is too high/low
PAD=$(printf '\n%.0s' $(seq 1 "$PAD_LINES"))

first=1
while true; do
    [ -z "$first" ] && sleep "$INTERVAL"
    first=

    paplay "$RINGTONE" 2>/dev/null &
    PLAY_PID=$!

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

    kill "$PLAY_PID" 2>/dev/null
done
