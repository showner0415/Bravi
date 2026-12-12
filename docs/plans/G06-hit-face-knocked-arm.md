# 계획 G06: 맞은 표정 머리 · 칼이 쳐내진 팔 — 바르톨로 시범(BACKLOG H03-4)

- 버전: v1 (2026-12-12)
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 곁 세션(그림 곁 갈래 G, 결정 7300 · 7308). H03-4는 "4단계의 그림 몫"이지만 끝난 단계의 덧그림이고 한 상대에만 한다 — 단계를 넘지 않는다. 판정(`duel_core.gd` · `data/duel_rules*` · 뇌 · `data/hit_feel.tres`의 값) · 의뢰 · 일정 · 상대의 `tiers` 0줄. 바뀌는 것은 그림 데이터 칸 둘, 보기 코드 몇 줄, 바르톨로의 그림 몇 장.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(머리 dc207a1 — G05 끝). 차례표 이름 `arttools`. 믿는 바탕 트리 `40d2d43`. 작업 폴더 `%TEMP%\bravi-G06\`(저장소 밖).
- 번호: 결정 **7370~7382**(G 몫 7300~7399). 테스트 **T860 · T861**(G01~G05는 T를 쓰지 않았고, 097 로드맵 405행이 뼈대의 곁 세션 몫으로 T800~T849를 잡았다 — 그 뒤). 찍기 묶음 **M**(모든 작업 나무의 `run_feel_shots.ps1` 49행이 A~K — L은 규칙 갈래가 다음에 쓸 차례라 비켜 둔다). 판 **S-G6**(S-H · S-W · S-Q는 다른 갈래가 썼다).
- 이미지 생성: **4장**(얼굴 2 + 팔 2), **상한 6**(기술적 실패의 다시 — 얼굴 1 · 팔 1). 메인이 Codex CLI로, 돌리기 전에 사용자에게 장 수를 알린다.
- 검토: tech + design 둘 다(보이는 때가 원칙 4 · 읽기 층에 걸리고, 바이블 표정 표에 줄이 는다).

## 근거

- **사용자 지시(2026-12-12 선택창)**: "맞은 표정 · 쳐내진 팔"(BACKLOG 334행 H03-4 "맞은 표정 머리, 칼이 쳐내진 팔 그림 — 지금은 각도만"). 시범으로 상대 한 명, 나머지는 판의 답 뒤 G06b.
- **H03이 세운 것**(계획 `H03-contact.md` 119~139행): 맞은 포즈(934 — `ATTACK`의 `GRAZE` · `HIT`에서 걸고 무게 w = (1 − k)², `return_time` 0.32초), 쳐내진 포즈(936 — 열린 패리 `PARRY_OPEN`만, `parried_return` 0.45초, 휩쓸기 · 뛰어들기를 읽어 연 끝은 60%), 예비 동작 동안 w = 0(947-1), 판이 끝나면 w ≥ `end_floor` 0.6. "7장"은 이 표의 각도 줄이다 — 그림은 바뀌지 않았다. `start_flinch`(319행)는 H03 938 뒤로 **내가 맞음의 킥**이라 이 계획과 닿지 않는다.
- **코드에서 읽은 사실**(`scripts/duel/opponent_view.gd`, 고치지 않음): `_arm_hit` 384~401행(`HitFeel.moment_of`로 순간을 가르고 `_hit_armed = true` — 빈 순간은 일찍 나감), `_hit_weight` 406~423행(TELL이면 0, k ≥ 1이면 `_hit_delta = null`), `update_view` 493행(`_hit_w`), 515 · 538~550행(상태 머리: 대기 `head` · 회수 `head_oops` · 무너짐 `head_dizzy`), 552~554행(피하기는 미소 머리 — 결정 260), 560~568행(무장 해제가 `_art_key = ARM`과 빈손 포즈를 덮음), 565행 `_show_arm_art(_art_key)`, 847행 `_show_arm_art`(따로 그린 팔이 보이면 Arm 그림 · Hand를 감춤), 941행 `_build_arm_groups`(`art.arm_arts`만 돈다), 746행 `contact_point`(손 = `_hand` 노드의 자리 — 그림이 아니라 노드), 610행 `start_disarm`.
- **그림 데이터**(`scripts/duel/opponent_art.gd`): 머리 셋 · 파츠 · `arm_arts`. 바르톨로(`data/opponents/bartolo_art.tres`)는 armUp(rotation 180) · armThrust · armAim. **넷째 · 다섯째 · 여덟째 · 열한째 · 열넷째 상대 테스트가 제 `arm_arts.size()`를 바르톨로의 것과 견준다**(예: `fourth_opponent_tests.gd` 878행) — 쳐내진 팔은 `arm_arts`에 넣지 않고 따로 칸을 둔다(7371).
- **바르톨로의 그림 길**(MANIFEST 7~27행): `head.png` 225×255 = `docs/style/basis/bartolo-parts.png`(1536×1024)의 상자 x 60~284 · y 122~376을 줄이지 않고 잘라 바탕만 지운 것, 관절 (112, 223), 0.5442. 따로 그린 팔은 `bartolo-arms2.png`를 `cutarms.ps1 -Layout docs/style/tools/cutarms-030c.psd1`(armUp은 `Kind = 'up'` — 칼 · 주먹 · 소매를 행으로 가름)로, 0.3165.
- **G05의 `facetouch.ps1`**(보고서 `G05-pippo-face.md`): 지우기(같은 행의 가장 가까운 살빛 화소를 섞지 않고 복사) · `Dots` · `Arcs`(4배로 그려 줄여 얹음) · `Stamp`(생성 장의 선 색 획만) · `-Verify`(허용 상자 밖 바뀐 화소 · 낯선 색 · 허용 상자가 밟은 화소). 크기는 입력에서 읽어 머리 한 장에도 그대로 돈다. 걸리는 곳 둘: ① `Stamp`의 맞춤 경고가 기대 배율을 `W / 생성 폭`으로 둔다(126행) — 생성이 같은 틀을 다른 크기로 그렸다는 가정이라 시트를 잘라 넣으면 늘 `WARN`. ② 살빛 부류가 "밝고(Y ≥ 130) 따뜻함(r − b ≥ 40)"(45행) — 바르톨로의 살이 이 안에 드는지 모른다. 그래서 7375가 칸 둘을 더한다(없으면 옛 동작).
- **무장 해제(R04)와 겹치는 곳**: 무장 해제는 "받아넘긴 직후 그 손"이라 쳐내진 팔이 서는 바로 그 창에서 플레이어가 손을 노린다. 두 번 쳐내야 하는 의뢰의 첫 번에는 "손이 풀렸다"가 뜬다(`disarm_condition.gd` 26행). 찍기 묶음 H(H1 귀띔 · H2 풀린 손 · H3 · H4 날아가는 칼)가 이 길을 본다.
- **이미 바르톨로에게 사건을 거는 찍기**(그림이 바뀌면 다르게 나올 수 있는 장): `opponent_shots.gd`(상대를 안 주면 바르톨로 — 58행)의 `touch-legs`(183행, 대기에서 스침)와 `touch-hand-thrust`(220행, 회수에서 손 스침), `part_counter_shots.gd` 54행 `day-bartolo-parry`(열린 패리 뒤 0.3초). 찍기 묶음 D의 `D-opponent_01-*` · H(`feel_shots.gd` 128~153행)는 줄의 수만 보고 check.ps1이 돌리지 않는다(`impact.psd1` 11행 Ignore).
- **바이블**: 4절 표정 표(112~123행)에 맞은 얼굴의 줄이 없다. 새 줄은 "위의 모든 줄과 셋 가운데 둘 이상이 다르다"(157행 둘레의 관례). 5절 204행 "따로 그린 팔: 큰 베기의 예비 동작과 찌르기의 타격 · 회수에만" — 쓰임이 하나 는다. 5절 196행 "따로 그린 팔은 팔의 축이 세로로 선다".
- **같은 사람의 새 그림은 체형 · 머리 모양 · 옷 그대로**(결정 7344, `docs/rules/art-and-folders.md`) — 파츠 합성 · 기존 그림 위 손질이 먼저. 머리는 `head.png` 위 손질(실루엣 그대로), 팔은 기존 팔 시트를 넣은 고침 생성에서 소매 · 주먹 · 칼의 크기를 지금 armUp과 견준다.

## 목표와 범위

1. 바르톨로를 **스치거나 유효타를 넣은 순간**의 짧은 창에 맞은 표정 머리가, **열린 패리의 순간**의 짧은 창에 칼이 쳐내진 팔 그림이 보인다 — 판 S-G6에서 사용자가 고른 후보로(각 물음에 "지금처럼 각도만"도 있다).
2. **칸이 빈 상대 열셋은 한 줄도 다르게 돌지 않는다**: 그들의 상대 · UI · 패턴 · 반격 찍기 SAME, 테스트 PASS, T861 ⑨.
3. 예비 동작(TELL) 동안에는 어느 것도 보이지 않고, 읽기 층(고리 · 상태 글자 · 귀띔 · 상태 색 · 조준 테두리)의 자리 · 색이 맞기 전과 같다(원칙 4).
4. 맞은 머리는 `head.png`와 알파가 화소마다 같고(실루엣 · 관절 그대로) 얼굴 허용 상자 밖 바뀐 화소 0. 쳐내진 팔은 지금 armUp의 소매 · 주먹 · 선 굵기 · 팔 길이와 견준 창 안이고, 주먹이 손 노드(조준 · 접촉점)에 붙는다.
5. 다시 만드는 길(도구 · 손질 데이터 · 자르기 값 파일 · 생성 원본)이 저장소에 있다.

범위 밖: 다른 상대(G06b — 판의 답 뒤), 스침과 유효타의 다른 얼굴, 휩쓸기 · 뛰어들기를 읽어 연 끝의 팔 그림, 맞은 포즈의 각 값(`hit_feel.tres`), 소리, 내가 맞음의 킥.

## 설계 결정

- **7370 시범 상대 = 바르톨로**: ① 1일차부터 가장 많이 만나는 상대라 그림 하나가 가장 자주 보인다. ② 그림의 원본이 바이블의 기준 장(`bartolo-parts.png` · `bartolo-arms2.png`)이라 고침 생성의 바탕이 깨끗하다. ③ 상대 찍기의 기본 상대이고 찍기 묶음 D · H가 opponent_01을 써서 앞뒤 견줌과 무장 해제 겹침을 새 장 없이 본다. 걸림(다른 상대 테스트가 바르톨로의 `arm_arts` 수와 견줌)은 7371이 따로 칸으로 피한다.
- **7371 데이터 칸**(`scripts/duel/opponent_art.gd`, 새 칸이 없으면 옛 동작):
  - `@export_group("맞은 순간")` 아래 `@export var head_hit: PartArt`(비면 상태 머리 그대로), `@export var arm_knocked: ArmArt`(비면 그대로. 열쇠는 `&"armKnocked"`. **`arm_arts`에 넣지 않는다** — 근거의 다섯 테스트).
  - `const HIT_ART_MIN_W := 0.25`.
  - `func head_for_hit(state_head: PartArt, moment: StringName, w: float) -> PartArt` — `head_hit != null` 이고 `w >= HIT_ART_MIN_W` 이고 moment가 `HitFeel.GRAZE_DEALT` · `HitFeel.HIT_DEALT`면 `head_hit`, 아니면 받은 것.
  - `func arm_key_for_hit(key: StringName, moment: StringName, w: float, disarmed: bool) -> StringName` — `arm_knocked != null` 이고 `not disarmed` 이고 `w >= HIT_ART_MIN_W` 이고 moment가 `HitFeel.PARRY_OPEN`이면 `arm_knocked.key`, 아니면 받은 것.
  - `func all_arm_arts() -> Array[ArmArt]` — `arm_arts` 뒤에 `arm_knocked`(있으면).
- **7372 보이는 때**(원칙 4):
  - 순간과 무게는 H03의 것을 그대로 빌린다 — 맞은 포즈 · 쳐내진 포즈가 걸리는 같은 사건, 같은 `_hit_w`. 머리는 스침 · 유효타, 팔은 열린 패리만(칼날을 부딪쳐 쳐낸 것은 패리뿐. 휩쓸기 · 뛰어들기를 읽어 연 끝은 각도만).
  - 길이: w ≥ 0.25 = k ≤ 0.5 — 머리는 코어 0.16초, 팔은 0.225초, 그 위에 멈칫 동안(코어 시각과 `_process`가 서 있어 w = 1에서 기다린다). 그 뒤는 상태 머리 · 상태 팔로 바뀐다(각도는 남은 25% 아래).
  - 예비 동작: `_hit_weight`가 TELL에서 0이라 늘 안 보인다(947-1 그대로). 패턴 가운데의 패리는 상대가 TELL에 머물러 0(936).
  - 판이 끝나면 w ≥ 0.6이라 **끝낸 한 방의 맞은 얼굴이 결과 패널 뒤에 남는다**(934의 "끝낸 한 방의 자세"와 같은 뜻).
  - 앞섬: 피하기의 미소 머리(260) > 맞은 머리 > 상태 머리. 무장 해제(`_disarmed`) > 쳐내진 팔 > 상태 팔.
  - 쳐내진 팔의 창 안에서 손을 스치면(R04의 무장 해제 1/2) `_arm_hit`이 순간을 스침으로 바꿔 팔은 상태 팔로, 머리는 맞은 머리로 간다.
  - **`_art_key`는 바꾸지 않는다** — 보이는 열쇠만 바꾼다. 궤적 · `sword_tip_global` · `_leave_art` · 포즈의 섞임은 지금 그대로.
  - 임시 결정: 스침에도 같은 얼굴, 문턱 0.25. 까닭: 스침이 가장 잦은 닿음이라 그림을 볼 기회가 가장 많고, 스침 · 유효타의 위계는 무너짐 · 포즈 세기(1.8배) · 멈칫 · 소리가 이미 가른다. 되돌리기 쉽다(목록 하나 · 상수 하나). 손맛은 판 뒤 사용자 손(BACKLOG G06-1).
- **7373 보기 코드의 고침 — 가장 작게**(`opponent_view.gd`는 규칙 갈래 R09가 다른 작업 나무에서 고치고 있다): 아래 여섯 곳뿐, 다른 줄 0. 이 파일의 `git diff --numstat`이 더한 줄 ≤ 8 · 지운 줄 ≤ 2.
  1. 174행 둘레: `var _hit_moment: StringName = &""`.
  2. `_arm_hit` 401행 `_hit_armed = true` 앞: `_hit_moment = moment`.
  3. `setup` 263행 둘레: `_hit_moment = &""`.
  4. `update_view` 551행(상태 머리의 `match` 끝)과 552행(피하기 주석) 사이: `if _art != null: head_art = _art.head_for_hit(head_art, _hit_moment, _hit_w)`(두 줄).
  5. 565행 `_show_arm_art(_art_key)` → `_show_arm_art(_art.arm_key_for_hit(_art_key, _hit_moment, _hit_w, _disarmed) if _art != null else _art_key)`.
  6. 941행 `for arm_art in art.arm_arts:` → `for arm_art in art.all_arm_arts():`.
- **7374 맞은 표정의 줄과 후보**: 바탕은 `head.png`(미소 — 대기의 머리. 당황 머리의 흰자 원은 살빛 부류 밖이라 지우기가 못 다룬다). 겨냥하는 줄(바이블 4절 표에 넣을 후보): 눈썹 "안쪽이 들려 몰림(아픔)" · 눈 "꽉 감은 꺾쇠 둘(> <)" · 입 "크게 벌려 양 끝이 처진 납작한 입(선 색으로 채움)". 이웃 줄과의 차: 어지러움(비뚤어짐 · X · 물결)과 눈썹 · 입, 당황(높이 들림 · 흰자 원 · 작은 타원)과 셋 모두, 근심(안쪽 들림 · 점 · 작은 곧은 선)과 눈 · 입, 화남(이를 드러낸 네모)과 눈썹 · 눈 — 모두 둘 이상. 꺾쇠는 두 획이 **안쪽 끝에서 만나고 엇갈리지 않으며** 벌어진 각 60~80°(X와 갈리게), 굵기는 지금 눈썹의 선 굵기.
  - **지금** — 각도만(그림 없음, 대조이자 선택지).
  - **T1 손질(0장)** — 위 줄 그대로(`Arcs`: 꺾쇠는 곧은 획 둘, 입은 굵은 곡선 하나 — 둥근 끝이라 납작한 캡슐).
  - **T2 손질(0장)** — T1에서 눈만 "바깥 끝이 처진 짧고 굵은 막대 둘(꽉 감음)"으로(꺾쇠가 멀리에서 X로 읽힐 때의 다른 지렛대).
  - **G1 · G2 생성 얹기** — 7376의 얼굴 두 장에서 선 색 획만 얹은 것(`Stamp`).
  - 허용 상자는 눈 · 눈썹 · 입 둘레뿐이고 코 · 콧수염(있으면) · 얼굴 윤곽선 · 머리털 · 귀를 `-Protect`로 막는다(작업 0이 상자를 잰다).
- **7375 `facetouch.ps1` 덧칸**(C1, 구현자): ① `Stamp.Crop = 'x0,y0,x1,y1'` — 생성 장을 이 상자로 먼저 자르고 맞춘다. 기대 배율은 `W / 자른 폭`(자른 상자가 Src와 같은 크기면 1). ② `Skin = @{ LumaMin = 130; WarmMin = 40 }`(오버레이 칸, 없으면 지금 값) — **작업 0 ③이 바르톨로 얼굴 안쪽의 살빛 부류 비율이 95% 아래라고 잴 때만** 더한다. 1행 주석의 "450x675 client picture"를 "a client picture or an opponent head"로. 새 칸 없이 돌리면 옛 출력 그대로: G05 손질 데이터를 G05 전의 피포(`git show 363c5bb^:assets/art/clients/pippo.png`)에 다시 돌린 해시 = 지금 `assets/art/clients/pippo.png`의 해시.
- **7376 생성 — 4장, 상한 6**(호출 `docs/style/tools/run-codex.ps1 -Plan G06 -G bartolo -Name <이름> -Images <절대 경로>` — 모델 `gpt-6.2-sol` · 추론 `high`는 스크립트가 박는다):
  - **얼굴 `face1` · `face2`** — 넣는 그림 `docs/style/basis/bartolo-parts.png`. 프롬프트 `docs/style/prompts/G06-bartolo-face1.txt` · `face2.txt`는 `024-P1a-bartolo-parts.txt`의 꼴(`Style` · `Colors` · `Background` 그대로)에 `Image:` 첫 항목 "Edit the attached sheet. Keep the whole sheet exactly as it is: every part, its size and position, colors, line weight and background. Redraw only the eyebrows, the eyes and the mouth of the first head (the smiling head at the top left)." 표정 — face1: "Both eyebrows are pulled up at their inner ends and pinched together in pain. Both eyes are squeezed tightly shut, drawn as two short thick chevrons pointing toward the nose, like > and <; the two strokes of each chevron meet and do not cross. The mouth is wide open and flat, its corners pulled down, filled with the line color. He has just been hit: a sharp wince, not dizzy, not angry, not afraid." face2: 눈만 "two short thick straight bars, squeezed shut, their outer ends tilted down". `Do not add`: "X-shaped eyes, crossed lines, teeth, tongue, tears, sweat drops, stars, motion lines, blood, wounds". 얹을 때 `Crop = '60,122,284,376'`(MANIFEST 7행의 머리 상자).
  - **팔 `arm1` · `arm2`** — 넣는 그림 `docs/style/basis/bartolo-arms2.png`. 프롬프트 `G06-bartolo-arm1.txt` · `arm2.txt`는 `030c-A2a-bartolo-arms.txt`의 꼴에 `Image:` 첫 항목 "Edit the attached arm sheet. Keep the sleeve, the cuff, the fist, the cup-hilt rapier, the colors, the line weight and the background exactly. Replace the three arms with ONE arm, drawn at the same size and in the same place as the first arm (the raised arm): the arm axis stands vertical, the sleeve at the bottom with the shoulder end at the bottom edge of the sleeve, the fist above the cuff." 포즈 — "The sword has just been beaten aside: the wrist is bent hard toward the <쪽> side and the sword leans <각> degrees away from the arm axis toward the <쪽> side. The fingers stay closed tightly around the grip (not open, not loosened). The whole cup and blade stay above the top of the fist; nothing but the sleeve is below the cuff." arm1의 <각> 60, arm2는 35. `Do not add`: "open fingers, a second hand, motion lines, sparks, a broken blade". `<쪽>`은 작업 0 ⑥이 정한다(게임 화면에서 칼날이 몸 바깥 — 보는 쪽 왼쪽 — 으로 기울게).
  - 다시는 **기술적 실패에만**(이미지 없음 · 막는 장치 걸림 · 얼굴이 가려지거나 잘림 · `ALIGN=WARN` · 칼이 주먹 행 아래로 내려와 'up' 규칙으로 안 잘림), 얼굴 · 팔 각 1장까지. "읽기가 별로"는 다시의 까닭이 아니다 — 손질 후보와 "각도만"이 판에 있다. 쓰지 않은 몫은 버린다.
- **7377 쳐내진 팔의 그림 규칙**:
  - **주먹은 쥔 채로**: 펴진 손가락은 무장 해제 1/2의 "손이 풀렸다"로 읽힐 수 있다(R04) — 열린 패리마다 그 뜻이 뜨면 안 된다.
  - **큰 베기의 든 팔(armUp)과 실루엣이 갈린다**: 회수의 빈틈이 예비 동작으로 읽히면 원칙 4에 어긋난다. 눈 판정 물음 2가 M4 장을 `big-hold` 장과 나란히 본다.
  - 같은 사람(7344): 게임 단위로 소매 폭 · 주먹 폭이 지금 armUp의 ±10%, 선 단위 ±15%, 어깨 → 주먹 가운데 길이 ±15%. 벗어나면 값 파일의 `K`로 덮는다(결정 360의 길).
  - 자르기: `cutarms.ps1 -Sheet <생성 장> -Layout docs/style/tools/cutarms-G06-bartolo.psd1`(새 값 파일, `Kind = 'up'` 한 줄, `File = 'arm_knocked'`) → `arm_knocked_sword.png`(part −1, 칼끝 `tip` — R02c 결정 996의 셈) · `arm_knocked.png`(소매, part 3) · `arm_knocked_fist.png`(주먹, part 4, `outline.ps1`의 윤곽 다각형 — 손 조준 테두리).
  - 자리: `rotation_deg`는 어깨 → 주먹 가운데 벡터가 Arm의 +y에 서게 정한다. 그러면 주먹이 Hand 노드(손 조준 · `contact_point` · 무장 해제의 칼이 날아가는 자리)에 붙는다. M4 줄이 잰다(7382).
- **7378 굳은 확인**(후보마다, sonnet 그림 준비가 작업 폴더에서 — 판정 줄만 메인에):
  - 머리 ⓐ `facetouch.ps1 -Verify -Base assets/art/opponents/bartolo/head.png -Img <후보> -Allow <그 후보 report의 allow= 줄> -Line … -Fill … -Shade … -Protect <작업 0의 상자>` → `outside_changed=0` · `foreign_color=0` · `allow_hits` 0. ⓑ 알파 채널이 `head.png`와 화소마다 같음. ⓒ G는 `ALIGN=OK`. ⓓ(INFO) 꺾쇠의 벌어진 각 · 획 굵기 ÷ 눈썹 굵기 · 입 폭 ÷ 얼굴 폭. 하나라도 어기면 판에 올리지 않는다(T는 오버레이를 고쳐 다시 — 두 번까지).
  - 팔 ⓐ 7377의 넷(소매 · 주먹 · 선 · 길이). ⓑ 조각마다 덩이 1, 구멍 0(바이블 13.6 A-1b), 바탕 지움. ⓒ 칼 층의 `tip`이 주먹에서 가장 먼 불투명 화소. ⓓ(INFO) armUp 조각과의 실루엣 IoU.
- **7379 눈 판정**(새 sonnet 하나, 판 앞에 한 번, 이름을 가림):
  - 받는 장: 머리 후보 모두와 `head` · `head_oops` · `head_dizzy`를 게임 크기(높이 118px = 255 × 0.5442 × 교전 0.85)와 3배로. 작업 7의 M1 · M3 장(게임 안의 맞은 순간). 팔은 작업 7의 M4 장(후보마다)과 지금 각도만의 장(`D-opponent_01-parried`), 그리고 상대 찍기 `big-hold`(큰 베기 예비 동작).
  - 물음 1(머리): 각 장의 표정을 한 낱말로 — "맞아서 아파함" · "어지러움" · "당황" · "화남" · "그 밖(적어라)". 아파함으로 읽히는 차례. 게임 크기에서 눈이 X로 보이는가.
  - 물음 2(팔): M4 장마다 "칼이 바깥으로 쳐내졌다"로 읽히는가, `big-hold`와 **같은 동작(칼을 치켜듦)으로 읽히는가**(읽히면 그 후보는 판에 걸린 줄을 붙임), 손가락이 펴져 보이는가.
  - 물음 3: 각 후보가 기준 장과 다른 곳을 모두 적어라(통과 = 머리는 눈썹 · 눈 · 입뿐, 팔은 자세뿐 — 소매 색 · 무늬 · 주먹 크기 · 칼 꼴 같음). 붙인 티(획 굵기 · 번짐 · 이음매).
  - 걸린 후보도 판에 올리되 그 줄을 붙인다(사용자가 본다).
- **7380 판 S-G6**(막는 판): `%TEMP%\bravi-G06\board-SG6.html` 한 장을 `start`로 띄운다(메인은 장을 Read하지 않는다). 위칸 머리 — 열 = 지금(각도만 — 회수의 `head_oops` 그대로) · T1 · T2 · G1 · G2(7378을 넘은 것만), 각 열에 게임 크기 장 · 3배 장 · 작업 7의 M1 장 · 7378 요약 · 7379 판정 줄 · 메인 추천 한 줄. 아래칸 팔 — 열 = 지금(각도만) · K1 · K2, 각 열에 M4 장 · 시트 조각 · 7378 요약 · 7379 판정 줄 · 메인 추천, 맨 끝에 `big-hold` 장을 견줌으로. 선택창 하나에 물음 둘:
  - **S-G6-1 맞은 표정**: 지금처럼 각도만 / T1 / T2 / G1 / G2 / 다시(한 줄 까닭).
  - **S-G6-2 쳐내진 팔**: 지금처럼 각도만 / K1 / K2 / 다시(한 줄 까닭).
  - "다시"는 물음마다 한 번 — T는 오버레이 고침(0장), G · K는 남은 몫(얼굴 1 · 팔 1) 안에서. 같은 꼴의 작은 판 S-G6b로 다시 묻는다.
  - 답에 따라: 둘 다 "각도만"이면 그림 · `bartolo_art.tres` 0줄, M 묶음 · T860을 넣지 않고 C1의 코드 · T861만 남긴다(칸이 비면 옛 동작 — 되돌리기는 파일 둘의 되돌림). 하나만 고르면 그 칸만 채운다.
- **7381 기록**: MANIFEST에 넣은 장마다 한 줄(바르톨로 줄 27행 뒤): 출처 = 바탕(`head.png` 또는 생성 시트) + 도구(`facetouch.ps1` + 손질 데이터 `docs/style/samples/G06-bartolo-head-hit.psd1` / `cutarms.ps1` + `cutarms-G06-bartolo.psd1`) + 생성 원본(`docs/style/basis/bartolo-parts-hitface.png` · `bartolo-arms-knocked.png` — 고른 것만) + sha256 + 관절 · 단위 + (머리) "얼굴 밖 바뀐 화소 0 · 알파 같음". G · K면 `basis/README.md`에 한 줄씩. `docs/style/GENERATION.md`에 "### 계획 G06" — 생성한 장 모두(쓰거나 버림 · 호출 · 입력 해시 · 버린 까닭). 바이블: 4절 표에 고른 머리의 줄 "맞음" 한 줄 + 표 아래 한 줄(쓰는 때 · 바탕이 미소 머리 · 지금 바르톨로뿐), 5절 185행 파츠 이름에 `HeadHit` · `ArmKnocked*`, 204행 따로 그린 팔의 쓰임에 "열린 패리 직후(계획 G06)" — 고른 것만. STYLE_SPEC에 표정 표가 따로 있으면 같은 줄. 새 PNG의 `.import`는 `head.png.import` · `arm_up.png.import`와 `[params]`가 같다.
- **7382 테스트와 찍기**:
  - **T861**(`tests/hit_art_tests.gd` 새 파일, C1 — 새 PNG 없이 돈다): 바르톨로 그림 데이터를 `duplicate(true)`한 사본에 메모리 그림(단색 `Image`)으로 `head_hit`, armUp 층을 복사한 `arm_knocked`(열쇠 `armKnocked`)를 채워 `OpponentView`에 건다(`hit_feel_tests.gd`의 뷰 세우는 꼴을 따름). ① 스침 사건 → 다음 `update_view`에서 머리 스프라이트의 텍스처 = `head_hit`, offset = −`head_hit.joint`. ② 코어 0.2초 뒤 → 상태 머리(회수면 `head_oops`). ③ 상대가 TELL이면 사건 직후에도 상태 머리. ④ 유효타(무너짐) → 맞은 머리, `core.ended`면 0.5초 뒤에도 맞은 머리. ⑤ 피하기(`dodged`) → 미소 머리. ⑥ 열린 패리(`STRIKE` `PARRIED`, `closed` · `bitten` 거짓, `next_strike < 0`) → `armKnocked` 묶음만 보이고 Arm 그림 · Hand 숨김, 코어 0.3초 뒤 상태 팔. `_art_key`는 사건 전과 같다. ⑦ `closed` · `bitten` · `braced` 패리와 휩쓸기를 읽어 연 끝 → 쳐내진 팔 없음. ⑧ 열린 패리 → `start_disarm()` → 쳐내진 팔 숨김, Arm 그림 보임, 칼 숨김, 날아가는 칼 있음. ⑨ **칸 없는 그림**(바르톨로 원본 데이터 · 세라피나)으로 같은 사건 열을 걸면 머리 텍스처의 열 · 보이는 팔 묶음의 열이 `head_for_hit` · `arm_key_for_hit`를 부르지 않은 기대값(상태 머리 · `_art_key`)과 같다. ⑩ ①~⑧ 내내 상태 글자 · 고리 · 귀띔의 전역 자리가 사건 전과 같다.
  - **T860**(같은 파일, C2 — 고른 칸만): 바르톨로 `head_hit`이 있으면 크기 · 관절 · 단위가 `head`와 같고 알파가 화소마다 같으며 바뀐 화소의 상자가 작업 0의 얼굴 상자 안. `arm_knocked`가 있으면 열쇠 `armKnocked`, `arm_arts`에 없음, `arm_arts.size() == 3`, 층 셋의 `part` −1 · 3 · 4, 주먹 층에 `outline`, 칼 층에 `tip`. 다른 상대 열셋의 그림 데이터는 두 칸 모두 null(시범 한 명).
  - **찍기 묶음 M**(`tests/feel_shots.gd` · `run_feel_shots.ps1`, C2, I · J · K처럼 `-Group M`일 때만 돈다 — 기본 186장 그대로): M1 바르톨로 스침(회수 · 몸통) 첫 장 / M2 그 0.2초 뒤 / M3 유효타 첫 장 / M4 열린 패리 첫 장 / M5 그 0.3초 뒤 / M6 열린 패리 → 무장 해제 / M7 세라피나 스침 첫 장 / M8 세라피나 열린 패리 첫 장 — 8장. 줄의 판정: 머리 텍스처 · 보이는 팔 묶음이 7372대로(칸이 null이면 상태 머리 · 상태 팔), 상태 글자 · 고리의 전역 자리가 사건 전과 차 0(D와 같은 잼), M4 · M6에 `fist_d`(주먹 층 가운데와 `_hand` 노드의 화면 거리) ≤ 0.3 × 화면 주먹 폭. `run_feel_shots.ps1` 49행 `$counts`에 `M = 8`, 머리 주석에 M 한 줄.
  - `tests/run_tests.gd`에 새 파일, `tests/impact.psd1`의 `TestChunks` D와 `hand-art-data` 줄(51행)의 `Tests`에 `hit_art_tests`(T860이 그림 데이터 경로를 스스로 짓는다).

## 작업

| # | 대상 | 할 일 | 완료 확인 |
|---|---|---|---|
| 0 | 사전 읽기(sonnet, 고치지 않음) → `%TEMP%\bravi-G06\task0.md` | ① 가지 `tools-art`, `git status` 깨끗, 머리 dc207a1(또는 C0). ② 이 트리 · `C:\godot\bravi-096e2` · `C:\godot\bravi-r02b`에서 `head_hit` · `arm_knocked` · `armKnocked` · `HIT_ART_MIN_W` · `G06-` · `T86[01]` · `S-G6` Grep 0, 결정 7370~7382 Grep 0. `bravi-r02b`의 `opponent_view.gd`가 이 트리와 7373의 여섯 자리(174 · 263 · 384~401 · 551~552 · 565 · 941행 둘레)에서 다른지 — 다르면 그 줄을 적는다. ③ `head.png`에서: 눈 · 눈썹 · 입 상자, 코 · 콧수염(있으면) · 얼굴 윤곽선 · 머리털 · 귀 상자, 살빛 칠 · 그림자 · 선 색, 눈썹 선 굵기, 얼굴 안쪽 화소 가운데 `facetouch`의 살빛 부류 비율과 두 선분(선↔칠 · 선↔그림자) 문턱 12 안 비율, 얼굴 상자(T860이 쓸 것). ④ `bartolo-parts.png`의 상자 (60,122)~(284,376)이 `head.png`의 불투명 화소와 RGB가 같은지(Crop의 전제). ⑤ armUp 세 조각의 게임 단위: 소매 폭 · 주먹 폭 · 선 단위 · 어깨 → 주먹 가운데 길이, `bartolo-arms2.png`의 크기. ⑥ 바르톨로의 회수 포즈(열린 패리 뒤에 서는 포즈들)의 `arm_deg`에 쳐내진 포즈 +28, armUp의 `rotation_deg` 180을 더해, 시트에서 칼을 어느 쪽으로 기울이면 게임에서 보는 쪽 왼쪽(몸 바깥)으로 기우는지 → 프롬프트의 `<쪽>`. ⑦ 바르톨로에게 스침 · 유효타 · 열린 패리 사건을 거는 찍기를 모두 찾아(`opponent_shots` · `part_counter_shots` · `ui_shots` · `pattern_shots` · `day_smoke`) 사건 뒤 몇 초에 찍는지 → 7372의 창(머리 0.16초 · 팔 0.225초) 안이면 "DIFF 기대" 목록. ⑧ `OpponentArt`의 칸을 돌거나 상대 그림 폴더의 PNG · MANIFEST 줄을 세는 테스트(`opponent_art_tests` 등)와 새 PNG에 바라는 것. ⑨ `feel_shots.gd`의 `_h_opponent()`가 누구인지 | 아홉 답이 기록에 있다. ②에서 R09가 여섯 자리를 고쳤으면 메인에 알리고 7373의 줄 번호만 고친다. ③의 살빛 비율이 95% 아래면 7375 ②를 켜는 값을 적는다. ④가 다르면 7376의 `Crop`을 쓰지 않고 메인에 알린다 |
| 1 | C1 코드(구현자 Sonnet — Edit · Write만) | `scripts/duel/opponent_art.gd`(7371) · `scripts/duel/opponent_view.gd`(7373의 여섯 곳뿐) · `docs/style/tools/facetouch.ps1`(7375) · `docs/style/tools/README.md`(facetouch 줄의 하는 일에 "상대 머리도 · `Stamp.Crop`") · `tests/hit_art_tests.gd`(T861만) · `tests/run_tests.gd` · `tests/impact.psd1`(7382) | 구현자 보고: `opponent_view.gd` numstat ≤ +8/−2, 다른 파일 0(`git status`), `facetouch.ps1` ASCII(`[^\x00-\x7F]` Grep 0), 7375의 피포 다시 만들기 해시 같음, 새 이름 Grep(`head_for_hit` 등이 겹치지 않음). 메인이 diff를 본다 |
| 2 | 확인 V0 → C1 | 아래 "확인" V0 | 기대 요약 |
| 3 | 생성(메인) | 작업 0의 `<쪽>`으로 프롬프트 넷을 쓰고 C1b 커밋 → 사용자에게 "생성 4장(상한 6)"을 알림 → `run-codex.ps1` 네 번. 원본을 `%TEMP%\bravi-G06\gen\`에 | 네 호출의 `done`과 막는 장치 통과, 장 수 4(또는 다시 — 7376의 까닭) |
| 4 | 머리 후보(sonnet 그림 준비) | T1 · T2 오버레이(`%TEMP%\bravi-G06\T1.psd1` · `T2.psd1`), G1 · G2는 `Stamp`(`Src` = 생성 시트, `Crop` = 머리 상자, `Rects` = 눈썹 · 눈 띠 + 입 상자, `-Protect` = 작업 0 ③). 7378 머리 | 판정 줄. 걸리면 오버레이만 고쳐 다시(두 번까지) |
| 5 | 팔 후보(sonnet 그림 준비) | 생성 시트마다 7377대로 재기 → 값 파일(작업 폴더 사본) → `cutarms.ps1` → `outline.ps1` · 칼끝. 조각과 층 값(관절 · 단위 · tip · outline · `rotation_deg`)을 `%TEMP%\bravi-G06\K1\` · `K2\`에. 7378 팔 | 판정 줄. 'up' 규칙으로 안 잘리면 7376의 기술적 실패(다시 1장) |
| 6 | C2 데이터 · 찍기 틀(구현자 Sonnet) | `data/opponents/bartolo_art.tres`에 `head_hit` · `arm_knocked` 칸(경로 `assets/art/opponents/bartolo/head_hit.png` · `arm_knocked*.png`, 층 값은 K1의 것으로 시작), `tests/feel_shots.gd` M 묶음 · `run_feel_shots.ps1`(7382), `hit_art_tests.gd`에 T860 | 구현자 보고, `git status`에 이 파일들만(그림은 작업 7이 놓음) |
| 7 | 게임 안의 장(메인 + verifier) | 차례(`wait_turn.ps1 -Name arttools` 백그라운드) → 판 r1~r4마다 메인이 후보를 제자리 이름으로 복사(r1 = T1 + K1, r2 = T2 + K2, r3 = G1, r4 = G2 — 팔은 K1 그대로), K가 바뀌는 판은 sonnet 그림 준비가 `bartolo_art.tres`의 `arm_knocked` 층 **숫자만** 그 K의 값으로 → verifier가 `run_feel_shots.ps1 -Group M -Shots %TEMP%\bravi-G06\shots\r<i>` 한 번씩 → `-Release` | 판마다 `RESULT: OK`(8줄 PASS). M4 `fist_d`가 넘으면 그 K의 `rotation_deg`만 고쳐 그 판을 다시(두 번까지 — 그 뒤엔 걸린 줄을 판에 적음) |
| 8 | 눈 판정(새 sonnet) | 7379 | `%TEMP%\bravi-G06\eye.md` — 세 물음의 답이 장마다 |
| 9 | 판 S-G6(sonnet이 HTML, 메인이 `start` · 선택창) | 7380 | 답 원문을 `%TEMP%\bravi-G06\answer.md`에 |
| 10 | 넣기 | 고른 것을 제자리에(각도만이면 그 칸 · 그림 · M · T860의 그 줄을 뺌 — 7380). 손질 데이터 `docs/style/samples/G06-bartolo-head-hit.psd1`(G면 `Stamp.Src`를 저장소 경로로), 값 파일 `docs/style/tools/cutarms-G06-bartolo.psd1`, 고른 생성 원본을 `docs/style/basis/`로. **저장소 경로로 도구를 다시 돌려 같은 해시**. 7381의 기록 · 바이블 | 다시 만든 해시 = 넣은 장, `-Verify`가 7378과 같은 값, 바이블을 고쳤으면 `check027.ps1` 못 찾은 수 0 |
| 11 | 확인 V1 · V2 → C2 | "확인" | 기대 요약 |
| 12 | 문서 → C3 → 멈춤 | "문서" 절. 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다 | 10장 꼴의 보고, `git status` 깨끗 |

둘 다 "각도만"이면 작업 10은 작업 6의 고침을 되돌리는 것뿐이고 V1 · V2 · C2 없이 12로(생성 원본은 GENERATION.md에 "버림"으로만).

## 확인

명령은 모두 메인이 `C:\godot\bravi-arttools`에서 전경으로, `PARTIAL`이면 같은 명령을 다시.

- **V0**(작업 1 뒤, C1 앞): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450` → 기대: `import: OK`, `opponent_view.gd` · `opponent_art.gd`는 화면 파일이라 빠른 층이 고르고 ALL PASS(T861 포함), 상대 · UI · 패턴 · 반격 찍기 **모두 SAME**(어느 그림에도 새 칸이 없다 — 7371의 "칸이 없으면 옛 동작"을 찍기가 잰다), `CHECK: OK`. 하나라도 DIFF면 멈추고 그 장의 이름을 보고(코드가 칸 없이도 무언가를 바꿨다).
- **V1**(작업 10 뒤): 같은 명령 → 기대: 테스트 ALL PASS(T860 · T861), **DIFF는 작업 0 ⑦의 목록뿐**(기본 예상: 바르톨로 상대 찍기 `touch-legs` · `touch-hand-thrust` — 둘 다 사건 뒤 0.01초라 맞은 머리. `day-bartolo-parry`는 0.3초라 팔 w 0.11 < 0.25로 SAME), 다른 상대의 장과 UI **모두 SAME**, `CHECK: OK`. 목록 밖의 DIFF가 바르톨로 장이면 sonnet이 그 장을 `-Shots`로 찍어 다른 상자가 머리 · 칼 팔 안인지 보고 보고서에 "예상 못 한 장"으로 적는다. 다른 상대의 장이 DIFF면 멈춘다(목표 2가 깨짐).
- **V2**(C2 직전): `… -Budget 450 -Full`을 `OK`까지 → 빠른 층 + 통계 층 ALL PASS, 걸음 · 골든 SAME(판정 0줄), UI SAME, 찍기는 V1과 같은 DIFF뿐, `CHECK: OK`. 이 트리로 C2.
- 창의 장: 작업 7의 M 묶음(verifier). 같은 묶음을 넣은 뒤 한 번 더(`-Shots %TEMP%\bravi-G06\shots\final`)는 V1 뒤 verifier가 — 8줄 PASS와 M1 · M4 장을 보고서에 경로로.
- 돌리지 않는 것: playtester(맞은 얼굴 · 쳐낸 팔의 길이는 손맛 — 판 뒤 사용자 손, BACKLOG G06-1). 찍기 묶음 D · H 전체(그림이 바뀌어도 줄의 잼은 각 · 자리 · 글이라 그대로 — 원하면 verifier가 `-Group D,H`를 한 번).

## 커밋

- **C0** 이 계획(메인).
- **C1** 작업 1의 파일들(V0 OK 트리). 생성 0.
- **C1b** `docs/style/prompts/G06-bartolo-face1.txt` · `face2.txt` · `arm1.txt` · `arm2.txt` — 첫 호출 전에(다시가 프롬프트를 바꾸면 그 호출 전에 덧커밋).
- **C2**(고른 것이 있을 때만) `assets/art/opponents/bartolo/head_hit.png` · `arm_knocked*.png`(+ `.import`) · `data/opponents/bartolo_art.tres` · `docs/style/samples/G06-bartolo-head-hit.psd1` · `docs/style/tools/cutarms-G06-bartolo.psd1` · (고른 생성 원본) `docs/style/basis/*` · `basis/README.md` · `tests/hit_art_tests.gd`(T860) · `tests/feel_shots.gd` · `tests/run_feel_shots.ps1` · `assets/MANIFEST.md` · `docs/style/GENERATION.md` · `docs/STYLE_BIBLE.md`(· STYLE_SPEC). V2 OK 트리.
- **C3** 문서(아래).

## 문서(C3)

- `docs/DECISIONS.md` 끝: 7370~7382 한 줄씩 + 실행 줄(쓴 장 수 / 상한 6, 후보마다 7378 값, 눈 판정 요약, 판 S-G6의 답 원문, 넣은 장 sha256 또는 "각도만 그대로", V1의 DIFF 목록).
- `docs/BACKLOG.md`: 334행 H03-4 끝에 "→ **바르톨로 시범(G06, 2026-12-12 — 판 S-G6에서 <답>, 결정 7370 · 7380). 나머지 상대는 G06b**". 새 줄 G06-1 **[손맛] 맞은 얼굴 · 쳐낸 팔의 길이와 스침에도 얼굴** — 0.25 문턱(머리 0.16초 · 팔 0.225초 + 멈칫), 스침에도 같은 얼굴(7372 임시). 사용자가 손으로 친 뒤. G06-2 **[그림] 나머지 상대 열셋**(G06b — 같은 도구 · 같은 줄, 상대마다 머리 손질 0장 + 팔 생성 1~2장). 걸린 줄이 있으면 G06-3~.
- 보고서 `docs/reports/G06-hit-face-knocked-arm.md`(CLAUDE.md 10장 꼴). 4번: G06b를 할지 · 몇 명씩(사용자 결정).
- `docs/PROGRESS.md` 끝 한 문단, `docs/HANDOFF.md`의 G 문단: "G06 끝, 다음은 G06b(판 S-G6의 답 · 사용자가 범위를 정함) 또는 정해진 것 없음(결정 7383부터)".

## 합칠 때 겹칠 수 있는 줄

- `scripts/duel/opponent_view.gd` 여섯 자리(7373) — **규칙 갈래 R09(`C:\godot\bravi-r02b`)가 같은 파일을 고친다**. 작업 0 ②가 그 갈래의 지금 줄과 견주고, 합칠 때는 여섯 줄을 손으로 다시 얹는 것이 가장 싸다(한 줄씩 독립).
- `scripts/duel/opponent_art.gd`(끝에 더함) · `data/opponents/bartolo_art.tres`(ext_resource · sub_resource 더함, `load_steps` 바뀜) — 다른 갈래가 바르톨로 그림 데이터를 바꾸면 겹친다(지금 없음).
- `tests/run_feel_shots.ps1` 49행 `$counts` · 머리 주석, `tests/feel_shots.gd`의 `_build_plan` 끝 — 규칙 갈래가 묶음 L을 더하면 같은 줄.
- `tests/impact.psd1` `TestChunks` D · 51행, `tests/run_tests.gd`의 목록 — 새 테스트 파일이 늘 겹치는 자리.
- `assets/MANIFEST.md` 27행 뒤, `docs/STYLE_BIBLE.md` 4절 표 끝 · 5절 185 · 204행, `docs/style/tools/README.md` facetouch 줄, `docs/DECISIONS.md` · `BACKLOG.md` · `PROGRESS.md` 끝, `HANDOFF.md` G 문단, `GENERATION.md` · `basis/README.md` 끝.

## 뼈대 세션에 넘길 것

- 없음(뼈대 파일 0줄). 알림만: `OpponentArt`에 칸 둘(`head_hit` · `arm_knocked`)이 생겼고 비면 옛 동작이다. 097 곁 세션의 새 상대(15~18) 그림이 이 칸을 채울지는 G06b의 답 뒤에 정한다(지금은 채우지 않아도 T860의 "다른 상대는 null" 줄만 그 상대를 넣을 때 고치면 된다).

## 위험

- **W1 꺾쇠 눈이 게임 크기에서 X(어지러움)로 읽힌다**: T2(막대 눈)가 다른 지렛대, 눈 판정 물음 1이 게임 크기로 묻는다.
- **W2 쳐내진 팔이 큰 베기의 든 팔로 읽힌다**(원칙 4): 기울기 둘(60° · 35°)을 후보로, 눈 판정 물음 2가 `big-hold`와 나란히. 둘 다 걸리면 판에 그대로 올리고 메인 추천은 "각도만".
- **W3 고침 생성이 소매 · 주먹 · 칼을 바꾼다**: 7377의 잼, 벗어나면 `K`로 덮고 그래도 걸리면 그 후보를 판에 걸린 줄과 함께(다시는 기술적 실패에만).
- **W4 R09와 `opponent_view.gd`가 부딪힌다**: 여섯 줄로 묶었고 작업 0 ②가 미리 본다.
- **W5 창이 짧아 안 보인다 / 길어 거슬린다**: 판의 M 장은 한 순간이라 길이를 못 판다 — G06-1로 사용자 손에. 값은 상수 하나.
- **W6 예상 못 한 찍기 DIFF**: 작업 0 ⑦이 미리 목록을 짓는다. 다른 상대의 DIFF는 멈춤.
- **W7 `day-bartolo-parry`(0.3초)가 문턱 가까이 있다**: 문턱을 0.25 아래로 내리거나 `parried_return`이 바뀌면 그 장이 DIFF가 된다 — 7372를 고칠 때 함께 본다.
- **W8 주먹이 손 노드에서 떨어져 조준 · 접촉점 · 날아가는 칼이 그림과 어긋난다**: `rotation_deg`로 맞추고 M4 · M6의 `fist_d`가 잰다.
- **W9 바르톨로의 살빛이 `facetouch`의 부류 밖**: 작업 0 ③ → 7375 ②.
