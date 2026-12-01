-- =====================================================================
-- All The Things You Are — 재즈 기타 코드·릭 스터디
-- 데이터베이스 스키마 (MySQL / MariaDB, XAMPP)
--
-- 사용법: phpMyAdmin(http://localhost/phpmyadmin) > 가져오기(Import)
--        에서 이 파일을 실행한 뒤, sql/seed_attya.sql 도 가져오기 하세요.
-- =====================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS jazz_guitar_db
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE jazz_guitar_db;

-- ---------------------------------------------------------------------
-- 곡 (재즈 스탠다드)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS measure_licks;
DROP TABLE IF EXISTS chords;
DROP TABLE IF EXISTS measures;
DROP TABLE IF EXISTS sections;
DROP TABLE IF EXISTS licks;
DROP TABLE IF EXISTS songs;

CREATE TABLE songs (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  slug          VARCHAR(120) NOT NULL,
  title         VARCHAR(200) NOT NULL,
  composer      VARCHAR(200) DEFAULT NULL,
  lyricist      VARCHAR(200) DEFAULT NULL,
  original_key  VARCHAR(60)  DEFAULT NULL COMMENT '원곡 키 (예: Ab Major)',
  tempo_bpm     SMALLINT UNSIGNED NOT NULL DEFAULT 120,
  meter         VARCHAR(20)  NOT NULL DEFAULT '4/4',
  song_form     VARCHAR(120) DEFAULT NULL COMMENT '형식 (예: 36마디 A1-A2-B-C)',
  difficulty    VARCHAR(40)  DEFAULT NULL,
  tags          VARCHAR(255) DEFAULT NULL,
  description   TEXT,
  is_seed       TINYINT(1) NOT NULL DEFAULT 0 COMMENT '기본 제공 데이터 여부',
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uniq_songs_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='재즈 스탠다드 곡 메타데이터';

-- ---------------------------------------------------------------------
-- 섹션 (A1 / A2 / B / C …)
-- ---------------------------------------------------------------------
CREATE TABLE sections (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  song_id       INT UNSIGNED NOT NULL,
  code          VARCHAR(10)  NOT NULL COMMENT '섹션 코드 (A1, A2, B, C)',
  label         VARCHAR(60)  DEFAULT NULL,
  start_measure SMALLINT UNSIGNED DEFAULT NULL,
  end_measure   SMALLINT UNSIGNED DEFAULT NULL,
  key_center    VARCHAR(60)  DEFAULT NULL,
  note          VARCHAR(255) DEFAULT NULL,
  sort_order    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_sections_song (song_id),
  CONSTRAINT fk_sections_song FOREIGN KEY (song_id) REFERENCES songs (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='곡의 섹션 구분';

-- ---------------------------------------------------------------------
-- 마디
-- ---------------------------------------------------------------------
CREATE TABLE measures (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  song_id      INT UNSIGNED NOT NULL,
  measure_no   SMALLINT UNSIGNED NOT NULL COMMENT '1부터 시작하는 마디 번호',
  section_code VARCHAR(10)  DEFAULT NULL,
  key_center   VARCHAR(60)  DEFAULT NULL COMMENT '이 마디의 키 센터',
  chords_text  VARCHAR(120) DEFAULT NULL COMMENT '마디 코드 요약 (예: Dm7 G7)',
  analysis     TEXT COMMENT '마디 화성 해설',
  voicing_hint VARCHAR(120) DEFAULT NULL COMMENT '추천 보이싱 메모',
  PRIMARY KEY (id),
  UNIQUE KEY uniq_measure_no (song_id, measure_no),
  CONSTRAINT fk_measures_song FOREIGN KEY (song_id) REFERENCES songs (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='곡의 마디';

-- ---------------------------------------------------------------------
-- 마디 안의 코드 (한 마디에 여러 코드 가능)
-- ---------------------------------------------------------------------
CREATE TABLE chords (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  measure_id     INT UNSIGNED NOT NULL,
  beat           DECIMAL(4,2) NOT NULL DEFAULT 0.00 COMMENT '마디 안 시작 박',
  beats          DECIMAL(4,2) NOT NULL DEFAULT 4.00 COMMENT '지속 박',
  symbol         VARCHAR(40)  NOT NULL COMMENT '코드 심볼 (예: Bbm7)',
  root           VARCHAR(8)   DEFAULT NULL,
  quality        VARCHAR(20)  DEFAULT NULL COMMENT 'm7/7/maj7/dim7/m7b5/7alt',
  bass           VARCHAR(8)   DEFAULT NULL COMMENT '슬래시 베이스',
  roman          VARCHAR(40)  DEFAULT NULL COMMENT '로마 숫자 기능 (예: ii7, V7, Imaj7)',
  function_label VARCHAR(120) DEFAULT NULL COMMENT '기능 설명 (토닉/도미넌트 등)',
  scale_name     VARCHAR(60)  DEFAULT NULL COMMENT '추천 스케일 (예: Dorian)',
  scale_alt      VARCHAR(120) DEFAULT NULL COMMENT '대안 스케일',
  guide_tones    VARCHAR(60)  DEFAULT NULL COMMENT '3도 / 7도',
  scale_notes    VARCHAR(120) DEFAULT NULL COMMENT '스케일 구성음',
  PRIMARY KEY (id),
  KEY idx_chords_measure (measure_id),
  CONSTRAINT fk_chords_measure FOREIGN KEY (measure_id) REFERENCES measures (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='마디별 코드와 화성 분석';

-- ---------------------------------------------------------------------
-- 릭 (재즈 기타 릭)
-- ---------------------------------------------------------------------
CREATE TABLE licks (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  slug          VARCHAR(120) DEFAULT NULL,
  title         VARCHAR(200) NOT NULL,
  pattern       VARCHAR(160) DEFAULT NULL COMMENT '진행 패턴 (예: ii-V-I Major in Ab)',
  progression   VARCHAR(200) DEFAULT NULL COMMENT '코드 진행 텍스트',
  key_center    VARCHAR(60)  DEFAULT NULL,
  difficulty    VARCHAR(40)  DEFAULT NULL,
  position_desc VARCHAR(80)  DEFAULT NULL COMMENT '프렛 포지션',
  tempo_bpm     SMALLINT UNSIGNED NOT NULL DEFAULT 120,
  beats         DECIMAL(5,2) NOT NULL DEFAULT 8.00 COMMENT '릭 전체 길이(박)',
  tab_text      MEDIUMTEXT COMMENT '6줄 ASCII 탭',
  notes_json    MEDIUMTEXT COMMENT '음표 배열 JSON (줄/프렛/음이름/MIDI/인터벌/해설)',
  description   TEXT,
  tips          TEXT COMMENT '연주 팁',
  is_seed       TINYINT(1) NOT NULL DEFAULT 0,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uniq_licks_slug (slug),
  KEY idx_licks_pattern (pattern),
  KEY idx_licks_key (key_center)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='재즈 기타 릭';

-- ---------------------------------------------------------------------
-- 마디 <-> 릭 연결 (진행 패턴 매핑)
-- ---------------------------------------------------------------------
CREATE TABLE measure_licks (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  measure_id INT UNSIGNED NOT NULL,
  lick_id    INT UNSIGNED NOT NULL,
  note       VARCHAR(120) DEFAULT NULL COMMENT '연결 메모',
  PRIMARY KEY (id),
  UNIQUE KEY uniq_measure_lick (measure_id, lick_id),
  KEY idx_ml_lick (lick_id),
  CONSTRAINT fk_ml_measure FOREIGN KEY (measure_id) REFERENCES measures (id) ON DELETE CASCADE,
  CONSTRAINT fk_ml_lick FOREIGN KEY (lick_id) REFERENCES licks (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='마디와 릭 매핑';

SET FOREIGN_KEY_CHECKS = 1;

-- 확인용
SELECT 'jazz_guitar_db 준비 완료' AS message;
