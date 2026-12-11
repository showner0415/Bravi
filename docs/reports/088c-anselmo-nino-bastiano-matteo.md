# 088c 보고서 — 메인 보강 ㄴ ③ 안셀모 · 니노 · 바스티아노 · 마테오 (2026-12-11)

계획 `docs/plans/088c-anselmo-nino-bastiano-matteo.md` v1.1 · 검토 라운드 1(design APPROVE · tech APPROVE) · 결정 2660~2665 · 가지 `story-088`(작업 폴더 `C:\godot\bravi-096e2`) · 커밋 계획 `df4eeb4` · C1 `46fd732` · C2(문서).

## 1. 한 일

- **소식 다섯**(`data/story/news/`): `nino_hears_name`(3장 뒤 wait 7) · `anselmo_abstain`(4장 뒤 5 — `guild_vote`의 한 표가 누구 것이었나) · `bastiano_after_kept` · `_failed` · `_declined`(4장 뒤 6, 끝마다 하나).
- **1막 끝 뒤 판 하나**: `data/commissions/variants/matteo_signature_{kept,failed,declined}.tres` × 페루초 · 무장 해제 · piazza, `data/tales/` 같은 이름 셋. 5장 끝 표시마다 사본 하나(088b의 길), 글은 묶음 둘(해냄 / 못 해냄 · 거절).
- **`guild_matteo` 끝 문장**(BACKLOG 093-5): "…필경사 니노가 이 가게 이름 앞에서 펜을 멈추더군요. 까닭은 묻지 않았어요."
- `data/day_schedule.tres`: ext 여덟 · `load_steps` 207(빠진 공백 고침) · `tales` · `news` 끝. `days` 0줄.
- 테스트: `tests/story_tables.gd`(`ACT_END_TALES` 셋째 줄 · `texts`) · `tests/chain_tests.gd`(`ACT_TEXT_KEYS` · `_act_copy_diff`의 `skip` · `_act_end_errors` ① ④ · T440 이름과 어김 셋) · `tests/score_script_tests.gd`(T490 78 → 80줄) · `provoke_` · `sequence_` · `timed_tests.gd`(나무 수 131 → 134) · `second_opponent_tests.gd` · `counter_art_tests.gd` · `stage_tests.gd`(표에 셋씩).
- 노트 `docs/story/characters.md`(안셀모 · 니노 · 바스티아노 · 마테오 · 페루초), 골든 넷(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`).
- 문서(C2): `DECISIONS.md` · `docs/rules/commissions.md`(막 끝 이야기 줄) · `BACKLOG.md`(093-5 · 088-1 닫음, 새 088-4) · `characters-audit.md` · 로드맵 091 · `PROGRESS.md` · `CLAUDE.md` 9장 한 구절 · `HANDOFF.md`.
- `scripts/` · 상대 · 날 파일 · 그림 0줄. 새 테스트 id 0.

## 2. 직접 실행해서 확인한 것 / 못 한 것

- `check.ps1` OK(트리 a972a56 — 테스트 조각 A~D 339개 ALL PASS, storygold 42 · 100 OK, UI 73장) · `-Long` OK(storygold500 · storylong 3000) · `-Full`(C2 문서 트리 — HANDOFF에 결과).
- 골든 넷의 처음 다른 날 **60**(넷 모두, `other` 0).
- 걷기 여섯 손(`C:\godot\bravi-088-gold\c3\walk.txt` ↔ `c2\walk.txt`): `1-end` · 잘리는 창 · `bandend` · `walkchap` · `walkcameo` · `walkgap` 같음. 다름은 `1-98` made +1(여섯 손) · `walkqueue` 2 → 3 · `walknews` · `walksum`뿐.

| 손 | 니노 소식 | 안셀모 소식 | 바스티아노 소식(끝) | 마테오 판(사본) | `walkqueue` |
|---|---|---|---|---|---|
| always | 40 | 51 | 52(kept) | 63(kept) | 3 |
| half | 51 | 65 | 66(failed) | 84(kept) | 3 |
| halfb | 50 | 64 | 65(failed) | 81(kept) | 3 |
| declinekey | 42 | — | 56(declined) | 71(declined) | 3 |
| fail | 57 | 71 | 72(failed) | 89(failed) | 3 |
| failhurt | 57 | 71 | 72(failed) | 89(failed) | 3 |

  새 소식 다섯 · 사본 셋이 모두 적어도 한 손에 섰다(2647 "내세우는 조건").
- 눈 판정(`sonnet`) `counter-ch4-side`: 판 안 · 잘림 0 · 겹침 0 · 깨진 글자 0, 끝 문장 보임.
- **못 한 것**: 게임 창에서의 플레이(마테오 판의 손맛 · 소식 카드가 뜨는 모습).

## 3. 계획과 다르게 한 것

- 차례표 이름을 `story088c` 대신 `story-096e2`로 — 머리에 남은 죽은 표를 같은 이름으로 이어받았다.
- UI 찍기는 바탕 견줌 없이(`vs base: n/a`) 73장 OK로 끝났다. 받아들이는 다름 목록의 `counter-ch4-side`만 눈으로 봤다.

## 4. 사용자가 결정해야 할 것

- 결정 2650(늘 해냄 한도 40% / 42%)은 여전히 답 없음 — (가) 40%로 갔다. 088c는 어느 답에도 그대로다.
- `walkqueue` 최대가 2 → 3으로 올랐다(계획의 한도 3 안). 기다리는 이야기가 더 쌓이는 계획은 이 수를 본다.

## 5. 다음 작업 제안

- 089(로드맵 091의 차례). 088 묶음의 가지 `story-088`은 아직 공용 `stage6-content`에 들지 않았다 — 규칙 갈래 R08f와 수(T490 줄 · 나무 수)를 합쳐 다시 세야 한다.

## 088 묶음 요약

088(증인 칸 — 2 · 5장 끝 글 아래 손님 줄) · 088b(아델레 · 세라피나 — 1막 끝 뒤 판 둘 · 소식 셋 · 5장 끝 한 구절) · 088c(이 보고서)로 1막 메인 인물 여섯의 S1 · 놀라움이 판이나 소식에 닿았다. 1~60일차의 결투 판은 하나도 늘지 않았고(늘 해냄 72/180 = 40%), 늘어난 판 셋은 모두 1막 끝 뒤 다시 온 손님 길이다. `scripts/`는 088의 증인 칸뿐.
