# 088b — 메인 보강 ㄴ ② 아델레 · 세라피나: 1막 끝 뒤의 판 둘 · 소식 셋 · 5장 끝 한 구절

- 계획 번호 088b(088 묶음의 둘째 덩어리), 버전 **v1.1**(2026-12-11 — v1 검토 1회: design APPROVE · tech REVISE. 메인이 고침: T1 → 목표 3 · V1 b(`1-98` 창은 받아들이는 다름), T2 → C1b ⑫ · C2(빠진 자리 넷 · Grep 0건), 비차단 — design: `adele_copyist` 글을 흐림(④), tech: V1 b에 `walkqueue`의 V0 값)
- 단계: 1~6단계 끝, 진행 중 ① 메인 스토리(로드맵 `docs/plans/091-long-run-roadmap.md`, 088 `docs/plans/088-main-cast-rewrite.md` v2의 2650 · 2651 범위)
- 번호: 결정 **2653~2659**, 새 테스트 **T440**(chain_tests.gd), 088의 T523 · T524 → **T441 · T442**로 옮김(작업 C1b ⑫ — 규칙 갈래와 겹침, 아래 "규칙 갈래에 알릴 파일")
- 작업 나무 `C:\godot\bravi-096e2`, 가지 `story-088`, 바탕 `f4dac91`. 차례표 이름 `story-088`. 걷기 바탕 `C:\godot\bravi-088-gold\c1\walk.txt`(088 V1 b — 다시 돌리지 않음), 이 계획의 산출 폴더 `C:\godot\bravi-088-gold\c2\`(나무 밖)
- 사용자 결정 2650: 088b 앞에 답이 없다 → **(가) 한도 40% 그대로**로 쓴다. (나)가 뒤에 오면 "(나)로 옮길 때" 절의 줄만 고친다.

## 근거

- 088 v2 33~48행(088b · 088c 범위 표), 76행(2647 "내세우는 조건" — 판 셈으로 내세우는 줄은 걷기에서 적어도 한 손에 선다), 113~124행(2650), 192~207행(2651 · 공통 제약 196행), 223~226행(규칙 갈래 알림), 111행(`-Full`은 088 묶음의 마지막 덩어리 끝).
- 088 보고서 2절: V0 `walkratio,always,1-end,72,180,40`(여유 0), `bandend,half,81,60-85,OK`, 장 첫날 늘 해냄 5 · 20 · 33 · 46 · 60 · 엔딩 60.
- `docs/story/characters.md` adele(349~361행 — S1 · 놀라움 〔노트만 → 088〕) · serafina(319~332행 — S1 · 놀라움 〔노트만 → 088〕, 놀라움 = "끝을 보는 판을 청하러 온 손님을 이쪽 가게로 돌려보낸다").
- 이야기 줄의 동작(`scripts/economy/tale_line.gd`): `on_close`(167행)는 첫날(`from_day`)에 정산하지 않은 끝 없는 이야기에 `tale_missed.<id>`를 적는다 — 날 목록에 없어도 적고, `_never_stands`(410행)가 참이면(제 `excluded_flags`가 섰다) 적지 않고 옛 표시를 지운다. `requires_flags`를 남기는 이야기가 없으면(`story.end.*`는 장이 남긴다) `_never_stands`는 거짓이다. `waiting`(199행)은 `_t_allowed_by`가 참인 것만 센다. missed 표시가 있고 허락되면 다시 온 이야기 몫(`tale_returns_per_day` 1)으로 선다(꼬리표 " · 다시 온 손님").
- 5장(`edict`)은 `retry_limit` 2라 곁 이야기가 없어야 한다(chapter_tests 1154) — 5장 끝 뒤의 판은 장 이야기로 못 둔다.
- 소식(`scripts/story/story_text.gd` `news_problems` 280~345행): 자리 = 다음 장 `min_day` − 이 장 `min_day` − 2, 열쇠가 다시 오는 날(2 · 4)은 피함, 같은 자리의 두 줄은 서로 배타. sheath(자리 13, 쓰인 3) · ledger(자리 11, 쓰인 3 · 6 · 11, 088c 니노가 하나 더).
- T404 조합 열쇠(`tests/chain_tests.gd` 455~566행): 조건 스크립트(+부위) + 상대 파일, 한 열쇠에 단위 둘까지 · 둘이면 `Tables.PAIRED` 줄. 아고스티노(05) × 다리(`target_part` 5)는 빈 열쇠, 바르톨로(01) × 대련은 `throw_match_s1_kept` 하나뿐.
- 확인의 꼴: `docs/rules/workflow.md` 20~34행.

## 목표와 범위

이 계획으로 확인할 결과:

1. **아델레 1 → 판 셋**: 1장 끝 뒤 소식 하나(공증인 사무소에서 결투 기록을 베낀다 — 복선) · 5장 해낸 끝 글의 한 구절("곁에서 받아 적는 견습은 아델레였다" — 놀라움) · 1막 끝(5장 끝 표시) 뒤 「공증인 견습 아델레」의 판 하나(아고스티노 × 다리).
2. **세라피나 7 → 9**(2651의 "7 → 8"에 간판 소식 하나가 더해짐 — 2656): 3장 끝 뒤 간판 소식 하나(`story.oath_bent`로 가른 두 줄 가운데 하나가 선다) · 1막 끝 뒤 「건너편 의뢰소 세라피나」의 판 하나(끝을 보는 판을 사러 온 손님을 이리로 보내고, 바르톨로 × 대련으로 고쳐 적음 — 놀라움, 해내면 "정정하겠습니다").
3. **늘 해냄 `walkratio,always,1-end` 72/180 = 40 그대로**, 모든 손의 `walkratio`의 `1-end`와 엔딩으로 잘리는 창(`15-34` · `35-54` · `55-74` · `75-end`) · `bandend` · `walkchap` · `walkcameo` · `walkgap` 줄이 V0과 같다. **`walkratio,<손>,1-98` 여섯 줄은 받아들이는 다름**(T1 — 이 창은 엔딩 날로 자르지 않고 새 판 둘이 모든 손에서 98일 안에 선다: made ≤ V0 + 2 · fought 그대로, 늘 해냄 85/294 → 87/294), `walkgapwin,*,1-98`도 바뀔 수 있는 줄이다(바뀌면 보고서에 적는다). `walkqueue`는 3 이하.
4. 두 판은 늘 해냄 손에서 61 · 62일차에 "다시 온 손님"으로 선다(엔딩 60 뒤 — 091 긴 틀에서는 1막과 2막 사이의 막간).

**완료 기준**: `check.ps1 -Turn story-088 -Budget 450` `CHECK: OK`(골든 넷을 다시 쓴 뒤) · `-Long` 한 번 OK, 걷기 여섯 손의 견줌이 "확인" 절의 기대대로, UI 다름이 받아들이는 목록 안, 새 의뢰 둘의 대본 채점 줄 넷이 통과.

범위 밖: 새 그림 · 새 인물 · 새 상대 · `scripts/` 0줄. R08의 조건 · 덧조건(`modifiers` · SEQUENCE · PROVOKE · 시간 창)은 쓰지 않는다. R08e · f가 바꿀 의뢰 16판(`docs/plans/R08-quest-variety-roadmap.md` 139~154행)의 파일은 고치지 않는다. 증인 줄(`cameos`)과 BACKLOG 088-1은 고치지 않는다(088c).

## 설계 결정

**2653. 가르는 길은 (ㄱ) 장 밖 이야기 — 끝마다 사본 하나, 날 목록 밖, 다시 온 이야기 길.** 사람마다 의뢰 사본 셋(`_kept` · `_failed` · `_declined`)과 이야기 셋. 의뢰의 `requires_flags` = [`story.end.edict.<제 끝>`], `excluded_flags` = 나머지 두 끝(kept · failed · declined 차례). 이야기는 `from_day` 60(5장 `min_day`), `until_day` 0, `decline_returns` · `decline_wait_days` 0 · 0(돌려보내면 닫힌다), `chapter` · `chain` 빔. **어느 날 파일에도 넣지 않는다** — 60일차 폐점에 `tale_missed`가 적히고(허락 안 된 사본도 — 끝 표시는 장이 남겨 `_never_stands`가 거짓), 5장이 끝나 제 끝의 사본만 허락되면 다시 온 이야기 몫으로 선다. 다른 두 사본은 `excluded_flags`가 서서 표시가 지워진다.
- 사본 셋의 글은 **같다**(끝을 가리지 않는 글 — 사본은 표시 칸만 다름). 그래서 (나)로 옮길 때 사본 둘을 지우고 칸만 바꾸면 된다. T440이 사본끼리 표시 칸 밖이 같음을 지킨다.
- 이야기의 차례: `day_schedule.tres` `tales` 끝에 아델레 셋, 그다음 세라피나 셋 → 다시 온 몫이 하루 하나라 아델레가 먼저(늘 해냄 61 · 62, 반반 82 · 83, declinekey 69 · 70, fail 87 · 88 — 어림, V1 b가 적는다).
- 왜 (ㄴ) · (ㄷ)이 아닌가: (ㄴ) 5장은 곁 이야기를 못 받는다(`retry_limit` 2). (ㄷ) 끝 셋을 하나로 묶는 표시가 없다(`story.act.<막>`은 장이 **열릴** 때 서고, 2막 장이 아직 없다) — 사본이 필요하다. 되돌리기 쉬움: 데이터 12파일 · 표 두 줄.

**2654. 아델레 — 소식 · 5장 끝 한 구절 · 판(아고스티노 × 다리).**
- 소식 `adele_copyist`: `after_chapter` sheath, `wait_days` 6(자리 13 안, 2 · 4 · 3 밖), `needs_end` "done"(1장의 세 끝 모두 — 해냄 · 못 해냄 · 거절 어느 손에도 맞는 글). 글에 "니노"를 넣지 않는다(088c의 니노 셈을 흐리지 않게). 날: 늘 해냄 11 · declinekey 11 · 반반 13 · fail 22(어림).
- 5장 `end_text_kept`에 한 구절(놀라움). 못 해냄 · 거절의 글은 그대로 — 그 손에서는 판의 의뢰인 이름 「공증인 견습 아델레」가 놀라움을 맡는다. 증인 줄에는 두지 않는다(2647).
- 판 `notary_adele_*`: 제 기록에 결투장을 낸 아고스티노 — "적힌 건 고치지 않아요"(세라피나의 "정정"과 맞서는 짝). 조건 다리 지정(`target_part` 5 — 동생의 손을 떠올려 "손은 건드리지 마세요"), 무대 court(1장의 메아리), 귀띔 "막기만 하면 꾸짖듯 찔러"(T349 낱말 "꾸짖"). T404: 05 × `target_part_condition.gd:5`는 빈 열쇠 — 단위 하나.

**2655. 세라피나 — 간판 소식 쌍 · 판(바르톨로 × 대련).**
- 소식 `serafina_sign_bent` · `serafina_sign_plain`: `after_chapter` ledger, `wait_days` 8(자리 11 안, 2 · 4 · 3 · 6 · 11 밖 — 088c에는 1 · 5 · 7 · 9 · 10이 남는다), `needs_end` "done". `story.oath_bent`로 가른다(bent = `requires_flags` [story.oath_bent], plain = `excluded_flags` [story.oath_bent] — `appeal_count_bent` · `appeal_count_plain`과 같은 꼴). 둘 다 2장 `cross_notice`(붙었다 떨어진 쪽지 "첫 피까지도 받음")를 받아 간판에 새긴다. bent는 한 줄을 더 — "펜 쥔 손은 베지 않음"(`noble_ledger`의 "그 손으로는 한동안 펜을 못 쥔다"를 받는 찌름). 날: 늘 해냄 41 · declinekey 43 · 반반 52 · fail 58(어림).
- 판 `redirect_serafina_*`: 손님은 세라피나 자신(2656). 조건 대련(세 번 무너뜨림, 벰 0 — "끝 대신 세 번 무너뜨리는 대련으로 고쳐 적었다"), 상대 바르톨로(걸핏하면 결투장 — S2 "끝을 보는 판 쪽에 기욺"의 앞 그림자, 귀띔 "막히면" — T349), 무대 piazza. T404: 01 × `spar_condition.gd`는 `throw_match_s1_kept` 하나 → 둘째 단위, `Tables.PAIRED`에 `[["redirect_serafina_declined.tres", "throw_match_s1_kept.tres"], 2655]`(대표 = 단위 파일의 정렬 첫째). 같은 연계 아님(③ 해당 없음).

**2656. 세라피나 놀라움의 손님 = 세라피나 자신**(작업 0에서 고를 것 — 여기서 고름). 끝을 보는 판을 사러 온 손님은 무대 밖에 둔다. 까닭: 사본이 셋이라 직함만인 손님(UNNAMED)은 T422("직함은 한 파일에만")에 걸리고, 세라피나가 값을 "장부를 고치는 값"으로 내야 S1 "'정정하겠습니다'를 받는다"가 판 안에 선다. 2651이 놀라움의 고리(3장 bent 문단 "백작 댁 일")를 판에 두었던 것은 소식 쌍으로 옮긴다(판 사본이 갈래마다 곱절로 느는 것을 피함). "백작 댁 일은 안 받음"은 쓰지 않는다 — 세라피나가 ⑦ 항소에서 백작 댁 대리로 서는 날(38 · 43 · 49 · 54)과 엇갈린다.

**2657. 테스트의 틀: 막 끝 이야기 표 `Tables.ACT_END_TALES`와 T440.** `tests/story_tables.gd`에 표 하나. T404의 `_same_duel_base`가 한 줄의 사본 셋을 한 단위로 보고, T410의 `_once_errors`는 표의 이야기를 건너뛰며(한 번뿐인 판이 아님 — 날 파일 머리가 아니다), 새 T440이 표의 규칙을 본다. T421 ④의 기대 = 정렬한 끝 표시 셋(`story.end.edict.declined` · `.failed` · `.kept`).

**2658. (나)로 옮기는 줄**(아래 "(나)로 옮길 때"). 이 계획은 그 줄을 적기만 한다.

**2659. 테스트 번호.** 스토리 갈래는 T440~T489(R08 로드맵 11행이 스토리 몫으로 남긴 칸)를 쓴다. 088이 쓴 T523 · T524는 규칙 갈래의 T523(`overlay_tests.gd`) · T524(`practice_screen_tests.gd`, 작업 나무 `C:\godot\bravi-r02b`)와 id가 겹쳐 합치면 같은 id가 둘이 된다 → 이 계획이 T441 · T442로 옮긴다(id 글만, 함수 이름은 그대로). 메인 지시의 "T525부터"는 규칙 갈래 R08e의 T525(`overlay_tests.gd` 40행)와도 겹쳐 쓰지 않는다.

**판 셈(T424 INFO — 파일마다 하나):** 아델레 +4(소식 1 · 사본 3), 세라피나 +5(소식 2 · 사본 3), 아고스티노 · 바르톨로 +3씩. 보고서에는 "플레이어가 만나는 판"으로 쓴다 — 아델레 1 → 3, 세라피나 7 → 9, 아고스티노 · 바르톨로 +1.

## 새 데이터 전문

글자 수는 공백 · 문장부호를 넣어 센 값이다(구현자는 고치지 않는다 — 다르면 테스트가 잡고, 그때 메인에게). 정산 글은 56자 이하 · 숫자 · 큰따옴표 · 역슬래시 · "치료비" · "%" 없음(T59의 규칙을 스스로 지킴 — 두 의뢰는 `client_line_tests.gd` `PATHS`에 넣지 않는다). 사연은 문단 둘(줄바꿈 하나) · 280자 이하 · 귀띔은 첫 문단. `duel_music`은 두지 않는다(T6173 — 예외 열여섯 밖은 빈 칸).

### ① 아델레의 의뢰 — `data/commissions/variants/notary_adele_kept.tres`(사본 `_failed` · `_declined`는 마지막 두 줄만 다름)

```
[gd_resource type="Resource" script_class="Commission" load_steps=8 format=3]

[ext_resource type="Script" path="res://scripts/commission/commission.gd" id="1_commission"]
[ext_resource type="Script" path="res://scripts/commission/commission_condition.gd" id="2_condition"]
[ext_resource type="Script" path="res://scripts/commission/target_part_condition.gd" id="3_target_part"]
[ext_resource type="Resource" path="res://data/opponents/opponent_05.tres" id="4_opponent"]
[ext_resource type="Resource" path="res://data/stages/court.tres" id="5_stage"]
[ext_resource type="Texture2D" path="res://assets/art/clients/adele.png" id="6_portrait"]

[sub_resource type="Resource" id="condition_legs"]
script = ExtResource("3_target_part")
target_part = 5

[resource]
script = ExtResource("1_commission")
client_name = "공증인 견습 아델레"
dialogue = "공증인 사무소의 견습 아델레예요. 도장 대련을 받아 적은 제 기록에 아고스티노 사범님이 결투장을 내셨어요. '사범이 먼저 물러섬', 본 대로 적었을 뿐인데요. 그분은 막기만 하면 꾸짖듯 찔러 온대요.
적힌 건 고치지 않아요. 그렇다고 칼로 끝까지 갈 일도 아니고요. 손은 건드리지 마세요. 다리에 한 줄이면 판이 끝나요. 그 판도 제가 받아 적을 거예요."
opponent = ExtResource("4_opponent")
opponent_posture_max = 7
opponent_recover_posture = 3
stage = ExtResource("5_stage")
client_portrait = ExtResource("6_portrait")
conditions = Array[ExtResource("2_condition")]([SubResource("condition_legs")])
base_reward = 45
tip_max = 25
reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}
haggle_min_stars = 3
success_line = "다리에 한 줄, 그걸로 끝났어요. 사범님이 기록에 서명하셨어요."
decline_line = "알겠어요. 그 결투장도 제가 받아 적어 둘게요."
fail_line = "다리에 줄은 없었어요. 기록은 그대로인데 판은 사범님 쪽으로 적혔어요. 드릴 게 없어요."
partial_line = "끝은 났는데 다른 데를 베셨대요. 그것도 그대로 적혔어요. 덜게요."
requires_flags = PackedStringArray("story.end.edict.kept")
excluded_flags = PackedStringArray("story.end.edict.failed", "story.end.edict.declined")
```

- 글자 수: 사연 첫 문단 111 · 둘째 86(합 198), success 35 · decline 26 · fail 49 · partial 37.
- 조건 칸은 `legs_only_s1_kept.tres`와 같다(`target_part` 5만, 벌점은 기본값) — 대본 줄을 경로만 바꿔 쓴다. 자세 7 · 3은 `sheath_adele` · `dance_beat`(같은 상대)와 같다.
- `_failed`: `requires_flags = PackedStringArray("story.end.edict.failed")`, `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.declined")`.
- `_declined`: `requires_flags = PackedStringArray("story.end.edict.declined")`, `excluded_flags = PackedStringArray("story.end.edict.kept", "story.end.edict.failed")`.

### ② 세라피나의 의뢰 — `data/commissions/variants/redirect_serafina_kept.tres`(사본은 ①과 같은 꼴로 마지막 두 줄만)

```
[gd_resource type="Resource" script_class="Commission" load_steps=8 format=3]

[ext_resource type="Script" path="res://scripts/commission/commission.gd" id="1_commission"]
[ext_resource type="Script" path="res://scripts/commission/commission_condition.gd" id="2_condition"]
[ext_resource type="Script" path="res://scripts/commission/spar_condition.gd" id="3_spar"]
[ext_resource type="Resource" path="res://data/opponents/opponent_01.tres" id="4_opponent"]
[ext_resource type="Resource" path="res://data/stages/piazza.tres" id="5_stage"]
[ext_resource type="Texture2D" path="res://assets/art/clients/serafina.png" id="6_portrait"]

[sub_resource type="Resource" id="condition_spar"]
script = ExtResource("3_spar")
topples_needed = 3
partial_scores = PackedInt32Array(0, 25, 50)
wound_score = 0
hold_hint = "치지 마라"

[resource]
script = ExtResource("1_commission")
client_name = "건너편 의뢰소 세라피나"
dialogue = "건너편 세라피나예요. 어제 우리 가게에 끝을 보는 판을 사러 온 손님이 있었어요. 바르톨로가 길에서 어깨를 부딪쳤다고 결투장을 냈대요. 그 사람은 막히면 성질을 못 이기고 크게 휘둘러요.
그 손님은 이리로 보냈어요. 우리 장부엔 이제 그런 줄을 안 적거든요. 끝 대신 세 번 무너뜨리는 대련으로 고쳐 적었고, 바르톨로도 받았어요. 베지는 마세요. 값은 제가 내요. 장부를 고치는 값이에요."
opponent = ExtResource("4_opponent")
opponent_posture_max = 2
opponent_recover_posture = 1
stage = ExtResource("5_stage")
client_portrait = ExtResource("6_portrait")
conditions = Array[ExtResource("2_condition")]([SubResource("condition_spar")])
base_reward = 50
tip_max = 25
reputation_effect = {"accept": 0, "success": 3, "fail": -1, "win": 1}
haggle_min_stars = 3
success_line = "세 번 무너지고 바르톨로가 칼을 거뒀어요. 장부의 그 줄, 정정하겠습니다."
decline_line = "그래요. 그 손님은 다른 데를 찾겠죠. 우리 가게만 아니면요."
fail_line = "세 번을 못 채웠어요. 바르톨로가 다시 끝을 보자고 해요. 값은 못 드려요."
partial_line = "무너뜨리긴 했는데 피를 봤어요. 그 줄은 반만 고쳐졌네요. 덜게요."
requires_flags = PackedStringArray("story.end.edict.kept")
excluded_flags = PackedStringArray("story.end.edict.failed", "story.end.edict.declined")
```

- 글자 수: 사연 첫 문단 104 · 둘째 112(합 217), success 41 · decline 34 · fail 42 · partial 37.
- 조건 칸은 `dance_hall.tres` · `throw_match_s1_kept.tres`와 같다(대련 셋 · 0/25/50 · 벰 0 · "치지 마라"). 자세 2 · 1은 같은 상대 · 같은 조건의 `throw_match_s1_kept`와 같다.
- 사연은 1 · 3 · 5장의 어느 끝에도, `story.oath_bent` 어느 쪽에도 맞는다(이 가게와의 지난 판을 말하지 않는다).

### ③ 이야기 여섯 — `data/tales/<id>.tres`

`sheath_adele.tres`(이야기)의 꼴(`load_steps=3`, `1_tale` 스크립트 + `2_commission`)대로. id = 파일 이름 = 의뢰 파일 이름:

| id | commission | from_day | until_day | decline_returns | decline_wait_days | chapter | chapter_wait_days | chain |
|---|---|---|---|---|---|---|---|---|
| `notary_adele_kept` · `_failed` · `_declined` | `res://data/commissions/variants/<같은 id>.tres` | 60 | 0 | 0 | 0 | `&""` | 0 | `&""` |
| `redirect_serafina_kept` · `_failed` · `_declined` | 같음 | 60 | 0 | 0 | 0 | `&""` | 0 | `&""` |

### ④ 소식 셋 — `data/story/news/<id>.tres`

`cross_notice.tres`의 꼴(`load_steps=2`) 그대로:

| id | text | after_chapter | wait_days | needs_end | requires_flags | excluded_flags |
|---|---|---|---|---|---|---|
| `adele_copyist` | `공증인 사무소 앞에서 아델레가 서류 꾸러미를 안고 줄을 섰다. 무슨 일인지는 말하지 않았다.`(51자 — v1.1: design 제안으로 흐림, 5장 끝 글의 "받아 적는 견습"을 미리 말하지 않게) | `&"sheath"` | 6 | `"done"` | 빔 | 빔 |
| `serafina_sign_bent` | `세라피나가 건너편 간판에 '첫 피까지도 받음'을 새겼다. 밑에 한 줄 더, '펜 쥔 손은 베지 않음.'`(57자) | `&"ledger"` | 8 | `"done"` | `PackedStringArray("story.oath_bent")` | 빔 |
| `serafina_sign_plain` | `세라피나가 건너편 간판에 '첫 피까지도 받음'을 새겼다. 붙었다 떨어지던 쪽지 자리다.`(48자) | `&"ledger"` | 8 | `"done"` | 빔 | `PackedStringArray("story.oath_bent")` |

### ⑤ 5장 해낸 끝 글 — `data/story/chapter_05.tres` 81행

- 전: `end_text_kept = "바스티아노의 칼이 끝내 광장 돌바닥에 떨어졌다. 그는 제 빈손을 오래 보다가 칼을 주워 칼집에 넣었다. 시의 공증인이 펜을 들었다."`(73자)
- 후: `end_text_kept = "바스티아노의 칼이 끝내 광장 돌바닥에 떨어졌다. 그는 제 빈손을 오래 보다가 칼을 주워 칼집에 넣었다. 시의 공증인이 펜을 들었고, 곁에서 받아 적는 견습은 아델레였다."`(94자 — `EVENT_MAX` 120 안, 숫자 없음, "니노" 없음 — chapter_tests 1177 · 1189)
- 못 해냄 · 거절 글, 증인 줄(`cameos`)은 그대로.

## 작업 목록

### 작업 0 — 메인(읽기 · 바탕 복사, 코드 0줄)

| # | 무엇 | 완료 확인 |
|---|---|---|
| ① | `docs/DECISIONS.md`에서 `^- 265[3-9]\.` Grep, 테스트에서 `"id": "T44[0-2]"` Grep | 둘 다 0건(있으면 번호를 다음 빈 자리로 밀고 이 계획의 번호를 한꺼번에 고친다) |
| ② | 새 이름 Grep: `notary_adele` · `redirect_serafina` · `adele_copyist` · `serafina_sign_` · `ACT_END_TALES`(`data/` · `tests/` · `scripts/`) | 0건 |
| ③ | 골든 바탕 복사: `C:\godot\bravi-096e2\tests\golden\*.txt` → `C:\godot\bravi-088-gold\c2\golden_before\`(나무 밖, `f4dac91` 그대로의 골든) | 파일 수가 원본과 같음 |
| ④ | R08 16판 목록(`C:\godot\bravi-096e2\docs\plans\R08-quest-variety-roadmap.md` 139~154행)에 `noble_ledger` · `throw_match_s1_kept` · `dance_hall` · `legs_only_s1_kept`가 있는지 본다(이 계획은 그 파일들을 **고치지 않고** 본뜨기만 한다 — 있으면 "규칙 갈래에 알릴 파일"에 그 이름을 더해 보고서에) | 확인 줄 하나 |

### C1a — 데이터(구현자)

| # | 파일 | 무엇 | 완료 확인 |
|---|---|---|---|
| 1 | 새 `data/commissions/variants/notary_adele_kept.tres` · `_failed.tres` · `_declined.tres` | "새 데이터 전문" ① 그대로(사본은 마지막 두 줄만) | V1 a의 T117 · T349 · T440 |
| 2 | 새 `data/commissions/variants/redirect_serafina_kept.tres` · `_failed.tres` · `_declined.tres` | ② 그대로 | 같음 |
| 3 | 새 `data/tales/` 여섯 | ③ 표 그대로 | T305 · T440 |
| 4 | 새 `data/story/news/adele_copyist.tres` · `serafina_sign_bent.tres` · `serafina_sign_plain.tres` | ④ 표 그대로 | T411 |
| 5 | `data/day_schedule.tres` | `ext_resource` 아홉: 이야기 여섯은 이야기 묶음의 마지막 줄(`t_dance_hall`) 다음에 id `t_notary_adele_kept` · `t_notary_adele_failed` · `t_notary_adele_declined` · `t_redirect_serafina_kept` · `t_redirect_serafina_failed` · `t_redirect_serafina_declined`, 소식 셋은 소식 묶음의 마지막 줄(`n_physician_queue`) 다음에 id `n_adele_copyist` · `n_serafina_sign_bent` · `n_serafina_sign_plain`(옆 줄의 꼴을 그대로 — 줄이 길어 고칠 범위만 offset · limit으로 Read). 머리 `load_steps` +9. `tales` 배열 끝에 여섯을 위 차례로(아델레 셋 → 세라피나 셋), `news` 배열 끝에 셋. **`days` 배열 · 날 파일은 건드리지 않는다**(2653) | T411 · T440 · T305 |
| 6 | `data/story/chapter_05.tres` 81행 | ⑤의 전 → 후 | chapter_tests(T239 · 5장 칸) · T523(→ T441) |

### C1b — 테스트 · 노트(구현자)

| # | 파일 | 무엇 | 완료 확인 |
|---|---|---|---|
| ① | `tests/story_tables.gd` | (a) `PAIRED`(53~59행) 끝 줄 `[["dance_hall.tres", "spar.tres"], 2571]` 뒤에 `, [["redirect_serafina_declined.tres", "throw_match_s1_kept.tres"], 2655]`. (b) `UNNAMED`(82행) 아래에 새 표(주석 한 줄 + 표 — 아래 꼴) | T404 · T440 |
| ② | `tests/chain_tests.gd` `_same_duel_base`(492~509행) | `return file` 앞에: `Tables.ACT_END_TALES`의 줄마다 `tales`의 값 셋 가운데 `<id>.tres`가 `file`이면 `"act_end:" + <kept id> + ".tres"`를 돌려준다(주석 한 줄 — "1막 끝 사본 셋은 한 단위(결정 2657)") | T404(실제) OK · INFO의 단위 둘인 열쇠 수 = `PAIRED` 줄 수 |
| ③ | `tests/chain_tests.gd` `_once_errors`(939행) | 949행 건너뜀 조건에 "표 `ACT_END_TALES`의 이야기 id"를 더한다(함수 머리에서 id 집합을 한 번 짓는다). 그 이야기는 ②의 표 밖 실패를 내지 않는다 | T410(실제) OK |
| ④ | `tests/chain_tests.gd` | 새 **T440** "막 끝 이야기(2653 · 2657): 표의 사본 셋 · 끝 표시 문 · 날 목록 밖 · 다시 온 길 · 사본끼리 같음" — `list()`의 T410 줄 다음, 함수는 `t410_chapter_chains_and_one_offs` 다음. 아래 "T440" 꼴 | T440 OK |
| ⑤ | `tests/long_frame_tests.gd` 385~388행(T421 ④) | 주석을 "④ 실제 데이터의 표시는 088b의 1막 끝 사본(2657)이 쓰는 5장 끝 표시 셋뿐"으로, 기대를 `real_marks == PackedStringArray(["story.end.edict.declined", "story.end.edict.failed", "story.end.edict.kept"])`로(③의 기대처럼 정렬된 꼴 — `Fixture.story_mark_flags`가 다른 차례로 돌려주면 그 차례로 맞추고 보고) | T421 OK |
| ⑥ | `tests/week2_frame_tests.gd` 752행 주석 | "지금 데이터는 표시를 안 써서 더해지는 것이 없다" → "088b부터 5장 끝 표시 셋(1막 끝 사본의 문)이 갈래로 더해진다" | 코드 0줄 |
| ⑦ | `tests/score_script_tests.gd` | 18행 `ROW_COUNT` 74 → **78**, 24행 이름 "의뢰 스물여섯" → "의뢰 스물여덟". 193행(`first_blood_usurer_s1_kept` "실수") 다음, 194행 주석 앞에 넷 — 아래 "대본 줄" | T490 OK(78줄 · 종류 10) |
| ⑧ | 나무 수 단언 `tests/provoke_tests.gd` 270행 · `tests/sequence_tests.gd` 193행 · `tests/timed_tests.gd` 239행 | 125 → **131**(그 줄의 주석에 "088b +6"이 들 자리가 있으면 그 꼴로) | T514 · T517 · T520 OK |
| ⑨ | `tests/fifth_opponent_tests.gd` 220 · 221행 | 기대 목록에서 `"dun_master.tres"` 다음에 `"notary_adele_declined.tres", "notary_adele_failed.tres", "notary_adele_kept.tres"`(load_tree 차례 — 다르면 실제 차례로 맞추고 보고), 221행 글에도 같은 셋과 계획 088b | fifth_opponent ⑦ OK |
| ⑩ | `tests/second_opponent_tests.gd` 158행 | 아고스티노 목록 끝에 `"notary_adele_kept.tres", "notary_adele_failed.tres", "notary_adele_declined.tres"`. 세라피나 사본(바르톨로)은 기본값이라 0줄 | 그 테스트 OK |
| ⑪ | `tests/counter_art_tests.gd` `PORTRAITS`(9~47행) 끝 줄 · `tests/stage_tests.gd` `ASSIGNED`(11~49행) 끝 줄 | 그림: `notary_adele_*` 셋 → `"adele.png"`, `redirect_serafina_*` 셋 → `"serafina.png"`. 무대: `notary_adele_*` → `"court.tres"`, `redirect_serafina_*` → `"piazza.tres"` | 두 테스트 OK |
| ⑫ | `tests/story_screen_tests.gd` 49 · 50행, 834행, 899행 | 088의 id `"T523"` → `"T441"`, `"T524"` → `"T442"`(id 글만 — 함수 이름 · 이름 글은 그대로, 2659). 834행 절 머리 주석 `# === T523 · T524` → `T441 · T442`, 899행 `print("  INFO T523 증인 줄 …")` → `INFO T441`(T2) | 테스트 목록에 T441 · T442. `tests/`에서 `T52[34]\b` Grep **0건**(`docs/rules/`는 C2 뒤 0건) |
| ⑬ | `docs/story/characters.md` | adele 356행(S1): `〔노트만 → 088〕` 줄을 "S1 막간: 088b — 1장 끝 뒤 공증인 사무소에서 결투 기록을 베낀다는 소식(`data/story/news/adele_copyist.tres`) · 5장 해낸 끝 글의 '받아 적는 견습' · 1막 끝 뒤 「공증인 견습 아델레」의 판(아고스티노 × 다리 — 제 기록은 고치지 않는다, `story.end.edict.*`의 사본 셋). 〔판〕"으로. 360행(놀라움) 끝 `〔노트만 → 088〕` → "드러남은 `data/story/chapter_05.tres` 해낸 끝과 `data/commissions/variants/notary_adele_kept.tres`, 복선에 `data/story/news/adele_copyist.tres`. 〔판〕". 361행 나오는 판 끝에 ` · data/story/chapter_05.tres · data/story/news/adele_copyist.tres · 사본 셋의 경로`(각각 백틱). serafina 326행(S1): "S1 막간: 088b — 3장 끝 뒤 간판 소식 둘(`story.oath_bent`로 가름 — '첫 피까지도 받음'을 새기고, 갈래면 '펜 쥔 손은 베지 않음'을 덧붙임) · 1막 끝 뒤 「건너편 의뢰소 세라피나」의 판(끝을 보는 판을 사러 온 손님을 이리로 보내고 바르톨로 × 대련으로 고쳐 적음, 해내면 '정정하겠습니다'). 〔판〕". 330행 끝 `〔노트만 → 088〕` → "드러남은 `data/commissions/variants/redirect_serafina_kept.tres`, 복선에 간판 소식 둘. 〔판〕". 332행 나오는 판 끝에 소식 둘 · 사본 셋. agostino 216행 · bartolo 57행 나오는 판 끝에 제 사본 셋(긴 줄 — Grep `^- 나오는 판`의 그 줄만 Read). 다른 칸은 건드리지 않는다 | T423 · T425 OK |

**표 꼴(①(b))**:

```
## 1막 끝(5장 끝 표시)으로 서는 장 밖 이야기(088b 결정 2653 · 2657): 끝마다 사본 하나 — 날 목록 밖, 다시 온 이야기 길로 선다. 사본끼리 표시 칸 밖은 같다(T440). T404는 한 줄의 셋을 한 단위로 센다.
const ACT_END_TALES := [
	{"person": "adele", "chapter": "edict", "from_day": 60, "decision": 2654,
		"tales": {"kept": "notary_adele_kept", "failed": "notary_adele_failed", "declined": "notary_adele_declined"}},
	{"person": "serafina", "chapter": "edict", "from_day": 60, "decision": 2655,
		"tales": {"kept": "redirect_serafina_kept", "failed": "redirect_serafina_failed", "declined": "redirect_serafina_declined"}},
]
```

**T440**(`chain_tests.gd`, 실제 일정 + 어김 사본):

- ① 표의 줄마다 `tales`의 세 id가 `schedule.tales`에 있고, 파일 이름 = id, `chain` · `chapter` 빔, `from_day` == 줄의 `from_day` == 그 장(`chapter`)의 `min_day`, `until_day` 0, `decline_returns` · `decline_wait_days` 0 · 0.
- ② 의뢰가 `variants/`의 `<id>.tres`, `requires_flags` == [`StoryLine.end_flag(장, 끝)`], `excluded_flags` == 나머지 두 끝의 표시(kept · failed · declined 차례), `sets_flags` · `success_flags` 빔, `partner` null.
- ③ 어느 날 파일(`schedule.days`)의 `commissions`에도 그 의뢰가 없다(`TaleLine.same`).
- ④ 같은 줄의 failed · declined 의뢰가 kept 의뢰와 표시 칸 밖에서 같다 — 의뢰의 `get_property_list()` 가운데 `PROPERTY_USAGE_STORAGE` 칸을 견주되 `requires_flags` · `excluded_flags` · `resource_*` · `script`는 빼고, 자원 칸(상대 · 무대 · 그림)은 `resource_path`로, `conditions`는 개수와 조건마다 스크립트 경로 + 같은 규칙의 저장 칸으로 견준다.
- ⑤ 표의 줄은 `schedule.tales`의 차례에서 앞 줄의 셋이 뒤 줄의 셋보다 앞이다(다시 온 몫의 차례 — 2653).
- 어김(각각 잡는다): kept 사본의 `dialogue`를 바꾼 복제(④) · failed 사본의 `excluded_flags`를 빈 것으로 바꾼 복제(②) · kept 사본에 `sets_flags = ["story.x"]`(②) · 표 밖 id의 줄(①). 복제는 `duplicate()`로 짓고 로드한 자원은 고치지 않는다.
- `print("  INFO T440 막 끝 이야기 %d줄 · 사본 %d")`.

**대본 줄(⑦)**:

```
	# 088b의 1막 끝 판 둘(결정 2654 · 2655): 조건 칸이 legs_only_s1_kept(다리 지정, 기본 벌점) · dance_hall(대련 셋 · 0/25/50 · 벰 0)과 같아 같은 사건을 경로만 바꿔 쓴다. failed · declined 사본은 T440이 kept와 같음을 본다.
	rows.append(_row(VARIANTS + "notary_adele_kept.tres", "해냄",
		[_attack(4.0, AR.BLOCKED, PART.TORSO), _attack(9.0, AR.HIT, PART.LEGS)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "notary_adele_kept.tres", "실수",
		[_attack(4.0, AR.GRAZE, PART.TORSO), _attack(8.0, AR.GRAZE, PART.SWORD_ARM)], timeout, 0, 0, false))
	rows.append(_row(VARIANTS + "redirect_serafina_kept.tres", "해냄",
		[_attack(2.0, AR.GRAZE, PART.HEAD), _stagger(5.0), _attack(6.0, AR.GRAZE, PART.TORSO), _stagger(12.0), _stagger(19.0)], win, 100, 100, true))
	rows.append(_row(VARIANTS + "redirect_serafina_kept.tres", "실수",
		[_stagger(5.0), _attack(7.0, AR.BLOCKED, PART.TORSO), _stagger(12.0)], timeout, 50, 50, false))
```

## 확인

### V1 — 커밋 C1 앞

| # | 누가 | 무엇 | 기대 |
|---|---|---|---|
| a | verifier(차례는 메인이 먼저 `wait_turn.ps1 -Name story-088` 백그라운드로 받고 넘김, 명령 하나씩, 출력은 UTF-8 파일로 `C:\godot\bravi-088-gold\c2\`에) | 골든 넷 다시 쓰기 — `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always -WriteGolden` · `… -Mode base -Long -Hands always -WriteGolden` · `… -Mode base -WriteGolden` · `… -Mode base -NoStory -WriteGolden`, 그다음 `tests\golden_day_diff.ps1 -Before C:\godot\bravi-088-gold\c2\golden_before -After C:\godot\bravi-096e2\tests\golden -MinDay 60` | `RESULT` OK, 파일마다 처음 다른 날 **60 이상**(`story_walk_100` · `story_walk_500` · `tale_walk_100` · `tale_walk_100_nostory` — 60일차 폐점의 `tale_missed` 표시부터). 60 앞에서 다르면 멈추고 메인에게(날 목록 밖 이야기가 앞날을 건드린 것) |
| b | verifier(같은 차례) | 걷기 여섯 손 — `powershell -ExecutionPolicy Bypass -File tests\run_story_walk.ps1 -Mode base -Hands always,half,halfb,declinekey,fail,failhurt` → `C:\godot\bravi-088-gold\c2\walk.txt`, `C:\godot\bravi-088-gold\c1\walk.txt`와 기계로 견줌(`Compare-Object`) | 다름은 `walknews` 줄(새 소식 — 늘 해냄 11일차 `adele_copyist` · 41일차 `serafina_sign_bent` 또는 `_plain`, 날은 어림)과 `walkqueue` 줄, 그리고 **받아들이는 다름** `walkratio,<손>,1-98` 여섯 줄(V0 `c1\walk.txt` 133 · 381 · 649 · 917 · 1187 · 1474행 — made가 V0 + 2 이하로 오르고 fought는 그대로, 늘 해냄 85/294 → 87/294)과 `walkgapwin,*,1-98`(바뀌면 줄을 보고)뿐. `walkratio`의 `1-end`(늘 해냄 `72,180,40` 그대로)와 엔딩으로 잘리는 창(`15-34` · `35-54` · `55-74` · `75-end`) · `bandend`(반반 81 OK) · `walkchap` · `walkcameo` · `walkgap`이 다르거나 `1-98`의 fought가 다르거나 made가 +2를 넘으면 멈추고 메인에게. `walkqueue`의 V0 값은 늘 해냄 1 · 반반 1 · halfb 1 · declinekey 2 · fail 1 · failhurt 2(declinekey · failhurt는 2 + 2 = 4로 넘칠 수 있다 — 다만 그 손의 최대는 39일차 · 6일차의 것이라 엔딩 날의 줄은 더 작을 수 있다). `walkqueue` 여섯 손 모두 **3 이하**(넘으면 멈추고 메인에게 — "위험" 절). 여섯 손의 `walknews`에서 새 소식 셋이 선 손 / 서지 않은 손을 보고서에(2647 "내세우는 조건": 셋 모두 적어도 한 손에 서야 판 셈에 넣는다 — 서지 않은 소식은 노트 경로를 되돌리고 보고) |
| c | 메인 | `check.ps1 -Turn story-088 -Budget 450`(전경, `PARTIAL`이면 같은 명령을 다시), 그다음 `-Long` 한 번 | `CHECK: OK` — 테스트 조각 A~D ALL PASS(새 T440, T441 · T442, T490 78줄 · 종류 10, T404 INFO의 단위 둘 열쇠 수 +1, T421 · T410 · T411 · T305 · T117 · T349 · T422~T425 그대로 통과), storygold(42) SAME(골든 다시 안 씀), storygold100 · storygold500 SAME(a에서 다시 씀), storylong OK, opponent 57 · pattern 125 바탕과 같음, `storyfit`의 `closing-ch5-*` 글 바닥 584 안. **UI 다름 받아들이는 목록**: `closing-ch5-kept` · `closing-ch5-cameo`(끝 글 한 구절), 연습 목록 `select-*`(새 의뢰 여섯이 목록에 들면). 다른 장이 다르면 멈추고 메인이 본다 |
| d | `sonnet` 하위 에이전트(새로, 장 경로와 볼 것만) | `closing-ch5-kept` · `closing-ch5-cameo` 두 장(다르면 `select-*`의 한 장) | 판정 줄만 — 글이 판 안 · 잘림 · 겹침 · 깨진 글자 0 |

→ **커밋 C1**(데이터 · 테스트 · 골든 넷 · 노트). 메시지에 "088b C1 — 아델레 · 세라피나: 1막 끝 사본 판 둘 · 소식 셋 · 5장 끝 한 구절, 결정 2653~2659".

### C2 — 문서(메인, 코드 0줄)

- `docs/DECISIONS.md`: 계획 088b 절 — 2653~2659 한 줄씩 + 실행에서 달라진 것.
- `docs/rules/commissions.md` 이야기 손님 절: "막 끝 이야기 — 날 목록 밖, 끝 표시 사본으로 서고 다시 온 손님으로 온다(088b)" 한 줄.
- 088의 테스트 id 옮김(T2): `docs/rules/commissions.md` 59행 "T523" → "T441", `docs/BACKLOG.md` 088-2(882행 둘레) "T524 ⑤" → "T442 ⑤". 끝나면 `tests/` · `docs/rules/`에서 `T52[34]\b` Grep 0건. DECISIONS · PROGRESS · 088 계획 · 088 보고서는 이력이라 그대로 둔다.
- `docs/BACKLOG.md`: 085-2 닫음((가)로 — 088b), 087-5에 "088b는 반반 창 안에 판을 더하지 않음(band 끝 그대로)" 한 줄. 088-1은 그대로(088c).
- `docs/story/characters-audit.md` 46 · 48행(세라피나 · 아델레의 수)과 77행(088 줄), `docs/PROGRESS.md` 끝, 보고서 `docs/reports/088b-adele-serafina.md`(V1 b의 날 · 선 손 표, 처음 다른 골든 날).
- `docs/HANDOFF.md` 1번 "다음은 088c"(같은 번호 — `/clear` 없이 잇되 컨텍스트 200k 이상이면 여기서 끊는다). `-Full`은 088c 끝(088 v2 111행).

## (나)로 옮길 때(2658 — 사용자가 한도 42%를 고르면)

판 둘을 1~60일차 안으로 옮긴다(늘 해냄 `1-end` 72 → 74/180 = 41.1% → 한도 42 안, 아래 한도는 그대로):

1. 사람마다 `_failed` · `_declined` 의뢰 · 이야기(넷씩)를 지우고 `day_schedule.tres`의 `ext_resource` · `tales`에서 뺀다. `_kept`는 이름을 그대로 둔다(파일 이름은 바꾸지 않음 — 골든 · 대본 줄 경로 그대로).
2. 남은 의뢰의 `requires_flags` · `excluded_flags`를 비운다.
3. 남은 이야기의 칸만: `from_day` 0, `chapter` = `&"scar"`(4장 — 2651 (나)의 "4장 뒤"), `chapter_wait_days` = 아델레 6 · 세라피나 9(4장 자리 안, 열쇠가 다시 오는 날 밖 — 기다림 4일 이상, T410 ①), 4장 `side_tales`에 둘을 더함. 장 이야기가 되면 T239 ①~⑩(장의 곁)이 보고, `chain`이 필요하면 그 계획에서 정한다.
4. 테스트: `ACT_END_TALES` 두 줄 · T440 · `_same_duel_base`의 고리 · T421 ④ 기대(빈 것으로) · ⑥ 주석을 되돌리고, ⑧의 수 131 → 127, ⑨ · ⑩ · ⑪의 사본 둘씩 · `PAIRED` 대표를 `redirect_serafina_kept.tres`로.
5. 글: 사연 · 정산 줄은 그대로 쓴다(끝을 가리지 않는 글 — 2653). 5장 끝 글의 구절은 남긴다(그때 놀라움은 판이 먼저 드러내고 5장이 받는다).
6. 확인: `walkratio,always,1-end` 74/180 = 41 · 창마다 25% 이상 · `bandend` 반반 85 안을 걷기로 다시 본다. 골든은 다시 쓴다(처음 다른 날 = 4장 곁의 첫날).

## 규칙 갈래에 알릴 파일

(088 v2 223~226행에 미리 알린 줄을 이 표로 갈음 — 메인이 HANDOFF의 규칙 갈래 알림 줄에 옮긴다)

| 파일 | 이 계획이 고치는 것 | 규칙 갈래와 겹칠 곳 |
|---|---|---|
| `tests/score_script_tests.gd` | `ROW_COUNT` 74 → 78, 이름 "스물여덟", 줄 넷 | R08e가 같은 상수를 88로 · R08f가 그 위로 올린다 — 합칠 때 두 갈래의 더함을 합친 수(R08e 88이면 92) |
| `tests/provoke_tests.gd` · `sequence_tests.gd` · `timed_tests.gd` | 나무 수 125 → 131 | R08e · f가 시험 의뢰나 나무 수를 바꾸면 합친 수 |
| `tests/chain_tests.gd` | `_same_duel_base` · `_once_errors` 한 줄씩, 새 T440 | R08e가 `_combo_key`의 덧조건 칸을 만진다 — 다른 함수라 글 겹침은 없을 것. 덧조건을 `throw_match_s1_kept`에 얹으면 그 열쇠가 바뀌어 `PAIRED`의 새 줄이 낡는다(T404 "단위 둘 열쇠 수 = 짝 표 줄 수") — 그때 그 줄을 지운다 |
| `tests/story_tables.gd` | `PAIRED` 한 줄, 새 `ACT_END_TALES` | 같음 |
| `tests/story_screen_tests.gd` | 088의 T523 · T524 → T441 · T442 | 규칙 갈래의 T523(`overlay_tests.gd`) · T524(`practice_screen_tests.gd`) · T525(`overlay_tests.gd`)와의 id 겹침을 푼다. 스토리 갈래는 앞으로 T440~T489 |
| `tests/long_frame_tests.gd` · `week2_frame_tests.gd` | T421 ④ 기대 · 주석 | 없음 |
| `data/day_schedule.tres` | `tales` · `news` 끝에 더함 | R08e · f가 날 파일만 고치면 없음 |

## 경계

- **088c**: 니노 · 안셀모 · 바스티아노 · 마테오와 증인 줄(BACKLOG 088-1), ledger 소식 자리 1 · 5 · 7 · 9 · 10 가운데 하나. 088b는 "니노"를 새 글에 넣지 않는다.
- **072**: 아델레 +1(엔딩 뒤 — 벽의 칼집 끈의 증인)은 072. 088b의 판은 1막 끝 뒤의 막간이지 엔딩 뒤 후일담이 아니다.
- **089**: 2막 첫 장 · 아델레 S2(칙령을 받아 적는 견습)는 089 · 097. 088b는 "견습"까지만 세운다.
- **090**: 세라피나 S2(칙령 앞의 한편)는 090 · 097. 088b의 간판 · "정정"은 S1까지.

## 위험

- **`walkqueue`가 넘침**: 두 판이 5장이 끝난 날 함께 줄에 선다(+2). 그날 이미 기다리는 이야기가 둘이면 4. 넘으면 멈추고 보고 — 고칠 길은 세라피나 사본의 `from_day`를 61로 미루는 것(늘 해냄 손에서는 하루 늦게 missed가 적혀 62에 서고, 늦게 끝나는 손에서는 그대로 +2라 줄지 않는다 — 그때는 사용자 판단).
- **"다시 온 손님" 꼬리표**: 두 판은 처음 만나는데도 카운터 머리에 " · 다시 온 손님"이 붙는다(`TaleTag.RETURNED`). `scripts/` 0줄이라 받아들이고 보고서에 적는다 — 읽기 문제가 판 S-로 남으면 BACKLOG.
- **옛 저장**: 60일차를 넘긴 저장에서는 첫날이 지나 missed가 적히지 않아 두 판이 서지 않는다. 저장은 슬롯 하나 · 개발 빌드라 받아들인다(보고서 한 줄).
- **연습 목록**: 같은 의뢰인 · 같은 글의 카드가 셋씩 선다(사본). 받아들이는 다름으로 두고, 눈에 거슬리면 BACKLOG(연습 목록이 `requires_flags`의 끝 사본을 하나로 접는 것은 `scripts/`의 일).
- **소식이 서지 않는 손**: 늦게 끝나는 손에서 소식의 날이 장 사건 날과 겹치면 그 손에서는 서지 않는다(차례상 기존 소식이 먼저). 늘 해냄에 서면 판 셈은 지킨다(V1 b).
- **로드한 테스트 시간**: T205(모든 의뢰 × 봇 셋 × 씨앗 둘)가 여섯 판 늘어난다 — `check.ps1`이 `PARTIAL`을 내면 같은 명령으로 잇는다.

## 메인이 대신 고름

- 가르는 길 (ㄱ) · 세라피나 놀라움의 손님(세라피나 자신)은 이 계획이 골랐다(2653 · 2656 — 088이 088b에 맡긴 고름).
- 088의 T523 · T524를 T441 · T442로 옮기는 것(C1b ⑫)은 메인이 빼도 된다 — 빼면 합칠 때 규칙 갈래 쪽 계획이 옮긴다(그때 HANDOFF 알림 줄에 적음).
- V1 d의 눈 판정이 "글이 판 밖"이면 5장 구절을 "…펜을 들었고, 받아 적는 견습은 아델레였다."(곁에서 뺌)로 줄이고 같은 V1 c를 다시.

## 사용자 결정 필요

없음. 2650은 답이 없어 (가)로 썼다 — 뒤에 (나)가 오면 "(나)로 옮길 때"의 줄로 바꾼다(그때 걷기 · 골든을 다시 본다). 판 S-Q(088)는 그대로 열려 있다.

## 검토

판정 · 조건 · 일정(날 목록 밖 이야기 · 소식 자리 · 걷기 한도)이 걸리니 **design · tech 둘 다**.
