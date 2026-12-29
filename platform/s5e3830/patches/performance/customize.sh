# MSC0 needs 6 ms to scale the wallpaper while an app is dragged up, the default limit is 4 ms
HEX_PATCH "$WORK_DIR/vendor/lib64/libexynosdisplay.so" \
    "80008052e303142a9400805294db0394a80240f9" "80008052e303142af400805294db0394a80240f9"

# Cap software VP9/AV1 decoders to the swcodec slow-cpu 720p limits
python3 - "$WORK_DIR/vendor/etc/media_codecs_c2.xml" "$WORK_DIR/vendor/etc/media_codecs_performance_c2.xml" <<'EOF'
import os
import re
import sys
import xml.etree.ElementTree as ET

c2_path, perf_path = sys.argv[1], sys.argv[2]

if os.path.isfile(c2_path):
    with open(c2_path, "r", encoding="utf-8") as f:
        text = f.read()
    if "c2.android.vp9.decoder" not in text:
        block = """        <MediaCodec name="c2.android.vp9.decoder" type="video/x-vnd.on2.vp9" update="true">
            <Limit name="size" min="2x2" max="1280x1280" />
            <Limit name="block-count" range="1-3600" />
            <Limit name="blocks-per-second" range="1-108000" />
            <Limit name="bitrate" range="1-5000000" />
        </MediaCodec>
        <MediaCodec name="c2.android.av1-dav1d.decoder" type="video/av01" update="true">
            <Limit name="size" min="2x2" max="1280x1280" />
            <Limit name="block-count" range="1-3600" />
            <Limit name="blocks-per-second" range="1-108000" />
            <Limit name="bitrate" range="1-5000000" />
        </MediaCodec>
        <MediaCodec name="c2.android.av1.decoder" type="video/av01" update="true">
            <Limit name="size" min="2x2" max="1280x1280" />
            <Limit name="block-count" range="1-3600" />
            <Limit name="blocks-per-second" range="1-108000" />
            <Limit name="bitrate" range="1-5000000" />
        </MediaCodec>
"""
        needle = "    </Decoders>"
        if needle not in text:
            raise SystemExit(f"Missing </Decoders> in {c2_path}")
        text = text.replace(needle, block + needle, 1)
        ET.fromstring(text)
        with open(c2_path, "w", encoding="utf-8") as f:
            f.write(text)

if os.path.isfile(perf_path):
    with open(perf_path, "r", encoding="utf-8") as f:
        text = f.read()
    pattern = re.compile(
        r'(<MediaCodec\s+[^>]*name="c2\.android\.vp9\.decoder"[^>]*>)(.*?)(</MediaCodec>)',
        re.DOTALL,
    )
    def drop_1080p(match):
        body = re.sub(
            r'\n[ \t]*<!--[^\n]*-->[ \t]*\n[ \t]*<Limit\s+name="measured-frame-rate-1920x1080"[^>]*/>[^\n]*'
            r'|\n[ \t]*<Limit\s+name="measured-frame-rate-1920x1080"[^>]*/>[^\n]*',
            "",
            match.group(2),
        )
        return match.group(1) + body + match.group(3)
    updated, count = pattern.subn(drop_1080p, text, count=1)
    if count and updated != text:
        ET.fromstring(updated)
        with open(perf_path, "w", encoding="utf-8") as f:
            f.write(updated)
EOF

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
