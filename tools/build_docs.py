#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
GitHub Pages 정적 버전(docs/) 빌드 스크립트 (유지보수용)

index.php(XAMPP 버전)와 같은 화면/엔진을 docs/ 안에서 그대로 돌리기 위해
assets/ 의 CSS·JS와 assets/shell.html 을 복사하고, data/*.json 을
window.JGA_DATA 로 감싼 JS 파일로 만듭니다.

실행:  python3 tools/build_docs.py
결과:  docs/index.html, docs/assets/..., docs/data/attya-data.js
"""

import json
import os
import shutil

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(BASE, "docs")


def read_json(name):
    path = os.path.join(BASE, "data", name)
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def main():
    os.makedirs(os.path.join(DOCS, "assets", "js"), exist_ok=True)
    os.makedirs(os.path.join(DOCS, "assets", "css"), exist_ok=True)
    os.makedirs(os.path.join(DOCS, "data"), exist_ok=True)

    shutil.copy2(os.path.join(BASE, "assets", "css", "style.css"),
                 os.path.join(DOCS, "assets", "css", "style.css"))
    shutil.copy2(os.path.join(BASE, "assets", "css", "studio.css"),
                 os.path.join(DOCS, "assets", "css", "studio.css"))
    for name in ["midi.js", "soundfont.js", "instruments.js", "engine.js", "studio.js", "chord-detect.js",
                 "theory.js", "fretboard.js", "audio.js", "backing.js",
                 "jazz-midi.js", "tuner.js", "app.js"]:
        shutil.copy2(os.path.join(BASE, "assets", "js", name),
                     os.path.join(DOCS, "assets", "js", name))

    # 내장 원곡 MIDI (v21) — 매니페스트와 .mid 를 docs/data/midi 로 복사
    midi_src = os.path.join(BASE, "data", "midi")
    midi_dst = os.path.join(DOCS, "data", "midi")
    midi_copied = 0
    if os.path.isdir(midi_src):
        os.makedirs(midi_dst, exist_ok=True)
        for name in os.listdir(midi_src):
            if name.endswith(".mid") or name == "manifest.json":
                shutil.copy2(os.path.join(midi_src, name), os.path.join(midi_dst, name))
                midi_copied += 1

    standards = read_json("standards.json")
    licks = read_json("licks.json")
    voicings = read_json("voicings.json")
    payload = {
        "songs": standards.get("songs", []),
        "licks": licks.get("licks", []),
        "voicings": voicings.get("voicings", {}),
    }
    data_js = (
        "/* 자동 생성: python3 tools/build_docs.py (원본 data/standards.json, data/licks.json) */\n"
        "window.JGA_DATA = " + json.dumps(payload, ensure_ascii=False, separators=(",", ":")) + ";\n"
    )
    with open(os.path.join(DOCS, "data", "attya-data.js"), "w", encoding="utf-8") as f:
        f.write(data_js)

    with open(os.path.join(BASE, "assets", "shell.html"), encoding="utf-8") as f:
        shell = f.read()

    # 에셋 캐시 무효화: 파일이 바뀔 때마다 다른 버전 값을 붙인다
    ver_files = [
        "assets/css/style.css", "assets/shell.html", "assets/js/theory.js",
        "assets/js/fretboard.js", "assets/js/audio.js", "assets/js/backing.js",
        "assets/js/tuner.js", "assets/js/app.js",
    ]
    asset_ver = str(max(int(os.path.getmtime(os.path.join(BASE, p))) for p in ver_files))
    shell = shell.replace("__ASSET_VER__", asset_ver)

    html = """<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>재즈 기타 스탠다드 65곡 — 코드·릭 스터디</title>
<meta name="description" content="재즈 스탠다드 65곡의 화성 분석·기타 코드 보이싱·릭 40종 탭, 지판을 눌러 만드는 인터랙티브 릭 악보 에디터. 브라우저에서 바로 연습하세요. (GitHub Pages 미리보기)">
<meta property="og:title" content="재즈 기타 스탠다드 65곡 — 코드·릭 스터디">
<meta property="og:description" content="65곡 화성 분석 · 코드 보이싱 · 릭 40종 · 릭 악보 에디터 · 코드 진행 분석">
<link rel="stylesheet" href="assets/css/style.css?v=__ASSET_VER__">
<link rel="stylesheet" href="assets/css/studio.css?v=__ASSET_VER__">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🎸</text></svg>">
<script>
window.JGA_CONFIG = { mode: 'static', apiBase: 'api/', midiBase: 'data/midi/', rockUrl: 'rock/' };
</script>
<script src="data/attya-data.js"></script>
</head>
<body>
""" + shell + """
</body>
</html>
"""
    html = html.replace("__ASSET_VER__", asset_ver)
    with open(os.path.join(DOCS, "index.html"), "w", encoding="utf-8") as f:
        f.write(html)

    open(os.path.join(DOCS, ".nojekyll"), "w").close()

    # 락 앱 정적판을 docs/rock/ 으로 복사 (한 페이지에서 🎷 재즈 ↔ 🤘 락 전환)
    rock_src = os.path.join(os.path.dirname(BASE), "rock-guitar-midi-tab", "docs")
    rock_dst = os.path.join(DOCS, "rock")
    rock_copied = 0
    if os.path.isdir(rock_src):
        if os.path.isdir(rock_dst):
            shutil.rmtree(rock_dst)
        for root, dirs, files in os.walk(rock_src):
            rel = os.path.relpath(root, rock_src)
            target = os.path.join(rock_dst, rel) if rel != "." else rock_dst
            os.makedirs(target, exist_ok=True)
            for name in files:
                shutil.copy2(os.path.join(root, name), os.path.join(target, name))
                rock_copied += 1
    print("docs/ 빌드 완료: index.html, assets/(css,js), data/attya-data.js (%d곡), data/midi (%d파일), docs/rock (%d파일)" % (
        len(payload["songs"]), midi_copied, rock_copied))


if __name__ == "__main__":
    main()
