# 계획 109b2: 람베르토의 의뢰인 그림 — 생성(결투 그림을 기준으로) + 입회인 지팡이

- 버전: **v2.1 (2026-12-17)** — v2.1 고침(메인, v2의 tech REVISE T1 — 통과 조건 그대로라 재검토 없이): 프롬프트의 틀 말을 `waist up`으로 하나로(8288 시안 둘 · 11행), 권고 셋(작업 5의 `gen.ps1` 부름 꼴 · 판 K에서 지팡이 굵기와 주먹 세로를 같은 정의(둘 다 선 포함)로 재고 여유를 적음 · "그림 없이 둠"이면 바이블 구절 되돌림). v2 고침(사용자 답 2026-12-17 판 109b2-S0 → 메인 지시): **길을 결투 파츠 합성(0장)에서 생성(상한 2장, 119b 몫에서 당김)으로** 바꿈(8286 · 8287 · 8300 · 8302). 기준 그림 둘과 견본 스케치(8288), 지팡이 굵기를 주먹에 맞춤(8289 · 8301), Fh 창을 굳은 자로(8290), 같은 사람의 자(8292), `partsclient.ps1` 고침은 되돌림(8302), 작업 차례 · 판 · 커밋 · 멈춤 조건 · 위험을 생성 길로 다시. 작업 0 · 1은 끝(v1.1의 실행). 데이터 · 테스트 표(8296) · 깜빡임(8295) · 확인(8297)은 그대로.
- v1.1 (2026-12-17) — tech 1회차 REVISE(T1 `Fit` 뺌 · T2 주먹 줄을 손 층 마스크로) → 2회차 APPROVE. 그 길은 v2에서 닫음.
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리(2막 로드맵 `docs/plans/097-act2-roadmap.md` 377행 109b 줄)의 곁 계획. BACKLOG 109b-10(1193행)의 덧계획. 단계를 넘지 않는다. 결정은 사용자 답 둘(8300 · 8301)을 빼고 **메인이 대신 고름 · 임시**.
- 번호: 결정 **8285~8302**(계획) · 실행 덧줄 **8303~8309**(작업 0 ②가 8285~8309 Grep 0을 봄). **새 테스트 ID 없음**.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `art-109b2`(`art-116b` ff7f0a2에서 냄 — 뼈대 `story-116` ff4034f까지). 머리 785cfe4(C0p v1.1). 모든 경로는 이 나무 기준. 차례표 이름 `arttools`. 작업 폴더 `%TEMP%\bravi-109b2\`(작업 0의 기록 `task0.md`).
- 시작 수: 의뢰인 그림 서른아홉, `NO_PORTRAIT` 하나(`rite_lamberto`), `BLINK_BOXES` 26, 의뢰인 찍기 33. **생성 상한 2장**(의뢰인 몫 16 가운데 119b에 남겨 둔 4에서 당김). 끝 수: 그림 마흔, `NO_PORTRAIT` 0, 깜빡임 27(붙이면), 찍기 34, 119b 몫 4 − 쓴 장.

## 근거

- **의뢰**(`data/commissions/story/rite_lamberto.tres` — 읽은 사실): 1행 `load_steps=10`, ext_resource 여섯(3~8행 — id `1_commission` · `2_condition` · `3_seq` · `4_opponent` · `5_stage` · **`7_step`**, `6_`은 비어 있음), sub_resource 셋, 25행 `client_name = "옛 결투장 터의 람베르토"`, 31행 `stage = ExtResource("5_stage")`, `client_portrait` 없음. 상대 15 자노비 · 무대 court. 같은 `client_name`은 이 하나뿐 → T167 ①에 걸리는 다른 의뢰 0.
- **인물 노트**(`docs/story/characters.md` 607~620행 · `docs/style/act2-faces.md` 86~110행 — 읽기만): 60대 후반 · 굽은 등 · 마른 팔 · 짧은 흰 수염 · 대머리 테 · 긴 소매의 낡은 입회인 외투 · 바랜 자두빛, 소품 짧은 옛 칼 · **입회인 지팡이(의뢰인 그림만)**. 피할 이웃 안셀모(같은 색), 짝 브루노 · 바스티아노.
- **결투 그림**: 기준 그림 `docs/style/basis/lamberto-front.png`(109b), 파츠 `assets/art/opponents/lamberto/`, 칠 `--la-coat` `#94788C` / `#7C6375`(색조 317°, 외투 · 낮게 접은 깃 · 소매 · 커프) · `--la-beard` `#C2BBAF` / `#A8A194`(흰 머리 테 · 수염) · `--la-hose` 줄의 신 `#5A4636` / `#4A392C`(명세 212~214행). 표정 "지켜봄"(바이블 158행 — 눈에서 높이 떨어진 짧은 수평 막대 둘 · 작은 점 둘 · 수염 속 짧은 가로선). 판 109b 답(8150): 외투 색 · 길이 그대로. 109b3: 결투의 굽은 등은 사용자가 그대로 닫음.
- **작업 0의 수**(`task0.md` — 파츠 합성, 손질본 450×675): s 1.655, **Fh 115**(창의 64%), Fw 91, 얼굴 상자 y 17~131, 어깨선 행 189(어깨 폭 159 = 1.747 Fw, 턱 → 어깨선 58 = 0.50 Fh), 쥘 주먹 가운데 y 432 · 주먹 세로 70.4(0.61 Fh), 같은 배율의 칼날 폭 24.3(**0.211 Fh**), `torso.png`에 칼집 · 칼띠 없음, `head.png` 표정이 "지켜봄"과 맞음(눈썹 들림 0.0009 Fh), 눈 점 9×10(450 장), `check -DryRun` OK k1-d9ac769. 결정 8285~8309 Grep 0.
- **사용자 답**(2026-12-17 판 109b2-S0, 견줌 장 (가) 허리까지 Fh 115 · (나) 1.33배로 자름 · 바르톨로 · 카탈도): ① 얼굴 크기 → **생성으로 새로 그림**("119b 몫 4장에서 1~2장을 당겨 다른 의뢰인과 같은 꼴(가슴까지)로 새로 그립니다. 얼굴 · 옷이 결투 그림과 조금 달라질 수 있습니다") ② 지팡이 굵기의 자가 부딪힘(칼날 × 1.5 = 36.5 대 주먹 절반 35.2) → **주먹에 맞춤**(칼날 폭의 1.2~1.4배 · 주먹 절반 이하, 칼로 읽히는지는 블라인드가 막음).
- **앞선 길**: 결투 상대의 의뢰인 그림을 생성한 두 장 길 — `prompts/080b-bruno-a.txt`(넣는 그림 둘: in-1 우리 스케치 = 구도, in-2 결투 그림 = 같은 사람 · 화풍), 056 · 045b · 053b. GENERATION 873행 "결투 그림을 둘째 그림으로 넣으니 같은 사람의 옷 색이 채널 차 10 안으로 왔다". 실패한 본: G02 v1(바르톨로 — 몸이 옮겨짐 → 파츠 합성 길). 116b(`docs/plans/116b-nofri-cataldo-portraits.md` · 보고서): 견본 스케치(`samples/*.html` → `bake026.ps1` → 로컬 `generated/in/`) → 프롬프트 → C1 → 생성 → 지우기 · `cutpocket.ps1` · `fitclient.ps1`(1024×1536 → 450×675 고정 축소 ×0.4395) → 칠 옮김 → 판 S1 → 넣기 → 감은 눈 → 데이터 · 테스트 → 확인 → 문서. 카탈도는 허리의 주머니가 두 번 카운터 윗선 아래로 내려가 다시 그리기 둘을 썼다.
- **배운 것 셋**: 109b — 생성은 굽은 몸 · 큰 깃을 곧게 편다. 116b — 손에 든 것은 처음부터 팔꿈치 높이 · 카운터 윗선 위로 쓴다. 101b2 — 자는 생성 전에 좋은 쪽 사본으로 시험해 좋은 장을 막지 않는지 본다.
- **테스트 · 카운터의 사실**: v1.1에서 읽은 그대로(`counter_art_tests.gd` 9~67 · 68 · 71 · 73~76 · 78 · 167 · 289~302행, `stage6_tests.gd` 387~388행, `ambient_motion_tests.gd` 21~47행, `client_shots.gd` 3 · 43행, `run_client_shots.ps1` 6~8 · 27행, `day_ui.gd` 30 · 41행 → 카운터 앞 띠는 캔버스 630행부터).

## 목표와 범위

**확인할 결과**:

1. 166일차 9장 곁 `rite_lamberto`에 색 도형으로 서던 의뢰인이 **다른 의뢰인과 같은 꼴(가슴까지 — Fh 153.4~207.6)** 으로 서고, 플레이어가 결투에서 본 람베르토(대머리 · 흰 머리 테 · 짧은 흰 수염 · 수평 눈썹 막대 · 낮은 깃 · 바랜 자두빛 긴 소매 외투 · 좁은 어깨)로 읽힌다. 칼 · 모자 · 깃털 없이 **보는 쪽 왼손에 짧은 짙은 나무 지팡이**. `NO_PORTRAIT`가 빈다(그림 마흔).
2. 지팡이가 칼 · 칼집 · 몽둥이가 아닌 나무 지팡이로, 주먹이 그것을 쥔 것으로 읽힌다(블라인드). 베네데토와 한눈에 갈린다.
3. 생성 ≤ 2장, 119b 몫이 4 − 쓴 장으로 기록된다.
4. 감은 눈 장(0장)이 붙어 깜빡인다(걸리면 깜빡임 없음).
5. 판정 · 채점 · 일정 · 사연 글 · `scripts/` 0줄. check.ps1 OK, 마지막 트리의 `-Full` OK, 의뢰인 찍기 34.

**범위 밖**: 사연 · 한마디 · 의뢰의 다른 칸, 결투 파츠 · `lamberto_art.tres` 0줄, `partsclient.ps1`(되돌림 — 8302), 바르톨로의 `NEW_THREE` 줄(G02의 몫), `docs/story/`(읽기만), `CLAUDE.md` · 로드맵 097 · `act2-faces.md`(뼈대가 합칠 때 — BACKLOG 109b-11).

## 설계 결정

8300~8301은 사용자 답, 나머지는 **메인이 대신 고름 · 임시**. 실행 중 정한 값은 덧줄(`8289a` 꼴)이나 8303부터의 실행 줄로.

8285. **범위 — 한 장, 의뢰 하나**: `rite_lamberto.tres` → `assets/art/clients/lamberto.png`. `RENAMED` 고침 0. 되돌리기 쉽다 — 그림 · `.import` · 원본 · 감은 눈 장 · 덮개 · MANIFEST · `basis/README.md` 줄, 의뢰의 세 줄, `PORTRAITS` 줄을 `NO_PORTRAIT`로, `NEW_THREE` · `BLINK_BOXES` · 찍기 한 줄.

8286. **길 — 생성, 두 장 길**(8300): 넣는 그림 둘(in-1 견본 스케치 = 구도 · 자세 · 큰 머리, in-2 결투 그림 = 같은 사람 · 화풍)로 한 장을 그리고 지우기 · 손질 · 칠 옮김(0장)으로 자에 맞춘다. 버린 길: 파츠 합성을 넣는 그림으로(파츠의 팔은 곧게 내린 것뿐이라 구도 밑그림의 주먹이 Fh와 함께 묶인다 — 자름 배율 k에서 Fh = 115k ≥ 153.4이고 주먹 가운데 432k ≤ 590이려면 k가 1.334~1.366, 두 굳은 자의 끝에 걸친 구도를 생성이 따라 하면 하나가 걸린다), 결투 그림 한 장만(구도를 못 잡음 — 전신 · 칼 쥔 몸짓), 넣는 그림 셋(해 본 적 없음).

8287. **몫 · 차례 · 알림**: **상한 2장**(첫 장 + 다시 그리기 하나). 첫 장이 굳은 자와 블라인드 · 뜻을 알려 준 물음을 넘으면 1장으로 끝. 막힌 호출(거름)은 장으로 세지 않고 같은 프롬프트로 `-Try 2` 한 번, 또 막히면 멈춤 조건. 돌리기 전에 메인이 사용자에게 한 줄로 알린다: "이번 1장(상한 2), 119b 몫 4에서 당김 — 끝나면 119b는 4 − 쓴 장, 모델 `gpt-6.2-sol` · 추론 `high`". 호출마다 이번 · 쓴 장 · 남은 몫을 `%TEMP%\bravi-109b2\gen-log.md`에 먼저 적는다. 생성이 도는 동안 저장소를 고치지 않는다(호출 전후 `git status` 깨끗 · `~/.codex/config.toml` 해시 같음).

8288. **넣는 그림 둘 · 견본 스케치 · 프롬프트**:
- **in-1 = 견본 스케치** `docs/style/samples/109b2-client-lamberto.html`(116b의 꼴 — SVG 도형, 칠은 `--la-*`)을 `bake026.ps1`로 구운 로컬 `docs/style/generated/in/109b2-in-client-lamberto.png`(1024×1536, 바탕 `#D8D8D8`). 비례는 작업 0의 파츠 합성 수를 배율 1.565(= 180 ÷ 115)로 옮긴다 — 450 장 좌표로: 얼굴 상자 y 40~220(**Fh 180** — 창 가운데) · Fw 142, 대머리 위에 귀 위 흰 머리 테 둘 · 짧은 흰 수염 · 수평 눈썹 막대 둘 · 점 눈 둘(눈 줄 ≤ 코 가운데 − 4), 어깨선 y ≈ 311 · 어깨 폭 ≈ 248(1.75 Fw) · 턱 → 어깨선 ≈ 0.5 Fh(목이 거의 안 보임 · 어깨가 솟음), 작게 낮게 접은 깃, 긴 소매. **보는 쪽 왼팔을 팔꿈치에서 굽혀 주먹을 아랫가슴에**: 쥔 주먹 가운데 (≈ 140, **≈ 520**) · 주먹 세로 ≈ 110(0.61 Fh), 지팡이는 주먹을 지나 폭 ≈ 50(0.278 Fh) · 윗끝 주먹 가운데 위 ≈ 81(0.45 Fh, 어깨선 아래) · 세로에서 5°(윗끝이 몸 바깥) · 아래는 캔버스 밑으로. 다른 팔은 옆구리에 늘어뜨린 빈 주먹(위치 INFO). 이 좌표는 시안이고 판 K · S1(작업 2)이 맞춘다.
- **in-2 = 결투 그림** `docs/style/basis/lamberto-front.png`(같은 사람 · 화풍. 작업 2가 sha256을 적는다).
- 버린 기준 그림: 파츠 합성 `lam1/base.png`를 in-1로(8286), 파츠 합성을 셋째 그림으로(해 본 적 없음 — 대신 판 K의 자 시험 사본으로만 쓴다).
- **프롬프트** `docs/style/prompts/109b2-lamberto.txt` — 본보기 `080b-bruno-a.txt`(같은 사람 두 장 길, 대머리 노인). 바꾸는 줄은 그 파일의 5(`Subject:`) · 10(구도 셋째 항목 — 손의 자리) · 11(틀) · 15(표정 문장) · 16(디테일) · 18(칠) · 20(Do not add 끝) · 23(색)행과 **10행 뒤에 넣는 `Change from the second referenced image:` 항목 하나**. 작업 3이 본보기의 줄 번호를 다시 세어 굳히고, 바꾸지 않은 줄은 글자까지 같다(diff). 영어 · ASCII · 큰따옴표 없음, F11의 세 구절, 게임 · 작가 · 다른 작품 이름 없음, `Subject:`에 사연(결투 · 입회 · 도전장)을 쓰지 않는다(034).
  - 시안 `Subject:` `Lamberto, a grave, thin old gentleman of about sixty-eight in a Renaissance-era Italian town, the same man as in the second referenced image, shown from the waist up as a customer at a counter. He is bald on top, with a band of short white hair over each ear, a short white beard and a long straight nose. His shoulders are narrow and hunched up, his shoulder blades raised, so his head sits low and a little forward with almost no neck showing. He wears his long-sleeved, faded plum coat with a small, low, folded collar. He holds no sword.`
  - 시안 손(10행): `His hand on the viewer's left is raised to the height of his lower chest, that elbow bent close to his side, and it grips a short, straight, plain dark wooden staff, a little less than half as thick as his fist is tall. The staff stands nearly upright, leaning only slightly outward; its plain rounded upper end shows a short way above his fist, well below his shoulder, with one thin carved groove just under the top, and its lower part runs straight down past the bottom of the picture. The fist holding the staff is well above the bottom fifth of the picture. His other arm hangs relaxed at his side.`
  - 시안 `Change from the second referenced image:` `he is shown from the waist up behind a counter; his head is bare (no hat and no feather); he holds no sword and wears no scabbard; his hand on the viewer's left holds the short dark wooden staff. Keep everything else the same: the same bald head with the band of short white hair over the ears, the same short white beard, the same long nose, the same raised shoulder blades with almost no neck, the same small low folded collar and the same long-sleeved faded plum coat.`
  - (v2.1, T1) 틀 말은 모두 `waist up`(의뢰인 서른아홉의 프롬프트와 같은 틀 — 그 틀이 Fh 창에 든다). **3행은 바꾸지 않는다.** 11행은 `- Nothing covers the face or the head. The whole figure from the waist up is inside the image with a margin, including the whole head and the hand holding the staff.`(지팡이 아래 끝은 캔버스 밖으로 나가야 하니 `whole staff`는 쓰지 않는다). 프롬프트에 `chest up` Grep 0.
  - 표정(15행 끝): `His eyebrows are two short, thick, straight level bars set high above his eyes with a clear gap, each bar with both ends at the same height. His eyes are two small solid round dots looking straight at the viewer, set level with the middle of his nose. His mouth is one short straight level line, half hidden in his short white beard. His character shows in the expression: grave and watchful, an old man quietly watching, not sad, not sleepy, not angry and not smiling.`
  - 칠 · 색(18 · 23행): 외투 `faded plum 94788C with shadow 7C6375`, 흰 머리 테 · 수염 `warm off-white C2BBAF with shadow A8A194`, 지팡이 `dark wood 5A4636 with shadow 4A392C`, 눈썹은 선 색, 살 `EBC49F`. Do not add 끝: `a hat, a cap, a feather, a sword, a scabbard, any weapon, a club, a cane with a hook or a knob, a metal tip, a ring of metal, a badge, an emblem, armor, gloves, jewelry, lettering, paper, a wax seal, a flame, blood, an apron, a rope, a belt, letters, numbers or writing anywhere`.
  - **없어야 할 말**(바꾼 줄에서 Grep — 막는 구절 `No …` · `no <말>` · `not <말>` · Do not add 목록 · 칠 줄의 hex는 세지 않는다, 낱말 앞머리로): 116b 8265의 공통(`seal` · `wax` · `flame` · `fire` · `lantern` · `lamp` · `glow` · `blood` · `red` · `crimson` · `scarlet` · `knife` · `blade` · `glove` · `judge` · `duel`)과 083b 목록(명세 2063행), 그리고 `sword` · `weapon` · `spear` · `lance` · `pike` · `axe` · `club` · `cudgel` · `mace` · `baton` · `rod` · `cane` · `crook` · `knob` · `pommel` · `hilt` · `scabbard` · `metal` · `iron` · `brass` · `silver` · `gold` · `ferrule` · `ring` · `hat` · `cap` · `hood` · `feather` · `paper` · `letter` · `scroll` · `book` · `coin` · `purple` · `violet` · `pink` · `wine` · `pilgrim` · `monk` · `robe` · `beggar` · `shepherd` · `cross` · `bead` · `apron` · `rope` · `cord` · `belt` · `chain` · `jewel` · `witness` · `umpire`. **예외 하나**: `blade`는 `shoulder blades`로만(109b의 굽은 몸을 못 박는 말 — 8288 근거, 다른 자리의 `blade` 0). (`staff` · `wooden` · `groove` · `plum` · `bald` · `beard` · `white` · `collar` · `coat`는 그의 꼴이라 쓴다.)
  - 다시 그리기 `109b2-lamberto-2.txt`(8287의 둘째 장): 같은 넣는 그림 둘에 걸린 줄의 문장만 고친 온 프롬프트(116b-cataldo-2의 꼴). 줄마다의 고침 문장은 8292의 끝.
- 명세 `docs/style/STYLE_SPEC.md` 끝(116b의 줄 뒤)에 "계획 109b2의 줄"(넣는 그림 둘 · 바꾸는 줄 · 없어야 할 말 · 판정 줄의 수치), 바이블 13.3 표의 "의뢰인" 줄 그대로 · 새 팔레트 줄 0 · 표정 줄 0.

8289. **지팡이의 꼴 · 색 · 자**(8301):
- 곧은 짙은 나무 자루 하나, 칠 `#5A4636` / 그림자 `#4A392C`(그의 팔레트 안 — 새 색 0), 윗끝은 둥근 끝, 윗끝 바로 아래 선 색 홈 줄 하나. 쇠 · 놋 · 흰 끝 없음.
- **굵기**(바깥 선 포함 폭, 축에 수직, 주먹 위 · 아래 자루 행들의 중앙값): 칼날 폭 상당 b = **0.211 Fh**(작업 0 ⑦ — 24.3 ÷ 115)에서 **1.2b ~ 1.4b = 0.254 ~ 0.296 Fh** 그리고 **쥔 주먹 덩이(살 부류) 세로의 0.5배 이하**. Fh 180이면 45.6~53.2px. 부딪히면(주먹이 작아 0.5배 < 0.254 Fh) 걸림.
- 길이 · 자리: 쥔 점(주먹 덩이 가운데) 위로 0.3~0.6 Fh, 윗끝 행 ≥ 어깨선 행(어깨선 아래 — 베네데토의 "위 끝 챙 높이"와 가름), 아래는 캔버스 끝 4행 안에 지팡이 부류가 있다(바닥으로 이어짐 — 짧은 막대 · 몽둥이 막음), 630행 위로 보이는 길이 ≥ 0.8 Fh. 기울기(세로에서) 0~12°. 곧음: 중심선 잔차 ≤ 3px.
- **주먹이 앞**: 쥔 주먹 덩이를 1px 깎은 자리 안에 지팡이 부류 화소 0, 주먹 덩이 맨 윗행 위 6행과 맨 아랫행 아래 6행에 지팡이 부류 행이 각각 4 이상(이어짐).
- 금속 회색 부류(`#CFC8BA` ± 24, 가장 가까운 부류가 이김 — `--la-beard`와 가깝다) 덩이 0(흰 머리 테 · 수염 상자 밖에서).
- 짝과 가름: **베네데토**(`--bn-coat` `#617A61` 겉옷 · 모자 · 밝은 `--sc-knob` `#8A6440` 지팡이, 위 끝 챙 높이) — `--bn-coat` · `--sc-knob` 부류 덩이 0. 아고스티노(결투 상대 — 의뢰인 그림 없음)는 짝 줄에만. 브루노 · 안셀모 · 바르톨로 · 노프리는 판의 짝 줄.

8290. **굳은 자(공통 — 450×675 손질본에서)**: 틀(T167 ③ — 위 두 모서리 알파 0, 위 4줄 · 위쪽 450행 좌우 4열 불투명 0, 지팡이 포함). **Fh 153.4~207.6 — 굳음**(넘김 없음). 쥔 주먹 가운데 y ≤ 590(스케치는 ≤ 560). 얼굴 상자 안 소품 0(G8), d2 20화소 이상 덩이 0(T176 — `cutpocket.ps1`), 바탕 색 불투명 화소 0(056-6). 눈 높이 E ≤ N_mid(116b 8264 — 스케치는 E ≤ N_mid − 4). 눈썹 들림 ≤ 0.03 Fh(스케치 ≤ 0.025). 대표 면의 색 규칙(서른아홉과 색조 20° / Y 0.08)은 **INFO** — 외투는 결투 그림의 색이다. 안셀모 · 가장 가까운 셋과의 차를 판에 적는다.
- **0장 손질의 사다리**(G1 · G2에서 자에 걸리면 이 차례로, 각 손질 뒤 같은 판을 다시 잰다): ① 지우기 · `cutpocket.ps1`(닫힌 틈 — 지팡이와 팔 · 몸 사이, 늘어뜨린 팔과 몸 사이) ② 칠 옮김(116b `recolor-111b.ps1`의 사본 — 외투 · 지팡이 · 흰 털, 테두리 · 살 · 눈 · 눈썹은 건드리지 않음) ③ **배율 손질**(Fh만 걸릴 때): 지운 1024×1536 장을 아래 가운데를 붙박고 배율 k′ ∈ [0.85, 1.25]로 자르거나(k′ > 1) 위 · 옆에 투명을 더해(k′ < 1) `fitclient.ps1`에 넣는다(작업 폴더의 `fitk.ps1`). 틀 · 주먹 · 지팡이 자를 함께 넘어야 하고 k′는 덧줄 8303. 사다리로 못 풀면 다시 그리기(8287).

8291. **표정 — "지켜봄"**(바이블 158행 그대로 — 새 표정 줄 0): 프롬프트의 표정 문장(8288). 재는 자는 8290의 눈 높이 · 눈썹 들림과 8292 ④의 막대 둘 높이 차. 슬픔 · 졸음 · 멍함 · 화남으로 읽히면 다시 그리기 문장(8292 끝). 이제 생성이라 결투 머리와 달라도 되지만, 플레이어가 아는 얼굴과 다르게 보이는지는 뜻을 알려 준 물음(8293)이 본다.

8292. **같은 사람의 자와 표지**(굳음 — 부류는 가장 가까운 부류가 이김, 칠 옮김 뒤에 잰다. 재기는 `clientmeasure.ps1 -Pal`(살 · `--la-*` · 지팡이 · 금속 · `--bn-coat` · `--sc-knob` · `hat.png` · `feather.png`의 잰 칠) + 116b 사본, 출력 `%TEMP%\bravi-109b2\measure-<판>.txt`):
- ① **외투**: 칠 옮김 **전** 잰 외투 색이 자두 부류(색조 317 ± 15° · S ≤ 30%), **뒤** `#94788C`와 채널 차 ≤ 4. 앞이 부류 밖이면 다른 옷으로 본다(칠 옮김으로 받지 않음 — 다시 그리기).
- ② **대머리**: 눈썹 줄 위 머리 윤곽 안(선 색 빼고)의 살 부류 ≥ 85%, 짙은 머리털 부류 덩이 0, 모자 · 깃털 부류 덩이 0.
- ③ **흰 머리 테 · 수염**: `--la-beard` 부류 덩이가 얼굴 상자 좌우 바깥(눈 줄 − 0.3 Fh ~ 턱 줄)에 한쪽에 하나 이상씩(넓이 ≥ 30화소), 코 아래 가운데(얼굴 가운데 ± 0.2 Fw)에 수염 덩이 하나(폭 ≥ 0.3 Fw).
- ④ **수평 눈썹 막대**: 선 색 막대 둘, 막대마다 들림 ≤ 0.03 Fh, 두 막대의 높이 차 ≤ 0.03 Fh, 막대 아랫끝 ~ 눈 점 윗끝 사이 INFO(파츠는 높이 떨어짐).
- ⑤ **낮은 깃 · 목**: 얼굴 가운데 ± 0.3 Fw 띠에서 외투 부류의 맨 윗행 ≥ 턱 줄 − 0.05 Fh(깃이 턱 · 수염 위로 솟지 않는다). 턱 → 어깨선 INFO(파츠 0.50 Fh).
- ⑥ **좁은 어깨**: 어깨 폭 ÷ Fw = 1.75 ± 15%(1.49~2.01, 파츠 1.747).
- ⑦ **긴 소매**: 어깨선 아래 살 부류 덩이는 손 둘뿐(넓이 ≥ 0.1 Fh² 덩이 ≤ 2).
- ⑧ **칼 없음**: 금속 회색 부류 덩이 0(8289), 칼집 · 칼띠 0.
- 줄마다의 다시 그리기 문장(8288 `-2`에 그대로 — 없어야 할 말 Grep): Fh 작음 → `Big head, a little bigger than in the first referenced image.` · 주먹 낮음 → `The fist holding the staff is raised higher, at the middle of his chest.` · 지팡이 굵기 → `The staff is a little thinner (or thicker): about two fifths as thick as his fist is tall.` · 지팡이 짧음 / 바닥에 안 닿음 → `The staff runs straight down past the bottom of the picture.` · 윗끝 높음 → `The rounded upper end of the staff ends well below his shoulder.` · 무기로 읽힘 → `The staff is a plain walking support of dark wood, smooth and even, with no head, no tip and no binding.` · 머리털 · 모자 → `He is bald on top; only a band of short white hair over each ear.` · 수염 없음 · 짙음 → `His short beard is warm off-white.` · 깃 큼 · 목 김 → `His collar is small, low and folded flat; his shoulders are hunched up with almost no neck showing.` · 어깨 넓음 → `His shoulders are narrow, as in the second referenced image.` · 소매 짧음 → `His coat sleeves are long, down to his wrists.` · 표정 → `He looks grave and watchful, not sad and not sleepy.` · 눈 낮음 → 116b 8264의 문장. 다른 사람으로 읽힘 → `Draw exactly the same man as in the second referenced image: the same face, the same nose, the same beard and the same coat.`

8293. **눈 확인**(새 sonnet — 메인은 장을 Read하지 않는다):
- **블라인드 먼저**(이름 · 직함 · 사연 · 결투 그림을 주지 않은 새 에이전트, 카운터 합성 한 장): "나이 · 직업 · 성격 한 줄, 손에 든 것은 무엇인가". 굳은 줄 하나 — **든 것이 칼 · 칼집 · 몽둥이 · 무기로 읽히면 걸림**. 직업 짐작(노인 · 관리 · 은퇴한 군인 · 스승 쪽이면 좋음, 수도사 · 거지 · 순례자 · 목동이면 판에 적음)은 막지 않는다.
- **뜻을 알려 준 물음**(다른 새 에이전트): 손질본 · `basis/lamberto-front.png` · 게임 `head.png` · `torso.png` · 파츠 합성 `lam1/base.png`를 나란히 받고 "같은 사람인가, 결투 그림과 다른 곳을 모두 적어라(머리 · 머리털 · 얼굴 · 수염 · 몸 두께 · 어깨 · 목 · 깃 · 소매 · 손 · 색 · 그 밖)". 통과 = 같은 사람이고 다른 곳이 받는 목록(자세 — 굽힌 팔 · 지팡이 · 칼 · 모자 없음 · 가슴까지 자름 · 그림의 다듬음)뿐. 더해: 지팡이가 나무 지팡이로 · 주먹이 그것을 쥔 것으로 읽힌다, 칼 · 모자 · 깃털 · 글자 · 피 없음, 이음새(목 · 어깨 · 손목 · 지팡이와 손)가 끊겨 보이지 않는다, 짝 줄(8289)과 섞이지 않는다(특히 베네데토), "지켜봄"이 담담히 지켜보는 얼굴로 읽힌다(슬픔 · 졸음 · 멍함 · 화남이면 걸림).
- 걸린 줄을 눈 에이전트가 "자의 한계"라 해도 **굳은 줄은 메인이 넘기지 않는다**(멈춤 조건 ②). INFO 줄만 판에 적고 간다.

8294. **판 109b2(막지 않음)**: `%TEMP%\bravi-109b2\board-109b2.html` 한 장 — 카운터 합성(게임 크기 — 의뢰인 자리 (80, 120) 300×450, 630행 위 앞 띠), 450 장, 결투 전신 `basis/lamberto-front.png` · 파츠 합성 `lam1/base.png`, 짝 줄(베네데토 · 브루노 · 안셀모 · 바르톨로 · 노프리 의뢰인 그림, 같은 판의 상대 `basis/zanobi-front.png`), 감은 눈 나란히(작업 8 뒤에 채워 다시 띄움), 굳은 자 요약(PASS · 쓴 손질 · Fh · 색 INFO), 블라인드 한 줄, 쓴 장 수와 119b 몫, 맨 아래 마흔 한 줄. 메인이 `start`로 띄우고 기다리지 않는다. 물음(기본 모두 "이대로"): ① 지팡이의 꼴 ② 같은 사람으로 보이는가(결투 그림과 다른 곳) ③ 표정 ④ 그 밖. 답에 따라: 색 · 칠이면 0장 덧계획 109b2b, 꼴 · 얼굴 · 몸이면 남은 몫(119b의 것) 안에서 사용자가 장 수를 정한다.

8295. **깜빡임 — 넣는다**(G10의 길, 0장): W1(그림 준비 sonnet) → W2(다른 새 sonnet, G10 계획 70~81행의 ⓐ~ⓔ + ⓓ 덧물음 "흰 수염 · 머리 테가 덮개에 걸려 튀지 않는가") → 고침 한 번(W3) → 두 번 걸리면 **깜빡임 없음**(BACKLOG 109b2-n). 생성으로 고치지 않는다. 굵기 6 시작, 선 색은 눈 점의 가장 어두운 쪽 화소(111b-7), 눈 상자가 눈썹 · 수염 상자와 1px 넘게 겹치면 덮개 둘(바르톨로의 길). 파일 `docs/style/tools/blink-lamberto.psd1`(+ 덮개), `assets/art/clients/blink/lamberto.png`, `BLINK_BOXES`에 `"lamberto.png": Rect2i(…)`를 34행 `"ines.png"` 뒤(35행 `"leandro.png"` 앞). 손질본의 눈 점이 지름 4px 아래면 W1을 돌리지 않고 없음(덧줄 8295a).

8296. **데이터 · 테스트**("테스트" 절 — v1.1과 같고 주석 낱말만 생성으로):
- `rite_lamberto.tres` 세 줄: 1행 `load_steps=10` → `11`(숫자와 `format` 사이 띄어쓰기 하나 — 085b 2457a), 8행 `7_step` 다음 새 9행 `[ext_resource type="Texture2D" path="res://assets/art/clients/lamberto.png" id="8_portrait"]`(`6_`이 비어 있어도 가장 큰 7 다음), `stage = ExtResource("5_stage")` 줄 바로 다음에 `client_portrait = ExtResource("8_portrait")`. 다른 칸 0줄.
- 판정 · 뇌 · 채점 · 일정 · 상대 · 날 · 이야기 · 장 · `data/day_schedule.tres` · `scripts/` · 골든 · 노트 0줄.

8297. **확인 — Q01의 꼴**("확인" 절): 메인이 `$env:BRAVI_CHECK_FG_SEC='480'` 뒤 `tests\check.ps1 -Turn arttools -Budget 300` 전경, `PARTIAL`이면 같은 명령을 다시. 의뢰인 찍기는 V2(verifier — `RESULT:` 줄과 `portrait,` 줄 수만)로 한 번 — 116b가 못 돌린 둘(BACKLOG 116b-6)을 함께 본다. 새 PNG의 `.import`는 첫 check의 가져오기가 만들고, `.import`가 든 트리에서 `-Full`을 한 번 더. 봇 · `-Long` · 녹화는 돌리지 않는다.

8298. **커밋의 차례**: C0p2(이 v2 — 메인, 작업 1′ 뒤 깨끗한 트리) → C1(견본 스케치 · 프롬프트 · 명세 · 바이블 — 판 K · S1 통과 뒤, 생성 0 · Godot 0) → [생성 G1 — 호출 전후 `git status` 깨끗] → C1b(`109b2-lamberto-2.txt` — 쓸 때만, **그 호출 전에**) → [G2] → C2(그림 · 원본 · `basis/README.md` · 감은 눈 장 · 덮개 · `.import` · MANIFEST · GENERATION · 의뢰 · 테스트 — V3 `-Full` OK 트리) → C3(문서). 넣기 · 깜빡임 · 데이터 · 테스트는 모든 생성 · 손질이 끝난 뒤.

8299. **애셋 기록**: `assets/MANIFEST.md` 의뢰인 절 — `art/clients/cataldo.png` 줄 뒤에 한 줄(파일 · 쓰는 의뢰 · 450×675 · `generated` · 원본 `docs/style/basis/client-lamberto.png` · 프롬프트 · thread · 넣는 그림 둘의 해시 · 손질(칠 옮김 값 · k′) · sha256 · 굳은 자의 PASS · 밉맵 끔), blink 줄은 `blink/cataldo.png` 줄 뒤(상태 `edited`, 원 그림 + `facetouch.ps1` + 덮개, sha256). 원본을 `docs/style/basis/client-lamberto.png`에, `basis/README.md`에 한 줄("메인이 대신 고름 — 109b2, 사용자 답 8300"). `docs/style/GENERATION.md` 끝에 "### 계획 109b2"(몫 · 호출 · 마른 실행 · 재기 · 손질 · 배운 것 — `gen-log.md`에서). 바이블 `docs/STYLE_BIBLE.md` 4절 "의뢰인" 문단 끝에 한 구절("— 람베르토(109b2): 결투 그림을 둘째 그림으로 그린 가슴까지의 노인, 보는 쪽 왼손에 짙은 나무 지팡이, 표정 지켜봄"), 쓸 만한 배운 것이 있으면 13.8에 한 줄. 새 팔레트 줄 · 표정 줄 0. `docs/style/tools/README.md`는 고치지 않는다(106b-8).

8300. **사용자 답 ① — 얼굴 크기: 생성으로 새로 그림**(2026-12-17 판 109b2-S0 선택창). 파츠 합성의 Fh 115(창의 64%)를 받지 않고, 119b 몫 4에서 1~2장을 당겨 다른 의뢰인과 같은 꼴(가슴까지)로. 사용자가 "얼굴 · 옷이 결투 그림과 조금 달라질 수 있다"를 알고 고름 — 그래서 같은 사람은 8292의 굳은 자와 8293이 막고, 넘지 못한 장을 받지 않는다.

8301. **사용자 답 ② — 지팡이 굵기: 주먹에 맞춤**(같은 선택창). v1.1의 "칼날 × 1.5 이상"과 "주먹 절반 이하"가 부딪힘(36.5 대 35.2) → 칼날 폭의 1.2~1.4배 · 주먹 절반 이하(8289), 칼로 읽히는지는 블라인드가 막는다(8293).

8302. **길 바뀜 — v1.1의 파츠 합성 길을 닫음 · `partsclient.ps1` 고침은 되돌림(ㄴ)**: 작업 0 · 1은 v1.1대로 끝났고(재기 · 도구 고침 — G02 해시 같음 확인), 그 수는 견본 스케치의 비례와 자의 시험에 쓴다. 도구 고침은 이 계획의 어떤 장도 쓰지 않아(in-1은 팔을 굽힌 스케치 — 8286) 커밋하지 않는다 — 쓰임 없는 도구 길(`Staff`는 시험 한 번)을 저장소에 두지 않고 합칠 면을 늘리지 않으려는 것. diff를 `%TEMP%\bravi-109b2\partsclient-109b2.patch`로 남기고 `git checkout -- docs/style/tools/partsclient.ps1`. BACKLOG G02-1은 열린 채 "109b2가 빠진 열쇠 · `HandLineRows` · `Staff`를 람베르토로 고쳐 보고 G02 바이트 같음을 확인 — 되돌림, 패치는 작업 폴더(지워질 수 있음)"를 덧붙인다. 되돌리기 쉽다(패치를 다시 대면 된다).

## 판

작업 폴더 `%TEMP%\bravi-109b2\`. 판의 장 · 재기는 sonnet 그림 준비 에이전트가(판 하나마다 새로, 출력은 파일, 판정 줄만), 도구는 `%TEMP%\bravi-116b\`의 사본(`gen.ps1` · `run-codex-116b.ps1` · `recolor-111b.ps1` · `s1b\s1b-measure.ps1` · `boards-s1-116b.ps1` · `s2\ms2.ps1` · `sketch\render.ps1`)을 이 폴더로 복사해 경로 · 사람 · 표지만 바꾼다(복사 뒤 `bravi-116b` Grep 0, 람베르토의 표지는 새로 — 111b-9). 저장소 도구는 고치지 않는다.

| 판 | 무엇을 | 굳은 자 | 눈 확인 |
|---|---|---|---|
| **K** 자 시험(작업 2, 0장 — 101b2의 교훈) | **R-a** = `lam1/base.png`를 위 가운데 기준 1.35배로 자른 450×675(Fh 155.3 · 주먹 583 — (나)의 1.33배는 Fh 152.95로 창 밖이라 1.35), **R-b** = 견본 스케치를 구워 `fitclient.ps1`로 줄인 장 | R-a: 8290(틀 · Fh · 주먹 · E · 눈썹) + 8292 ①~⑧ 전부 PASS여야 한다(결투 그림 그대로가 걸리면 **자가 틀렸다** — 자를 고치고 덧줄 8303). R-b: 8290(스케치 값) + 8289 전부 + 8292 ②~⑧ | 없음 |
| **S1** 견본 스케치(작업 2, 0장) | R-b · 카운터 합성 · 짝 줄 | K의 R-b | 새 sonnet: 같은 사람의 구도로 읽힘 · 팔을 굽혀 쥔 지팡이 · 큰 머리. 블라인드(8293)가 든 것을 무기로 읽으면 스케치 고침(0장) |
| **G1 · G2** 생성 장(작업 5) | 원본 · 지운 장 · 450 손질본 · 카운터 합성 · 짝 줄 | 8289 · 8290 · 8292 전부, 0장 손질의 사다리(8290) 뒤 | 블라인드 → 뜻을 알려 준 물음(8293) |
| **판 109b2** 띄움(8294) | `board-109b2.html` | — | 메인이 `start`, 기다리지 않음 |
| **W1 · W2** 감은 눈(8295) | G10 계획 70~81행 그대로 | `-Verify` `outside_changed=0 · foreign_color=0 · allow_hits=other:0,protect:0` | ⓐ~ⓔ + 덧물음. 붙임 / 고침 / 뺌 |
| **S5** 게임(V2 — verifier, 수 열만) | 의뢰인 찍기 서른넷(창) | `RESULT: OK (CLIENT SHOTS OK 34, 1280x720, …)`, `portrait,` 34줄이 (80, 120) 300×450 ± 2 | 창 눈 판정은 안 돌림(카운터 합성이 대신 봄) |

## 테스트(결정 8296 — 새 ID 없음)

| ID · 파일 | 고침 |
|---|---|
| T77 · `tests/counter_art_tests.gd` `PORTRAITS` | 66행 뒤(67행 `}` 앞)에 탭 하나로 `"rite_lamberto.tres": "lamberto.png",` |
| T77 · 같은 파일 68 · 74행, 71행 뒤 | 68행 끝 "(116b가 다시 비웠다)" → "(109b2가 비웠다 — 남은 의뢰 0)". 71행 뒤에 `## 115가 람베르토의 rite_lamberto를 그림 없이 더했고 109b2가 결투 그림을 기준으로 생성한 그림을 넣어 PORTRAITS로 옮겼다(결정 3015 · 8285).` 74행 → `const NO_PORTRAIT: Array[String] = []`(타입 그대로) |
| T167 ③ · 같은 파일 75 · 76행 | 76행 `NEW_THREE` 끝(`"cataldo.png"` 뒤)에 `, "lamberto.png"`. 75행 끝 "… 116b의 둘." → "… 116b의 둘, 109b2의 하나(람베르토 — 결투 그림을 기준으로 생성)." |
| T167 ① · 73행 `RENAMED` · T176 · T198 ⑨ | 고침 0 |
| T866 · `tests/ambient_motion_tests.gd` `BLINK_BOXES` | 붙였을 때만 34행 `"ines.png"` 뒤에 `"lamberto.png": Rect2i(…),` |
| 찍기 · `tests/client_shots.gd` | 43행 뒤에 `["counter-lamberto", "res://data/commissions/story/rite_lamberto.tres"],`. 3행 "의뢰인 서른셋" → "의뢰인 서른넷", "… 116b가 둘을 더했다" → "… 116b가 둘을, 109b2가 하나를 더했다" |
| 찍기 · `tests/run_client_shots.ps1` | 27행 `$count = 34`. 6행 "(33 shots … plan 116b two)" → "(34 shots … plan 116b two, plan 109b2 one)", 7행 "CLIENT SHOTS OK 33" → "34" · "thirty-three" → "thirty-four", 8행 "thirty-three" → "thirty-four"(ASCII · BOM 없음) |

## 작업 목록

차례대로. 완료 확인은 메인의 diff · 파일 읽기, 재기 도구의 판정 줄, check.ps1의 요약이다.

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **끝**(v1.1 — `task0.md` 열 답) | — | — |
| 1 | **끝**(v1.1 — `partsclient.ps1` 고침, 커밋 안 함). **1′(v2)**: 메인이 `git -C C:\godot\bravi-arttools diff -- docs/style/tools/partsclient.ps1`를 `%TEMP%\bravi-109b2\partsclient-109b2.patch`로 남기고 `git checkout -- docs/style/tools/partsclient.ps1`(8302). 그 뒤 C0p2 | 패치 · 도구 | `git status` 깨끗(C0p2 전엔 이 계획 파일만), 패치의 sha256을 `task0.md` 끝에 |
| 2 | **견본 스케치 · 판 K · 판 S1**(0장 — sonnet 그림 준비 하나 + 눈 sonnet + 블라인드). 견본 `docs/style/samples/109b2-client-lamberto.html`(8288 in-1의 좌표 · `--la-*` 칠), `bake026.ps1`로 로컬 `docs/style/generated/in/109b2-in-client-lamberto.png`(1024×1536 · `#D8D8D8`). 도구 사본(위 "판" 절). R-a · R-b를 만들어 판 K, 걸리면 R-a는 자를 · R-b는 스케치를 고쳐 다시(0장). `basis/lamberto-front.png` · 의뢰인 서른아홉의 sha256(작업 0 ③과 같은가) · `~/.codex/config.toml` 해시를 적는다 | 견본 하나, 로컬 in 하나, `measure-K.txt` · `measure-S1.txt` · `board-S1.png` | 판 K의 R-a가 8290 · 8292 전부 PASS(고친 자는 덧줄 8303), R-b가 8289 · 8290(스케치 값) · 8292 ②~⑧ PASS, S1 눈 확인 · 블라인드 통과 |
| 3 | **명세 · 바이블 · 프롬프트**(8288 · 8299의 바이블 구절). 프롬프트 `docs/style/prompts/109b2-lamberto.txt`, 명세 "계획 109b2의 줄", 바이블 4절 한 구절. 마른 실행(사본 `gen.ps1 -DryRun` — 호출 0) | `docs/style/prompts/109b2-lamberto.txt` · `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md` | ASCII · 큰따옴표 0 · 금지 이름 0 · 8288의 없어야 할 말 0(예외 `shoulder blades` 하나 — 낱말 앞머리 Grep). 바꾸지 않은 줄이 `080b-bruno-a.txt`와 글자까지 같다(diff가 8288의 줄뿐). F11 세 구절. `docs/style/tools/check027.ps1`의 못 찾은 수가 HEAD와 같다. 마른 실행 명령에 `gpt-6.2-sol` · `high` · `read-only`, `--image` 둘(in-1 · in-2의 해시가 작업 2와 같음), `{WORKDIR}` 남음 0 |
| 4 | **C1 커밋** — 견본 · 프롬프트 · 명세 · 바이블(생성 0 · Godot 0) | — | `git status` 깨끗 — 생성 전 조건 |
| 5 | **알림 → 생성 G1**(8287). 메인이 사용자에게 한 줄 알린 뒤 `gen-log.md`에 먼저 적고, 사본 `gen.ps1 -Name lamberto [-Try n] -Second <in-2> -TimeoutSec 540`(116b의 길 — `gen.ps1`이 `-Name`이 빌 때 줄을 빼도록 고친 `run-codex` 사본을 만들어 `-Plan 109b2 -G lamberto -Name '' / '2'`로 부른다. 사본에서 고칠 곳: ValidateSet · `116b` 경로 · 작업 폴더 — 작업 3의 마른 실행이 이 꼴로 돈다)을 전경으로(모델 `gpt-6.2-sol` · 추론 `high`를 호출마다 명시). 지우기 → 0장 손질의 사다리(8290) → 판 G1(새 sonnet 재기 + 블라인드 + 뜻을 알려 준 물음). 걸리면 `109b2-lamberto-2.txt`(8292 끝의 문장) → **C1b** → G2 → 판 G2. 둘째도 걸리면 멈춤 조건 ② | 로컬 `docs/style/generated/109b2-lamberto(-2).png`, 작업 폴더의 손질본 · `measure-G1(2).txt` · `board-G1(2).png` · `gen-log.md` | 판 G의 굳은 줄 전부 PASS · 블라인드가 무기로 안 읽음 · 뜻을 알려 준 물음 통과. 호출 전후 `git status` 깨끗 · 설정 해시 같음. 쓴 장 ≤ 2 |
| 6 | **판 109b2 띄움**(8294) | `%TEMP%\bravi-109b2\board-109b2.html` | 띄운 기록이 `gen-log.md`에 |
| 7 | **그림을 게임에**. 손질본 → `assets/art/clients/lamberto.png`(판 G에서 본 장과 같은 해시), 원본 → `docs/style/basis/client-lamberto.png`, `basis/README.md` 한 줄, MANIFEST 그림 줄, `gen-log.md`를 GENERATION "### 계획 109b2"로(8299) | 위 파일 | 해시 대조. 다른 의뢰인 서른아홉 · `basis/lamberto-front.png` · 람베르토 파츠의 해시가 작업 0 ③ · 작업 2와 같다 |
| 8 | **감은 눈**(8295 — W1 → W2 → 필요하면 W3, 0장). 붙이면 덮개 · 장 · MANIFEST blink 줄 | `docs/style/tools/blink-lamberto.psd1`(+ 덮개), `assets/art/clients/blink/lamberto.png`, MANIFEST | `-Verify` 세 값 0, W2 "붙임"(아니면 없음과 까닭을 `gen-log.md`에). 저장소 경로로 다시 돌린 장의 sha256이 W2가 본 장과 같다 |
| 9 | **데이터 · 테스트**(구현자 Sonnet — Edit로만, 다시 읽지 않기, 세션 폴더 밖이라 고칠 범위를 한 번 Read, 새 이름 Grep). 8296의 세 줄(지시문에 `load_steps=11` · 새 9행 · id `8_portrait` · "`stage =` 줄 바로 다음"을 못박음)과 "테스트" 절의 표 | `data/commissions/story/rite_lamberto.tres`, `tests/counter_art_tests.gd` · `ambient_motion_tests.gd`(붙였을 때) · `client_shots.gd` · `run_client_shots.ps1` | 의뢰 diff 세 줄, 1행을 메인이 `load_steps=11 format=3`으로 Grep, `8_portrait`가 파일 안에 둘. 테스트 diff가 표 · 주석 · 찍기 줄뿐. `run_client_shots.ps1` ASCII · BOM 없음. `scripts/` · `data/opponents/` · `data/days/` · `data/tales/` · `data/story/` · `data/day_schedule.tres` · `tests/golden/` · `docs/style/tools/partsclient.ps1` diff 0 |
| 10 | **V1 → `.import` 봄 → V2(S5) → V3 `-Full` → C2 커밋**("확인" 절). V3 뒤에 트리를 고치면 V3를 다시 | — | "확인" 절의 기대 요약. C2 트리 = V3가 OK를 낸 트리 |
| 11 | **문서 → C3 커밋 → 멈춤**("커밋" 절 C3). 다음 곁 계획은 사용자가 고른다(119b — 몫 4 − 쓴 장 · 114b2 · 109b4 · G06b · 판 109b2의 답이 부르면 109b2b) | 문서 | 10장 형식의 보고. `check027.ps1`의 못 찾은 수가 C1 때와 같다. `git status` 깨끗 |

## 확인(결정 8297)

명령은 모두 `C:\godot\bravi-arttools`에서, 매 명령 앞에 `$env:BRAVI_CHECK_FG_SEC='480'`, check.ps1은 전경(PowerShell timeout 600000)이고 요약만 읽는다.

- **V1**(작업 9 뒤): `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\check.ps1 -Turn arttools -Budget 300` → 기대: `import: OK`, 고른 테스트 ALL PASS(`counter_art_tests`(T77 · T167 · T176) · `stage6_tests`(T198 ⑨) · `ambient_motion_tests`(T866 · T875) · 의뢰 폴더를 읽는 테스트 — 수는 그 실행의 고름 줄 그대로), 걷기 골든 SAME, UI SAME, `CHECK: OK`. `PARTIAL`이면 같은 명령을 다시. 끝나면 `git status`로 새 `.import`(그림 · 감은 눈 장)를 보고 `uid=` · `mipmaps/generate=false`를 Grep(`cataldo.png.import`와 같은 꼴).
- **V2 = 판 S5**(verifier): 메인이 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi\tests\wait_turn.ps1 -Name arttools -MaxWaitSec 0`을 백그라운드로 걸어 "TURN"을 받고 이름을 넘긴다. verifier는 `powershell -ExecutionPolicy Bypass -File C:\godot\bravi-arttools\tests\run_client_shots.ps1 -Shots %TEMP%\bravi-109b2\shots`를 한 번 돌려 `RESULT:` 줄과 `portrait,` 줄 수만 본다. 끝나면(실패해도) `-Release`. `sleep` 폴링 없음. `RESULT:`가 실패면 C2 전에 고친다(찍기 표 · 데이터 안). 창을 못 띄우면 막지 않고 BACKLOG 109b2-n에 116b-6과 함께.
- **V3**(C2 직전, `.import`가 든 트리): `… check.ps1 -Turn arttools -Full -Budget 300`을 OK까지(PARTIAL이면 다시) → 기대: 테스트 ALL PASS(수는 k1-75627a0와 같음 — 새 ID 0) · 스모크 · 카운터 · 걷기 골든 SAME · 상대 · 패턴 · UI SAME · `CHECK: OK`. C3는 문서만이라 더 돌리지 않는다.
- 다르면: 테스트 FAIL은 `fail:` 줄과 `logs:`의 걸음 로그로 좁혀 그림 · 데이터 · 테스트 표 안에서 고친다. 골든 · UI가 다르면 멈춘다.

## 멈춤 조건(메인이 대신 받지 않고 사용자에게 선택창으로 묻는다)

1. **상한 2장을 넘겨야 함** — 메인은 셋째 장을 돌리지 않는다. 물음: 119b 몫에서 한 장 더 / 걸린 줄을 적고 둘째 장(또는 첫 장)을 받음 / 그림 없이 둠(`NO_PORTRAIT` 그대로 — 그때 작업 7~10은 건너뛰고 C3만, C1의 바이블 4절 구절은 C3에서 되돌린다).
2. **자 · 눈 판정을 못 넘는 장** — 8289 · 8290 · 8292의 굳은 줄이 0장 손질의 사다리 뒤에도 걸리거나, 블라인드가 든 것을 무기로 읽거나, 뜻을 알려 준 물음이 "다른 사람"이라 할 때. 둘째 장까지 걸리면 1번의 물음으로. 메인이 넘김으로 받지 않는다(넘기는 것은 INFO 줄뿐).
3. **생성 도구의 거름에 막힘** — 같은 프롬프트로 `-Try 2` 한 번(장으로 안 셈), 또 막히면 멈춤.
4. **판 K의 R-a에서 자를 고쳐도 결투 그림 그대로가 걸림** — 자가 그 사람을 못 재는 것이라 생성 전에 멈춘다.
5. **check.ps1이 백그라운드로 넘어가 꺼짐** — 백그라운드로 다시 걸지 않고 전경 명령을 그대로 다시 돌린다. 메모리 부족으로 거듭 꺼지면 멈춰 보고한다.
6. 골든 · UI 장이 달라짐(V1 · V3).

## 커밋

- C0p2 — 이 계획 v2(메인, 작업 1′ 뒤).
- C1 — `docs/style/samples/109b2-client-lamberto.html` · `docs/style/prompts/109b2-lamberto.txt` · `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`. 생성 0 · Godot 0.
- C1b — `docs/style/prompts/109b2-lamberto-2.txt`(쓸 때만, G2 호출 전).
- C2 — `assets/art/clients/lamberto.png` · `blink/lamberto.png`(붙였을 때) · `.import` · `docs/style/basis/client-lamberto.png` · `basis/README.md` · 덮개 · `assets/MANIFEST.md` · `docs/style/GENERATION.md` · `rite_lamberto.tres` · 테스트 넷. V3(`-Full`) OK 트리.
- C3 — 문서:
  - `docs/DECISIONS.md` 끝 "계획 109b2" 절 8285~8302(+ 덧줄 · 8303부터 실행 줄 — 쓴 장 · 손질(칠 옮김 · k′) · Fh · 지팡이 값 · 깜빡임 · V1 · V3 요약 · 119b 몫 · 다음 빈 결정).
  - 보고서 `docs/reports/109b2-lamberto-client-portrait.md`(4번에 메인이 대신 고른 것과 판 109b2의 물음).
  - `docs/rules/commissions.md` 16행 — 표 칸 끝(마지막 ` |` 앞)에 " 계획 109b2가 람베르토(결투 그림을 기준으로 생성)를 더해 그림 마흔 — `NO_PORTRAIT`는 비었다." 한 문장(덧붙임만).
  - `docs/HANDOFF_BOARDS.md` — 판 109b2(물음 넷 · 기본값 · HTML 경로). 판 109b2-S0의 답(8300 · 8301)도 그 절에 닫음으로.
  - `docs/BACKLOG.md` — 109b-10을 취소선 + "닫음: 109b2", G02-1에 8302의 덧붙임, **119b의 몫 줄**("의뢰인 몫 4 → 4 − n, 109b2가 n장 당김"), 새 줄 `109b2-n`(INFO 줄 · 깜빡임 없음이면 그 까닭 · V2를 못 돌렸으면 116b-6과 함께 · 합칠 때 달 것).
  - `docs/PROGRESS.md` 끝, 이 곁 세션 폴더의 `docs/HANDOFF.md` 그림 곁 문단("109b2 끝 · 가지 `art-109b2` 끝 커밋 · 쓴 장 n · 119b 몫 4 − n · 합칠 수 있음 · 판 109b2 열림").
  - `CLAUDE.md` · 로드맵 097 · `act2-faces.md` · `docs/story/`는 고치지 않는다.

## 합치는 쪽에 알릴 것(뼈대 — C3의 HANDOFF 문단과 BACKLOG `109b2-n`에 옮긴다)

- **이 가지가 담는 것**: `art-109b2` = `art-116b`(ff7f0a2 — `art-114b`까지의 곁 계획 전부 + 뼈대 `story-116` ff4034f) + 이 계획의 C0p~C3.
- **겹칠 수 있는 파일** — 메인이 C3 전에 `git -C C:\godot\bravi-096e2 branch --list "story-1*"`로 뼈대의 지금 가지를 보고(읽기만), `git -C C:\godot\bravi-arttools diff --stat ff4034f <뼈대의 지금 가지> -- data/commissions/story/rite_lamberto.tres tests/counter_art_tests.gd tests/ambient_motion_tests.gd tests/client_shots.gd tests/run_client_shots.ps1 assets/MANIFEST.md docs/style/STYLE_SPEC.md docs/STYLE_BIBLE.md docs/style/GENERATION.md docs/style/basis/README.md docs/rules/commissions.md`의 결과를 HANDOFF 문단에 한 줄로.
  - `rite_lamberto.tres`: 그림 줄 셋. 뼈대가 이 파일에 ext_resource를 더했으면 `load_steps`를 ext + sub + 1로 다시 세고 id가 겹치지 않게(이 계획은 `8_portrait`). 글 줄은 3방향.
  - `tests/counter_art_tests.gd`: `PORTRAITS`(덧붙임), **`NO_PORTRAIT`는 합친 나무에서 다시 셈**(이 가지는 `[]` — 뼈대가 117 · 118 · 119에서 그림 없이 더한 의뢰는 남긴다), 68 · 71 · 75행 주석은 낱말 단위 3방향, `NEW_THREE`(덧붙임). 줄 번호가 아니라 상수 이름으로.
  - `BLINK_BOXES`(덧붙임), 찍기 수(합친 나무에서 다시 셈).
  - 그림 · 기록 · 명세 · 바이블 · GENERATION · `basis/README.md` · `commissions.md` 16행 — 덧붙임끼리는 두 쪽을 다 남긴다.
- **119b의 몫**: 의뢰인 몫 16 가운데 119b에 남은 것이 4 − n(이 계획이 n장 당김). 뼈대가 119b를 열 때 이 수를 쓴다.
- **합칠 때 달 것**(이 계획은 0줄): `CLAUDE.md` 9장의 109b2 끝 표시, 로드맵 097 377행의 "곁 109b2" 끝 표시, `act2-faces.md` lamberto 줄(BACKLOG 109b-11과 함께), `docs/story/characters.md` 615행의 "그림은 곁 109b를 합칠 때까지 색 도형, 3015" — 노트의 주인(뼈대)이 고친다.
- **글**: 람베르토를 글로 그릴 때 카운터의 그는 맨머리(흰 머리 테) · 짧은 흰 수염 · 바랜 자두빛 입회인 외투 · 칼 없이 짙은 나무 지팡이를 쥔 노인이다.

## 위험

- **R1 생성이 몸을 곧게 펴고 깃을 키운다**(109b): → 프롬프트의 `Change from …` 항목과 `Subject:`에 솟은 어깨 · 목 없음 · 작고 낮은 깃, 8292 ⑤ ⑥, 다시 그리기 문장.
- **R2 지팡이가 칼(칼끝을 아래로 쥔) · 몽둥이로 읽힌다**: → 금속 0 · 바닥으로 이어짐 · 같은 굵기가 주먹 위로 이어짐 · 홈 줄, 블라인드의 굳은 줄, 다시 그리기 문장.
- **R3 쥔 주먹이 카운터 윗선 아래로**(116b 카탈도 두 번): → 스케치에서 주먹 520 · 프롬프트 "lower chest · above the bottom fifth", 8290 ≤ 590 굳음.
- **R4 Fh가 창 밖**: → 스케치 Fh 180(창 가운데), 배율 손질 k′(8290 ③), 다시 그리기 문장.
- **R5 지팡이 굵기의 창이 좁다**(0.254~0.296 Fh — Fh 180에서 7.6px): → 프롬프트 "a little less than half as thick as his fist is tall", 스케치 0.278 Fh. 걸리면 다시 그리기(굵기는 0장 손질로 바꾸지 않는다).
- **R6 다른 사람으로 그린다**(G02 v1): → in-2 결투 그림 + `Change from …`의 "Keep everything else the same", 8292 · 8293. 두 장 다 걸리면 멈춤 조건 1 · 2.
- **R7 `blade`(shoulder blades)가 칼을 부른다**: → 예외 하나만, 칼 없음 자(8292 ⑧) · 블라인드. 칼이 나오면 다시 그리기에서 그 구절을 `his shoulders are hunched up`으로 바꾼다.
- **R8 베네데토와 섞인다**: → 짧고 짙은 지팡이 · 윗끝 어깨선 아래 · 맨머리 · 자두빛, `--bn-coat` · `--sc-knob` 부류 0, 짝 줄 첫째.
- **R9 깜빡임이 흰 수염 · 머리 테와 겹친다**: → 덮개 둘의 길, 두 번 걸리면 없음.
- **R10 `NO_PORTRAIT`가 비어 T77의 "그림 없으면 도형" 갈래를 데이터가 덮지 않는다**: → 전에도 비었던 적이 있다. 테스트를 더하지 않는다(BACKLOG에 INFO 한 줄).
- **R11 뼈대와 겹친다**: 위 "합치는 쪽에 알릴 것".

## 되돌리기

- 쉽다. 8285의 되돌리기. 원본 · 프롬프트는 남겨도 된다(다시 그리기의 바탕).
- `partsclient.ps1` 고침은 작업 폴더의 패치로 다시 댈 수 있다(8302).

## 사용자 결정 필요

- **막는 물음 없음**(사용자 답 둘을 받음 — 8300 · 8301). 생성 전에 메인이 장 수를 한 줄로 알린다(8287).
- **판 109b2(막지 않음 — 답이 없으면 이대로)**: ① 지팡이의 꼴 ② 같은 사람으로 보이는가 ③ 표정 "지켜봄" ④ 그 밖. 색 · 칠은 0장 덧계획 109b2b, 꼴 · 얼굴 · 몸은 남은 몫(119b의 것) 안에서 사용자가 장 수를 정한다.
- 멈춤 조건에 걸리면 그때 선택창으로 묻는다(위 절).
- 단계: 9장의 단계를 넘지 않는다(진행 중 ① 2막 로드맵의 곁 계획).

## 검토 대응 기록

- v1.1 T1(`Fit` 죽은 길) · T2(주먹 줄) — v1.1에서 반영, v2에서 그 길(파츠 합성)을 닫아 해당 없음. T2의 "주먹이 앞" 판정 꼴은 손 층 마스크 대신 주먹 살 덩이로 옮겨 8289에 남김.
