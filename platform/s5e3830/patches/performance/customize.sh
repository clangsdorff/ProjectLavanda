# MSC0 needs 6 ms to scale the wallpaper while an app is dragged up, the default limit is 4 ms
HEX_PATCH "$WORK_DIR/vendor/lib64/libexynosdisplay.so" \
    "80008052e303142a9400805294db0394a80240f9" "80008052e303142af400805294db0394a80240f9"

# Map missing /dev/cpuset/foreground-boost in task_profiles.json to foreground_window (cpus 0-7)
if [ -f "$WORK_DIR/system/system/etc/task_profiles.json" ] && \
        grep -qF '"foreground-boost' "$WORK_DIR/system/system/etc/task_profiles.json"; then
    LOG "- Remapping missing foreground-boost cpuset to foreground_window in /system/system/etc/task_profiles.json"
    python3 - "$WORK_DIR/system/system/etc/task_profiles.json" <<'EOF'
import json
import sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    text = f.read()

updated = text.replace('"Path": "foreground-boost"', '"Path": "foreground_window"')
updated = updated.replace('"File": "foreground-boost/cpus"', '"File": "foreground_window/cpus"')

if updated != text:
    json.loads(updated)
    with open(path, "w", encoding="utf-8") as f:
        f.write(updated)
EOF
fi
