
#!/usr/bin/env bash

CONFIG="$(mktemp)"
trap 'rm -f "$CONFIG"' EXIT

cat > "$CONFIG" <<'EOF'
[general]
bars = 24
framerate = 60
autosens = 1

[input]
method = pulse
source = auto

[output]
method = raw
channels = mono
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 1000
bar_delimiter = 59
frame_delimiter = 10

[smoothing]
monstercat = 0
waves = 0
noise_reduction = 77
EOF

cava -p "$CONFIG" 2>/dev/null | awk -F';' '
{
    output = "(box :class \"audio-visualizer\" :orientation \"h\" :spacing 3 :height 34 :valign \"end\""

    for (i = 1; i <= NF; i++) {
        value = $i + 0

        if (!(i in smooth))
            smooth[i] = value

        smooth[i] = smooth[i] * 0.65 + value * 0.35

        height = int((smooth[i] / 1000) * 32)

        if (height < 2) height = 2
        if (height > 32) height = 32

        output = output " (box :class \"audio-bar\" :width 4 :height " height " :valign \"end\" :vexpand false)"
    }

    print output ")"
    fflush()
}'
