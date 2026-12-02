#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
data/standards.json · data/licks.json 검증

  - 35곡이 모두 섹션/마디/코드/화성 분석/릭 매핑을 갖췄는지
  - 릭이 40종 이상이고 음마다 줄/프렛/박/역할/해설이 있는지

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
    if len(songs) != 35:
        problems.append("곡 수가 35가 아님: %d" % len(songs))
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
    # ------------------------------------------------------------------
    # 릭 라이브러리 검증 (40종 이상)
    # ------------------------------------------------------------------
    with open(os.path.join(BASE, "data", "licks.json"), encoding="utf-8") as f:
        licks = json.load(f).get("licks", [])
    if len(licks) < 40:
        problems.append("릭이 40종 미만: %d" % len(licks))
    slugs = set()
    for lick in licks:
        slug = lick.get("slug")
        if not slug or slug in slugs:
            problems.append("릭 slug 중복/없음: %s" % slug)
        slugs.add(slug)
        notes = lick.get("notes") or []
        if not notes:
            problems.append("%s: 음표 없음" % slug)
        if not lick.get("tab"):
            problems.append("%s: 탭 없음" % slug)
        for n in notes:
            if not (1 <= int(n.get("string", 0)) <= 6):
                problems.append("%s #%s: 줄 번호 이상" % (slug, n.get("index")))
            if not (0 <= int(n.get("fret", -1)) <= 17):
                problems.append("%s #%s: 프렛 이상" % (slug, n.get("index")))
            if n.get("beat") is None or not n.get("role") or not n.get("comment"):
                problems.append("%s #%s: 박/역할/해설 누락" % (slug, n.get("index")))
        if lick.get("position_max", 0) - lick.get("position_min", 0) > 5:
            problems.append("%s: 포지션 폭이 5프렛 초과" % slug)

    print("곡 %d개: %s" % (len(songs), " / ".join(titles)))
    print("총 마디: %d, 릭 %d종" % (sum(len(p.get("measures") or []) for p in songs), len(licks)))
    if problems:
        print("\n[문제 %d]" % len(problems))
        for p in problems[:40]:
            print(" -", p)
        sys.exit(1)
    print("검증 OK: 35곡 모두 섹션·키센터·로마숫자·스케일·가이드톤·코드톤·릭 매핑 보유, 릭 40종 이상")


if __name__ == "__main__":
    main()
