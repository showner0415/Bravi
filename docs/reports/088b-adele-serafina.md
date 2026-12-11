# 보고서 088b — 메인 보강 ㄴ ② 아델레 · 세라피나 (2026-12-11)

계획 `docs/plans/088b-adele-serafina.md` v1.1. 검토 라운드 2: 1회 design APPROVE · tech REVISE(T1 · T2 — 차단 둘 · 통과 조건이 구체적이라 메인이 계획의 그 절을 고침), 2회 tech APPROVE(design 이전 승인 유지). 작업 폴더 `C:\godot\bravi-096e2` · 가지 `story-088`. 커밋 계획 `5ff89db` · C1 `1726e6d` · C2(문서).

## 1. 한 일

사용자 결정 2650은 답이 없어 **(가) 한도 40% 그대로**로 갔다 — 늘 해냄 손의 1~60일차에 결투 판을 더하지 않는다.

- **1막 끝 뒤의 판 둘**(결정 2653 — 장 밖 이야기, 5장의 끝마다 사본 하나, 날 목록 밖 · 다시 온 이야기 길로 선다):
  - 「공증인 견습 아델레」 × 아고스티노 · 다리 지정 · court — `data/commissions/variants/notary_adele_kept` · `_failed` · `_declined.tres`, `data/tales/` 같은 이름 셋.
  - 「건너편 의뢰소 세라피나」 × 바르톨로 · 대련(세 번 무너뜨림, 벰 0) · piazza — 끝을 보는 판을 사러 온 손님을 이리로 보내고, 해내면 "정정하겠습니다" — `redirect_serafina_kept` · `_failed` · `_declined.tres`, 이야기 셋.
- **소식 셋**: `data/story/news/adele_copyist.tres`(1장 뒤 wait 6) · `serafina_sign_bent.tres` · `serafina_sign_plain.tres`(3장 뒤 wait 8, `story.oath_bent`로 가름).
- **5장 해낸 끝 글 한 구절**: `data/story/chapter_05.tres` — "…공증인이 펜을 들었고, 곁에서 받아 적는 견습은 아델레였다."
- `data/day_schedule.tres`: ext_resource 아홉 · `load_steps` 181 → 190 · `tales` · `news` 끝(`days` 0줄).
- 테스트: 새 **T440**(막 끝 이야기 — `tests/chain_tests.gd`) · 표 `Tables.ACT_END_TALES` · `PAIRED` 한 줄(`tests/story_tables.gd`) · T404 `_same_duel_base` · T410 `_once_errors` · T198 ② `_w2_rep`(`tests/stage6_tests.gd`)가 사본 셋을 한 단위로 · T167 바뀐 직함 표 `RENAMED`(`tests/counter_art_tests.gd`) · T421 ④(`long_frame_tests.gd`) · T490 74 → 78줄(`score_script_tests.gd`) · 의뢰 나무 수 125 → 131(`provoke_` · `sequence_` · `timed_tests.gd`) · 상대 명단(`fifth_` · `second_opponent_tests.gd`) · 무대 표(`stage_tests.gd`) · 주석(`week2_frame_tests.gd`) · 088의 T523 · T524 → **T441 · T442**(`story_screen_tests.gd` — 규칙 갈래의 같은 번호와 겹침).
- 골든 넷 다시 씀(`tests/golden/story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory`), 인물 노트 `docs/story/characters.md`(아델레 · 세라피나 · 아고스티노 · 바르톨로).
- `scripts/` 0줄 · 새 그림 0 · 날 파일 0 · R08e · f 목록의 의뢰 0줄.

## 2. 확인한 것 / 못 한 것

- `check.ps1 -Turn story-088 -Budget 450` **CHECK: OK**(트리 `a6bfe40` — 테스트 A~D 404개 + 통계 9 ALL PASS, 스모크 · 카운터 · storygold · storygold100 · 상대 57 · 패턴 125 · UI 158장), `-Long` **CHECK: OK**(storygold500 · storylong 3000).
- 골든(verifier): 처음 다른 날 넷 모두 **60**(60일차 폐점의 `tale_missed` 표시부터).
- 걷기 여섯 손(verifier, 바탕 `C:\godot\bravi-088-gold\c1\walk.txt` ↔ `c2\walk.txt`):

| 손 | 아델레 소식 | 간판 소식 | 아델레 판 | 세라피나 판 | `1-end` | `walkqueue` | `bandend` |
|---|---|---|---|---|---|---|---|
| always | 11 | 41 bent | 61 kept | 62 | 72/180 = 40(그대로) | 2 | 60 OK |
| half | 13 | 52 plain | 82 kept | 83 | 84/243 = 35 | 2 | 81 OK |
| halfb | 13 | 51 bent | 79 kept | 80 | 84/234 = 36 | 2 | 78 OK |
| declinekey | 11 | 43 bent | 69 declined | 70 | 73/204 = 36 | 2 | 68 OK |
| fail | 22 | 58 plain | 87 failed | 88 | 85/258 = 33 | 2 | 86 OK |
| failhurt | 22 | 58 plain | 87 failed | 88 | 85/172 = 49 | 2 | 86 OK |

  - 받아들이는 다름: `walkratio,*,1-98` 여섯 줄 made +2(fought 그대로), `walkgapwin,halfb,1-98` 8,79 → 8,91. 판 둘이 더해진 데서 따라오는 `walkfoe` · `walkmoney` · `walksum` · `walknews` 줄도 달랐다(계획의 목록에는 없었다 — 3번). `walkchap` · `walkcameo` · `walkgap` · 잘리는 창은 같다.
  - 소식 셋 모두 여섯 손에 섰다(2647 "내세우는 조건" 지남).
- 눈 판정(sonnet, 창으로 찍은 `closing-ch5-kept` · `closing-ch5-cameo`): 둘 다 OK — 끝 문장이 끝까지, 카드 안, 겹침 · 깨진 글자 0.
- **못 한 것**: 게임 창에서의 플레이(61 · 62일차의 사연 · 정산 글, 꼬리표 " · 다시 온 손님"), 손맛. 봇 단계는 돌리지 않았다(새 의뢰는 대본 채점 줄).

## 3. 계획과 달라진 것

1. **계획이 놓친 단언 둘**을 구현에서 더했다: T198 ②(새 의뢰의 조합이 다른 의뢰와 달라야 함 — 사본 셋끼리와 `throw_match_s1_kept`)는 `_w2_rep`로 사본 셋을 대표 하나로 보고, T167 ①(그림 하나에 이름 하나)은 표 `RENAMED`로 `adele.png`의 두 직함("니노의 누이 아델레" · "공증인 견습 아델레")을 받아들인다.
2. 걷기의 다름에 `walkfoe` · `walkmoney` · `walksum`이 더 있었다 — 판 둘(× 01 · 05)과 그 보수가 더해진 결과라 받아들였다.
3. 소식 `adele_copyist`의 글은 design 제안으로 흐렸다("…줄을 섰다. 무슨 일인지는 말하지 않았다." 51자).
4. 인물 노트의 아델레 S1 줄은 옛 글의 남은 몫(1 · 4장 뒤 부탁, 5장 사건 글)을 "노트만"으로 뒤에 남겼다 — (나)로 옮기거나 072에서 쓸 몫.
5. T424의 판 셈은 파일마다 세어 아델레 5 · 세라피나 12로 찍힌다(사본 셋을 따로). 플레이어가 만나는 판으로는 아델레 1 → 3(소식 · 끝 글 · 판), 세라피나 7 → 9.

## 4. 사용자가 결정할 것

- **2650(여전히 열림)**: 한도 (가) 40% 그대로로 갔다. (나) 42%를 고르면 계획 "(나)로 옮길 때"의 여섯 줄로 판을 4장 뒤로 옮긴다.
- 판 S-U(088의 증인 줄 — 막지 않는 판)는 그대로 열려 있다. 볼 거리 하나 더: 61 · 62일차의 두 판이 엔딩(60) 바로 뒤에 "다시 온 손님"으로 읽히는가.

## 5. 다음

088c(안셀모 놀라움 · 니노 +1 · 바스티아노 +1 · 마테오 S1 · BACKLOG 093-5 · 088-1). 088 묶음의 끝이라 088c 뒤에 `-Full`과 "다음은 089".
