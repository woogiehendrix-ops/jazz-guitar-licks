#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""sql/seed_licks_v2.sql 생성기

이미 앱을 설치해 쓰고 있는 사람(=DB에 릭 1~18만 있는 상태)이
곡/마디 데이터를 건드리지 않고 릭 19~40과 그 마디 연결만 더할 수 있게 해주는 SQL.

  · licks         : id 기준 INSERT ... ON DUPLICATE KEY UPDATE (여러 번 실행해도 안전)
  · measure_licks : 새 릭(19~40) 연결만 지우고 다시 넣음 (INSERT IGNORE)

실행: python3 tools/build_licks_v2_sql.py
      (먼저 python3 tools/generate_data.py → tools/build_standards.py 를 돌려야 합니다)
"""

import json
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
V2_FROM = 19   # 19번부터가 v9 확충분


def sql_str(value):
    if value is None:
        return "NULL"
    return "'" + str(value).replace("\\", "\\\\").replace("'", "''") + "'"


def load(name):
    with open(os.path.join(BASE, "data", name), encoding="utf-8") as f:
        return json.load(f)


def main():
    licks = load("licks.json")["licks"]
    standards = load("standards.json")
    new_licks = [l for l in licks if l["id"] >= V2_FROM]

    L = []
    L.append("-- =====================================================================")
    L.append("-- 릭 라이브러리 확충분 (id 19~%d) — 자동 생성: tools/build_licks_v2_sql.py" % licks[-1]["id"])
    L.append("-- 이미 jazz_guitar_db 를 만들어 쓰고 있는 경우, 이 파일만 가져오면")
    L.append("-- 기존 곡/마디/내 릭을 그대로 둔 채 릭 %d종과 마디 연결이 추가됩니다." % len(licks))
    L.append("--")
    L.append("-- 사용법: phpMyAdmin > jazz_guitar_db 선택 > 가져오기(Import) > 이 파일")
    L.append("--   · 여러 번 실행해도 안전합니다 (릭은 id 기준 갱신, 연결은 INSERT IGNORE).")
    L.append("--   · 새로 설치하는 경우에는 schema.sql → seed_attya.sql → seed_standards.sql")
    L.append("--     순서로 가져오면 이 파일 없이도 릭 %d종이 모두 들어갑니다." % len(licks))
    L.append("-- =====================================================================")
    L.append("SET NAMES utf8mb4;")
    L.append("USE jazz_guitar_db;")
    L.append("")
    L.append("-- 릭 %d~%d 추가/갱신 ------------------------------------------------" % (new_licks[0]["id"], new_licks[-1]["id"]))
    L.append("INSERT INTO licks (id, slug, title, pattern, progression, key_center, difficulty, position_desc, tempo_bpm, beats, tab_text, notes_json, description, tips, is_seed) VALUES")
    rows = []
    for lk in new_licks:
        rows.append("(%d, %s, %s, %s, %s, %s, %s, %s, %d, %.1f, %s, %s, %s, %s, 1)" % (
            lk["id"], sql_str(lk["slug"]), sql_str(lk["title"]), sql_str(lk["pattern"]),
            sql_str(lk["progression"]), sql_str(lk["key_center"]), sql_str(lk["difficulty"]),
            sql_str(lk["position"]), lk["tempo_bpm"], lk["beats"], sql_str(lk["tab"]),
            sql_str(json.dumps(lk["notes"], ensure_ascii=False)), sql_str(lk["description"]),
            sql_str(lk["tips"])))
    L.append(",\n".join(rows))
    L.append("ON DUPLICATE KEY UPDATE")
    L.append("  slug = VALUES(slug), title = VALUES(title), pattern = VALUES(pattern),")
    L.append("  progression = VALUES(progression), key_center = VALUES(key_center),")
    L.append("  difficulty = VALUES(difficulty), position_desc = VALUES(position_desc),")
    L.append("  tempo_bpm = VALUES(tempo_bpm), beats = VALUES(beats), tab_text = VALUES(tab_text),")
    L.append("  notes_json = VALUES(notes_json), description = VALUES(description), tips = VALUES(tips),")
    L.append("  is_seed = 1;")
    L.append("")
    L.append("-- 새 릭의 마디 연결만 다시 만든다 (기존 릭 1~18 연결은 그대로) ----------")
    L.append("DELETE FROM measure_licks WHERE lick_id >= %d;" % V2_FROM)
    L.append("")

    new_ids = {l["id"] for l in new_licks}
    rows = []
    for pack in standards["songs"]:
        song_id = pack["song"]["id"]
        for m in pack["measures"]:
            mid = m["number"] if song_id == 1 else song_id * 100 + m["number"]
            for ref in m["licks"]:
                if ref["id"] not in new_ids:
                    continue
                rows.append(
                    "INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)\n"
                    "SELECT %d, %d, %s FROM DUAL\n"
                    "WHERE EXISTS (SELECT 1 FROM measures WHERE id = %d);" % (
                        mid, ref["id"], sql_str(ref["pattern"]), mid))
    L.append("\n".join(rows))
    L.append("")
    L.append("SELECT CONCAT('릭 ', COUNT(*), '종 준비 완료') AS message FROM licks WHERE is_seed = 1;")
    L.append("")

    out = os.path.join(BASE, "sql", "seed_licks_v2.sql")
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(L))
    print("생성 완료: sql/seed_licks_v2.sql (릭 %d~%d, 연결 %d행)" % (
        new_licks[0]["id"], new_licks[-1]["id"], len(rows)))


if __name__ == "__main__":
    main()
