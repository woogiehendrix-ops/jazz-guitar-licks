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
    for name in ["theory.js", "fretboard.js", "audio.js", "app.js"]:
        shutil.copy2(os.path.join(BASE, "assets", "js", name),
                     os.path.join(DOCS, "assets", "js", name))

    attya = read_json("attya.json")
    licks = read_json("licks.json")
    voicings = read_json("voicings.json")
    payload = {
        "song": attya.get("song"),
        "sections": attya.get("sections", []),
        "measures": attya.get("measures", []),
        "licks": licks.get("licks", []),
        "voicings": voicings.get("voicings", {}),
    }
    data_js = (
        "/* 자동 생성: python3 tools/build_docs.py (원본 data/attya.json, data/licks.json) */\n"
        "window.JGA_DATA = " + json.dumps(payload, ensure_ascii=False) + ";\n"
    )
    with open(os.path.join(DOCS, "data", "attya-data.js"), "w", encoding="utf-8") as f:
        f.write(data_js)

    with open(os.path.join(BASE, "assets", "shell.html"), encoding="utf-8") as f:
        shell = f.read()

    html = """<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>All The Things You Are — 재즈 기타 코드·릭 스터디</title>
<meta name="description" content="All The Things You Are 36마디 화성 분석, 재즈 기타 코드 보이싱(Drop2/Drop3/Shell)과 손가락 번호, 릭 탭과 음별 화성 해설을 브라우저에서 바로. (GitHub Pages 미리보기)">
<meta property="og:title" content="All The Things You Are — 재즈 기타 코드·릭 스터디">
<meta property="og:description" content="36마디 화성 분석 · 코드 보이싱 · 릭 탭/음별 해설 · 코드 진행 분석기">
<link rel="stylesheet" href="assets/css/style.css">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🎸</text></svg>">
<script>
window.JGA_CONFIG = { mode: 'static', apiBase: 'api/' };
</script>
<script src="data/attya-data.js"></script>
</head>
<body>
""" + shell + """
</body>
</html>
"""
    with open(os.path.join(DOCS, "index.html"), "w", encoding="utf-8") as f:
        f.write(html)

    open(os.path.join(DOCS, ".nojekyll"), "w").close()
    print("docs/ 빌드 완료: index.html, assets/(css,js), data/attya-data.js")


if __name__ == "__main__":
    main()
