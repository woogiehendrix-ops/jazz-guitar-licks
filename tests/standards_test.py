#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
data/standards.json 검증 — 10곡이 모두 섹션/마디/코드/화성 분석/릭 매핑을 갖췄는지 확인.

실행: python3 tests/standards_test.py
"""

import json
import os
import sys

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    path = os.path.join(BASE, "data", "standards.json")
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
    songs = data.get("songs", [])
    problems = []
    if len(songs) != 10:
        problems.append("곡 수가 10이 아님: %d" % len(songs))
    titles = []
    for pack in songs:
        song = pack.get("song") or {}
        title = song.get("title", "?")
        titles.append(title)
        measures = pack.get("measures") or []
        sections = pack.get("sections") or []
        if not song.get("original_key"):
            problems.append("%s: 원곡 키 없음" % title)
        if not measures:
            problems.append("%s: 마디 없음" % title)
        if not sections:
            problems.append("%s: 섹션 없음" % title)
        nums = [m.get("number") for m in measures]
        if nums != list(range(1, len(nums) + 1)):
            problems.append("%s: 마디 번호 불연속" % title)
        sec_codes = {s.get("code") for s in sections}
        for m in measures:
            if m.get("section") not in sec_codes:
                problems.append("%s %s마디: 섹션 코드 불일치" % (title, m.get("number")))
            if not m.get("key_center"):
                problems.append("%s %s마디: 키센터 없음" % (title, m.get("number")))
            if not m.get("analysis"):
                problems.append("%s %s마디: 화성 해설 없음" % (title, m.get("number")))
            if not m.get("licks"):
                problems.append("%s %s마디: 릭 매핑 없음" % (title, m.get("number")))
            for c in m.get("chords") or []:
                sym = c.get("symbol")
                if not c.get("roman"):
                    problems.append("%s %s마디 %s: 로마숫자 없음" % (title, m.get("number"), sym))
                if not c.get("scale"):
                    problems.append("%s %s마디 %s: 스케일 없음" % (title, m.get("number"), sym))
                if not c.get("scale_notes"):
                    problems.append("%s %s마디 %s: 스케일 구성음 없음" % (title, m.get("number"), sym))
                if len(c.get("guide_tones") or []) != 2:
                    problems.append("%s %s마디 %s: 가이드톤 없음" % (title, m.get("number"), sym))
                if not c.get("chord_tones"):
                    problems.append("%s %s마디 %s: 코드톤 없음" % (title, m.get("number"), sym))
    print("곡 %d개: %s" % (len(songs), " / ".join(titles)))
    print("총 마디: %d" % sum(len(p.get("measures") or []) for p in songs))
    if problems:
        print("\n[문제 %d]" % len(problems))
        for p in problems[:40]:
            print(" -", p)
        sys.exit(1)
    print("검증 OK: 10곡 모두 섹션·키센터·로마숫자·스케일·가이드톤·코드톤·릭 매핑 보유")


if __name__ == "__main__":
    main()
