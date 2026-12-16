"""Verify an actual native build contains all 100 courses and both offline voices."""
from pathlib import Path
import hashlib
import json
import sys
import zipfile

target = sys.argv[1]
audio = Path("web/mnn_audio")
lessons = Path("assets/lessons")
assert len(json.loads((lessons / "lesson-units.v1.json").read_text(encoding="utf8"))["units"]) == 100
clips = list(audio.glob("*.mp3"))
assert len(clips) == 2330 and sum(x.name.startswith("v2-") for x in clips) == 1165
for item in clips:
    if item.name.startswith("v2-"):
        assert (audio / item.name[3:]).is_file(), item
assets_root = {
    "windows-unsigned": ("build/windows/x64/runner/Release/", "data/flutter_assets"),
    "ios-simulator": ("build/ios/iphonesimulator/Runner.app/", "Frameworks/App.framework/flutter_assets"),
    "macos-unsigned": ("build/macos/Build/Products/Release/Minna Japanese.app/", "Contents/Frameworks/App.framework/Resources/flutter_assets"),
}
license_names = sorted(audio.glob("LICENSE*.txt"))
assert len(license_names) == 2
maps = [audio / "study_audio_index.json", *license_names]

def check(expected, actual):
    assert hashlib.sha256(expected.read_bytes()).digest() == hashlib.sha256(actual).digest(), expected

if target == "android-debug":
    pkg = Path("build/app/outputs/flutter-apk/app-debug.apk")
    with zipfile.ZipFile(pkg) as z:
        assert z.testzip() is None
        assert "lib/arm64-v8a/libflutter.so" in z.namelist()
        for f in clips + maps:
            entry = z.getinfo("assets/" + f.name)
            if f.suffix == ".mp3":
                assert entry.compress_type == zipfile.ZIP_STORED, entry.filename
            check(f, z.read(entry))
        check(lessons / "lesson-units.v1.json", z.read("assets/flutter_assets/assets/lessons/lesson-units.v1.json"))
else:
    pkg, relative = assets_root[target]
    pkg = Path(pkg)
    if target == "windows-unsigned":
        for name in ("minna_no_nihongo_learning_app.exe", "flutter_windows.dll", "audioplayers_windows_plugin.dll"):
            assert (pkg / name).stat().st_size > 0, name
    elif target == "ios-simulator":
        assert (pkg / "Runner").stat().st_size > 0
    else:
        assert any((pkg / "Contents/MacOS").iterdir())
    bundle = pkg / relative
    for f in clips + maps:
        check(f, (bundle / "web/mnn_audio" / f.name).read_bytes())
    f = lessons / "lesson-units.v1.json"
    check(f, (bundle / f).read_bytes())
print(f"NATIVE_PACKAGE_CONTENT_OK {target}: 100 lessons and {len(clips)} exact MP3s; not a real-device or distribution-signing test")
