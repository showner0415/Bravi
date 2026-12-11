# 계획 G03: 부두 무대 그림(BACKLOG 057-1)

- 버전: v1.1 (2026-12-12) — 검토 1회(tech REVISE T1 · T2, design 해당 없음)의 고침을 메인이 직접(결정 7110): T1 = 작업 2의 DryRun은 `-Try 9`로 돌리고 폴더를 지움 · 작업 4의 산출 이름을 run-codex의 실제 규칙으로 · 상한은 `images:` 줄의 장 수로 셈(7349), T2 = 작업 1의 굽기 명령(`-OutDir` · `-Shots` · 복사) · 7350 ⓓ의 `-Out` · 7350의 "잴 것마다 도구" 표와 임시 스크립트 하나(작업 0 ③과 S1이 같은 파일).
- 개발 단계: CLAUDE.md 9장 — 진행 중 ① 메인 스토리의 곁 세션(그림 곁 갈래 G, 결정 7300 · 7308, 메모 "뼈대 하나 + 곁 세션"). 단계를 넘지 않는다. 판정 · 규칙 · 일정 · 의뢰 0줄, 게임 코드(`scripts/`) 0줄.
- 작업 트리: `C:\godot\bravi-arttools`, 가지 `tools-art`(G02 끝 위). 차례표 이름 `arttools`. 그림 작업 폴더 `%TEMP%\bravi-G03\`(`BRAVI_STYLE_WORK`를 여기로 — 저장소 밖). 모든 경로는 이 트리 기준이다. 믿는 바탕 트리 `8df8755`.
- 번호: 결정 **7345~7356**(G 갈래 몫 7300~7399, G02가 7344까지 씀 — 작업 0 ②가 이 트리와 뼈대 트리에서 Grep 0을 본다). **새 테스트 ID 없음** — 있는 T72(`tests/stage_tests.gd`)에 무대 한 줄과 INFO 한 줄을 더한다.

## 근거

- 출발: 사용자 2026-12-12 선택창("G03으로 무엇을 할까요?" → "부두 무대 그림"). BACKLOG 357행 057-1 "부두 무대가 없다 — 항구 이야기 셋(분봉 · 완장 · 장화)이 안뜰 · 뒷골목 · 광장을 빌린다(결정 966)". 결정 966은 "부두 무대는 만들지 않는다"였고, 결정 190 · 바이블 215행은 "야외 셋만 쓴다" — 이 계획이 둘을 바꾼다(7345).
- 무대의 틀(고치지 않음): `scripts/duel/stage_data.gd` — `stage_name` · `texture` · `ambience`(비면 파일 이름이 환경음 자리, 다른 무대의 소리를 빌릴 때만 채움 — 6132). `data/stages/court.tres` 10줄이 꼴. 결투 씬은 의뢰의 `stage`, 없으면 `alley.tres`(`duel_scene.gd` 12행). 코드에 무대 이름 목록이 없다 — 새 무대는 `.tres` 하나와 그림 하나(원칙 5, 결정 294). **연습 화면 등 게임 안에 무대를 고르는 곳은 없다**(`scripts/`의 `stage` Grep — `ui/` 0). 그래서 부르는 의뢰가 생기기 전에는 찍기 도구로만 본다.
- 무대를 아는 테스트 · 도구(이 계획이 고치는 것과 안 고치는 것은 "작업" · "뼈대 세션에 넘길 것"):
  - `tests/stage_tests.gd` 9행 `STAGE_SIZES`(무대 셋, 1920×1080 — T72가 이 목록만 연다), 11~51행 `ASSIGNED`(의뢰 → 무대 표, **뼈대 몫**).
  - `tests/audio_tests.gd` 666~692행 T6133 — `data/stages/`의 모든 `.tres`를 열고 `ambience`가 비면 파일 이름이 `SoundKeys.AMBIENCE_PLACES`(counter · alley · court · piazza, `sound_keys.gd` 39행) 밖이면 INFO만, 채우면 그 안이어야 한다.
  - `tests/opponent_shots.gd` 44행 `STAGE_NAMES = ["alley", "court", "piazza"]`(`--stages`: 무대마다 일곱 장, 결정 300), `tests/run_opponent_shots.ps1` 54 · 58행(기대 장 수 21, `-Opponent`면 수를 읽어 옴).
  - `tests/pattern_shots.gd` 58~71행 — `-Stage <이름>`은 `data/stages/<이름>.tres`를 그대로 열어 `dock`도 고칠 것 없이 된다.
  - `tests/feel_shots.gd` 506~514행 `_darkest_stage()` — 세 이름만 견준다(H03의 불꽃이 가장 어두운 무대에서 보이는지).
  - `tests/impact.psd1` 39행 `stages` 규칙: `data/stages/*` · `assets/art/stages/*` → 걸음 `opponent` · UI `duel-`. `feel_shots.*`는 Ignore(11행), `opponent_shots.*` · `run_opponent_shots.ps1`은 `run-opponent`(43행 → 걸음 `opponent`), `tests/stage_tests.gd`는 제 파일로 골라진다. 모르는 경로가 없다 — 전부로 넓어지지 않는다.
- 앞선 무대의 길: 계획 031(결정 294~300 — 무대는 데이터, 판정에 안 씀, `--stages` 찍기), 031b(결정 338 · 339 — 게임 그림은 1920×1080, `docs/style/tools/upstage.ps1 -Amount 1.0`으로 키우고 경계를 세움, 344 — 되줄여 견줌 평균 ≤ 2.0 · 99번째 ≤ 20, 조용한 구역 L 옛 값 0.043 · 0.057 · 0.050). MANIFEST 28~30행: 기준 그림 1536×1024 → 16:9 상자(안뜰 · 광장은 위아래 회색 띠 약 78화소를 빼고 x 6~1529 · y 83~939) → `upstage.ps1`.
- 그리는 길(바이블 13.3 "무대" 줄, 명세 665~674 · 774~786행): 넣는 그림 = 섞은 SVG 무대를 구운 것(`samples/022-mix.html`의 `stageCourt` 등 → `inStage()`가 1536×1024 바탕 위에 `translate(0,80) scale(1.2)`), 본보기 `prompts/024-S1a-stage-court.txt`, 블록 차례 `Task:` → `Image:` → `Subject:` → `Composition:` → `Style (` → `Colors:`, 바꾸는 줄은 `Subject:` · S-ST3 첫째 항목의 디테일 구절 · C-ST2의 가장자리 색 문장. 기존 셋은 모두 한 장에 통과했다(GENERATION 331 · 403 · 404행).
- 무대의 규칙(바이블 6절 206~216행): 가운데 짙은 톤 덩이만(조용한 구역 x 433~847 · y 62~683에 선 · 물건 없음), 밝은 양피지는 가장자리(x < 290 · x > 990)만, 빗금은 띠로만, 벽을 덮는 결 없음, 극장으로 읽히는 것(아치 · 커튼 · 구경꾼 · 난간 · 무대 조명 · 모이는 바닥선)과 사람 · 동물 없음.
- 무대의 굳은 확인(바이블 13.6): K1 선 색, K5 선 밀도(무대 굳음 — GENERATION 023 "기준 다시 맞추기"의 얼린 값), K7 판화 결 없음(눈), H5 신호 구역 0, H6 · H7 가운데 L 평균 ≤ 0.20 · 95번째 ≤ 0.30(`lum.ps1`), H11 조용한 구역 선 밀도 ≤ 0.01(`kmeasure.ps1`). 묻힘의 본: 결정 1045a · BACKLOG 058c-2(멧돼지 든 앞다리의 Y − 둘레 무대 Y, 문턱 0.09로 읽음 — 법정 0.036).
- 항구 판(데이터에서 읽음, 고치지 않음 — "뼈대 세션에 넘길 것"의 표): `variants/swarm_customs.tres`(안뜰) · `spice_armband.tres`(뒷골목) · `customs_boots.tres`(광장) 7행 `[ext_resource … path="res://data/stages/<곳>.tres" id="5_stage"]`, 사연에 "부두"가 있다. 상대는 앞 둘이 `opponent_08`(코르넬리아), 장화가 `opponent_03`(로렌초).

## 목표와 범위

**확인할 결과**:

1. `assets/art/stages/dock.png`(1920×1080)와 `data/stages/dock.tres`(`stage_name = "부두"`)가 선다. 다른 세 무대와 한 벌로 읽히고(같은 화풍 · 같은 해 질 녘 · 짙은 가운데), 한눈에 부두로 갈린다(물 · 먼 방파제 · 짐 · 기중기 · 창고).
2. 무대가 결투의 읽힘을 해치지 않는다 — 기존 세 무대의 자(굳은 확인 + 작업 0이 잰 띠) 안에 들고, 코르넬리아 · 로렌초 · 멧돼지를 부두에 세운 찍기에서 예비 동작 · 상태 색 · 조준 테두리가 광장에서처럼 읽힌다.
3. 부르는 의뢰가 없어도 선다: T72가 부두를 열고 크기를 보며 `INFO T72 어느 의뢰도 쓰지 않는 무대 dock.tres`를 낸다. 게임 화면은 바뀌지 않는다(check.ps1 OK, UI `duel-*` · 상대 찍기 SAME, 마지막 트리 `-Full` OK).
4. 다시 만드는 길이 저장소에 있다(스케치 견본 · 프롬프트 · 기준 그림 · MANIFEST · GENERATION의 상자와 인자). 뼈대 세션이 받아 갈 목록이 보고서와 HANDOFF G 문단에 있다.

**범위 밖**(뼈대 세션의 몫 — 이 계획은 건드리지 않는다): `data/commissions/**`(항구 판의 `stage` 칸), `tests/stage_tests.gd`의 `ASSIGNED`, `data/tales/` · `data/days/` · 장 · 플래그 · `tests/golden/` · 이야기 표 테스트 · 상대의 `tiers`, 시험 의뢰 `data/trials/`(규칙 갈래). 부두의 제 환경음 `amb_dock`(소리 — BACKLOG로만).

## 설계 결정

- **7345 부두는 넷째 야외 무대다.** 결정 190(야외 셋만)과 966(부두 무대는 만들지 않는다)을 이 줄이 바꾼다(사용자 2026-12-12 선택). 바이블 6절 215행 "야외 셋(뒷골목·안뜰·광장)만" → "야외 넷(뒷골목 · 안뜰 · 광장 · 부두)만"(C1). 실내 · 극장 금지는 그대로.
- **7346 그림의 길은 기존 무대 그대로**: 섞은 SVG 스케치(새 견본 `docs/style/samples/G03-dock.html` — `022-mix.html`의 CSS 변수 · `paperBg` · `hatchRect` · `shutter` · `stones`를 옮겨 쓴 한 장, 1280×720 좌표의 `stageDock()`과 1536×1024의 `in-stage` 굽기 자리) → `bake026.ps1 -Size 1536,1024`로 `docs/style/generated/in/G03-in-stage-dock.png`(로컬) → S-ST3 · C-ST2로 생성 1536×1024 → 16:9 상자(회색 띠를 빼고 가장 큰 가운데 상자 — 작업 4가 띠 행을 재어 정함) → `upstage.ps1 -Amount 1.0 -OutW 1920 -OutH 1080`. 새 도구 없음. 파츠 합성(7344)은 같은 사람의 새 그림 규칙이라 새 곳에는 해당 없음. `022-mix.html`은 고치지 않는다(견본 020~027은 고치지 않는 것 — 031).
- **7347 부두의 꼴**(스케치와 `Subject:`가 따른다 — 판 S0의 알림에서 사용자가 반대하면 생성 전에 고친다):
  - 왼쪽 가장자리: 쌓은 나무 상자 · 통 · 묶은 자루(향신료 · 분봉의 짐), 그 위로 키 큰 나무 짐 기중기(들보 · 밧줄 · 갈고리 — 갈고리는 x < 290). 오른쪽 가장자리: 회벽 창고 벽(밝은 양피지)과 큰 널문, 아래쪽에 돌 계선주와 감은 밧줄. 좌우는 거울 꼴이 아니다.
  - 가운데(조용한 구역): 위부터 밤하늘 띠 · 먼 낮은 방파제의 평평한 짙은 실루엣 · 평평한 물 · 돌 부두 바닥. 선 · 물결 · 반사 · 배 · 새 없음. 먼 배의 돛대 실루엣은 둔다면 조용한 구역 밖(1280 좌표 x > 870 또는 x < 410)에 평평한 덩이로만.
  - 넣지 않는 것: 사람 · 동물 · 갈매기, 난간(배 난간 포함), 불 켜진 등 · 창, 글자 · 표지, 아치, 가운데로 모이는 부두 모서리 선. 세관을 글자 · 문장으로 보이지 않는다(H4 · 극장 금지).
- **7348 새 색 없음**: 물은 하늘과 같은 `#3E4A55`(`--st-sky`, 물에 그림자 톤 하나까지 — S-ST3 넷째 항목 "색마다 평평한 그림자 톤 하나"), 먼 방파제 · 돛대 `#2E2A28`(`--st-sil`), 부두 바닥 `#4E4336`(`--st-ground`), 상자 · 통 · 문 `#4A3A2C`(`--st-wood`), 기중기 들보 `#7A5232`(`--wood`), 자루 `#A8895E`(`--parch-3`), 창고 벽 · 가장자리 돌 `#E9D8B4`. 명세 팔레트 표는 고치지 않는다. 바꾸는 줄(명세 "S-ST3에서 곳마다 바꾸는 구절"에 부두 줄로 더함 — C1, ASCII · 큰따옴표 없음):
  - S-ST3 첫째 항목 구절: `Add only a little detail on the things near the left and right edges, such as the planks and hoops of the crates and barrels, the tied necks of the sacks, the beam, rope and hook of the wooden cargo crane, the stone bollard with its coiled rope and the big plank door of the warehouse. The far harbor wall and the masts stay plain flat dark shapes. The water is one flat tone with no waves, no ripples and no reflections.`
  - C-ST2 문장: `Light walls and stone near the edges parchment E9D8B4, the crates, barrels and the door dark wood 4A3A2C, the crane beam wood brown 7A5232, the sacks A8895E, the far harbor wall and the masts very dark warm grey 2E2A28, the water the same muted dark blue grey as the sky 3E4A55.`
  - `Subject:`: `a stone quay in the harbor of a Renaissance-era Italian town at dusk. On the left stacked wooden crates, barrels and tied cloth sacks under a tall wooden cargo crane with a rope and a hook. On the right the plastered wall of a harbor warehouse with a big plank door, and a stone mooring bollard with a coiled rope near the bottom. Behind, the calm dark water of the harbor and, far away, a low harbor wall as one flat dark shape. Flagstones at the bottom. No people, no animals, no birds, no boats in the middle.` `Composition:`의 금지 항목 끝에 `, no lit lanterns or windows, no signs or letters`를 더한다(그 밖은 본보기 그대로).
- **7349 후보와 몫**: 같은 스케치 · 같은 프롬프트(`docs/style/prompts/G03-S1a-stage-dock.txt`)로 **두 장**(후보 a = `-Try 1`, b = `-Try 2`). 다시 그리기 **두 장까지**: 굳은 확인에 걸린 후보는 보이기 전에 한 번 다시 뽑고(바이블 13.6 끝줄), 판 S-P의 "다시"는 고른 장을 넣는 그림으로 명세 772행의 "무대를 고칠 때" 꼴 + `Change:` 한 줄(`G03-S1b-stage-dock.txt`, 그 호출 전에 C1b). **생성 상한 4장**(+ 스케치 굽기 1장은 생성 아님). 상한의 셈은 호출 수가 아니라 `run-codex.ps1` 출력의 `images:` 줄에 나온 장 수다(한 호출이 둘을 낼 수 있다 — run-codex 97~100행. 둘이 나오면 둘 다 센다). 넷을 쓰고도 못 넘으면 더 그리지 않고 몫을 묻는다. `gpt-6.2-sol` · `high`를 호출마다 명시(`run-codex.ps1`), 호출 전후 `git_same`과 설정 해시.
- **7350 굳은 확인 — 기존 무대의 자**(그림 준비 sonnet이 재어 `measure-S1<a|b>.txt`, 판정 줄만 메인에). 1280×720에 맞춘 장에서:
  - ⓐ 바이블 13.6의 무대 줄: K1, K5(무대 굳음), H5(신호 구역 0 — 기존 예외인 광장의 잰 값 **이하**가 문턱: 작업 0 ③이 이 계획의 1280 장으로 잰 광장 0.010%(96화소 — GENERATION의 옛 기록 0.006%는 다른 줄이기), 그러니 부두는 96화소 이하), H6 · H7, H11, K7(눈).
  - ⓑ 조용한 구역(x 433~847 · y 62~683)의 L 평균이 세 무대의 [최소 − 0.01, 최대 + 0.01] 안, 95번째가 세 무대 최대 + 0.02 이하(작업 0 ③이 잰 값. 옛 값 0.043 · 0.057 · 0.050이면 창 0.033~0.067). 까닭: 상대가 서는 바로 그 자리라, 이 띠 안이면 어떤 상대도 기존 무대 가운데 하나보다 더 묻히지 않는다(058c-2의 묻힘을 무대 쪽에서 묶음).
  - ⓒ 밝은 가장자리: x 290~990 · y 61~720 안에서 L ≥ 0.40인 화소의 비가 세 무대의 최대 + 0.5%p 이하(031 결과 3 — 큰 베기의 칼끝이 밝은 면에 닿지 않게).
  - ⓓ 16:9 상자의 맨 위 · 맨 아래 세 행에 회색 띠 색 1% 아래(031b 344의 띠 셈), `upstage.ps1 -Verify -Out <1920 장> -Old <cutstage로 자른 같은 상자>` 평균 ≤ 2.0 · 99번째 ≤ 20.
  - **잴 것마다 도구**(검토 T2): H5 · H6 · H7 · ⓑ = `lum.ps1 -Img -Rects`, H11 · K1 · K5 = `kmeasure.ps1`, ⓓ의 되줄여 견줌 = `cutstage.ps1` + `upstage.ps1 -Verify -Out -Old`, **ⓒ와 ⓓ의 띠 셈 = 작업 폴더의 임시 스크립트 하나**(`%TEMP%\bravi-G03\edge-band.ps1` — 저장소 밖, 저장소에는 새 도구 없음 7346). 창이 세 무대의 [최소, 최대]에 상대적이니 작업 0 ③(세 무대)과 판 S1(후보)은 **같은 그 파일**로 잰다(작업 0 ③의 sonnet이 쓰고, S1의 sonnet은 고치지 않고 부른다). 1280 장은 `kmeasure.ps1`의 고정 상자 (0,80,1536,864)가 아니라 작업 4가 띠 행을 재어 정한 16:9 상자에서 만든다.
  - 눈(새 sonnet, 판정 줄만): 부두로 읽힌다 · 세 무대와 한 벌 · 7347의 넣지 않는 것 0 · 극장으로 안 읽힌다 · 좌우 거울 아님.
- **7351 판 S-P(막는 판, 한 번)**: 후보 둘을 게임에 세워 본다 — 작업 5에서 후보를 차례로 `assets/art/stages/dock.png`에 두고(커밋 안 함) `run_opponent_shots.ps1 -Stages -Opponent res://data/opponents/opponent_08.tres`로 코르넬리아를 네 무대에 찍는다. `board-SP.html` 한 장: 후보마다 1280 장(조용한 구역 · x 290/990 · y 61 선을 겹친 작은 장 곁에), 코르넬리아의 `idle-far` · `big-hold-close` · `aim-hand-up` × 네 무대, 세 무대의 축소 한 줄, 굳은 확인 요약(ⓐ~ⓓ 값 · 넘김과 까닭), 눈 판정 한 줄, 메인 추천과 까닭, 한 줄 "부를 의뢰는 뼈대 세션이 바꾼다(분봉 · 완장 · 장화)". 물음(선택창): **a / b / 다시(까닭은 다음 글로)**. "다시"면 7349의 `Change:` 한 장 → S1 → 같은 꼴의 S-P2(한 번).
- **7352 환경음은 광장을 빌린다**(메인이 대신 고름 · 임시): `dock.tres`에 `ambience = &"piazza"`(6132의 빌리기 칸). 광장 환경음은 "트인 바람 · 가까운 분수의 물소리"(SOUND_BIBLE 751행)라 트인 물가에 가장 가깝고, 비워 두면 부두 결투만 환경음이 없다. T6133은 그대로 통과(빌린 자리가 `AMBIENCE_PLACES` 안). 되돌리기 한 줄 — 제 소리 `amb_dock`가 생기면 그 줄을 지운다(BACKLOG G03-1).
- **7353 테스트 · 도구 고침(곁 세션이 고쳐도 되는 것 — 무대 테스트 · 찍기 도구)**:
  - `tests/stage_tests.gd` 8~9행: 주석 `## 결정 338 · 7345: 넷 모두 1920×1080(1920 창에서 1:1).`, `STAGE_SIZES`에 `"dock.tres": Vector2i(1920, 1080)`. `t72_stages`에 `ASSIGNED`의 값에 없는 `STAGE_SIZES` 키마다 `print("  INFO T72 어느 의뢰도 쓰지 않는 무대 %s" % file)`(실패 아님 — 뼈대가 부르면 저절로 사라진다). `ASSIGNED` · T72 이름 글 · T73은 고치지 않는다.
  - `tests/opponent_shots.gd` 44행 `STAGE_NAMES`에 `"dock"`, 56행 주석 "결투 무대 넷 위의 상대 28장". `tests/run_opponent_shots.ps1` 54행 주석과 58행 `21` → `28`(ASCII 그대로).
  - `tests/feel_shots.gd` 509행 목록에 `"dock"`(부두가 가장 어두우면 H03 불꽃 찍기가 그것을 골라야 한다. Ignore 파일).
  - `tests/run_pattern_shots.ps1` 11행 주석은 고치지 않는다("data/stages/ stem"이라 이미 맞고, 고치면 걸음 `pattern`이 불필요하게 돈다).
- **7354 일 나눔**: 항구 판의 `stage` 칸 · `ASSIGNED` · 사연과 무대의 맞춤은 뼈대 세션이 한 계획에서(아래 "뼈대 세션에 넘길 것"). 이 계획은 후보 표만 만든다(결정 7308 · 7331과 같은 꼴).
- **7355 확인은 메인의 check.ps1과 찍기 두 묶음**("확인" 절). 찍기(작업 5 · 7)는 메인이 `wait_turn.ps1 -Name arttools`를 백그라운드로 걸어 TURN을 받은 뒤 그림 준비 sonnet이 `run_opponent_shots.ps1`을 한 번씩 부르고(출력은 파일), 끝나면(실패해도) `-Release`. playtester는 사용자가 청할 때만.
- **7356 넣는 기록**: 고른 원본 → `docs/style/basis/stage-dock.png` + `basis/README.md` 한 줄(stage-court 12 · 115행의 꼴), 게임 장의 SHA-256이 판 S-P에 실은 장과 같다(031b 343), MANIFEST 한 줄(30행의 꼴 — 상태 `generated`, 상자 · 인자 · 되줄여 견준 값 · "`.import`는 밉맵 끔" · "부르는 의뢰는 뼈대 세션이 바꾼다"), GENERATION "### 계획 G03" 절(몫 · 쓴 장 · 호출 표 · 판정 값 · 사용자 답 원문 · 버린 장).

## 판

작업 폴더 `%TEMP%\bravi-G03\`. 판 하나마다 새 sonnet(그림 준비), 재기 출력은 파일, 메인은 판정 줄만 받고 장을 Read하지 않는다. 눈 판정은 새 sonnet이 장 경로와 볼 것을 받아 판정 줄만.

| 판 | 무엇 | 굳은 확인 | 눈 / 사용자 |
|---|---|---|---|
| **S0** 스케치(0장) | 구운 `in-stage-dock` 1장, 그것을 1280에 맞춘 장과 세 무대의 섞은 SVG(`022-mix.html?stage=…`의 `in-stage` 굽기)를 한 줄로, 조용한 구역 · x 290/990 · y 61 선을 겹친 장 | 조용한 구역 안 선 색 화소 0 · 쓴 톤이 7348의 hex뿐(±6) · 밝은 양피지가 x < 290 · x > 990에만 · ⓑ의 L 창 | 눈: 부두로 읽힌다 · 거울 아님 · 7347의 넣지 않는 것 0. 메인이 줄 한 장을 `start`로 띄워 알림(반대하면 생성 전에 멈추고 고친다) |
| **S1a · S1b**(후보마다) | 원본 · 16:9 상자 · 1920 장 · 1280 장, 세 무대 한 줄 | 7350 ⓐ~ⓓ | 7350 눈 |
| **S-P**(막는 판 — 7351) | `board-SP.html` | — | 사용자: a / b / 다시 |
| **S-P2**(있을 때만) | 고친 장과 고르던 장 나란히, S-P의 꼴 | 7350 | 사용자: 넣는다 / 다시(몫을 물음) |
| **V-stage**(넣은 뒤) | 로렌초 · 멧돼지의 `--stages` 28장씩에서 부두 줄과 광장 줄 | — | 눈(새 sonnet): 예비 동작 · 상태 색 · 조준 테두리 · 무너짐이 부두에서 광장만큼 읽힌다, 멧돼지의 먹빛 몸이 바닥 · 물에 묻히지 않는다(광장보다 나쁘면 걸림) |

## 작업 목록

차례대로 한다. 편집은 작게 나눠 커밋 묶음에 모은다. 저장소 안의 그림 · 문서 고침은 메인 또는 그림 준비 sonnet, 테스트 · 도구 · 데이터 고침(작업 5a)은 구현자(Sonnet — Edit · Write만, 고친 뒤 다시 Read하지 않음, 범위 밖은 보고만).

| # | 작업 | 대상 | 완료 확인 |
|---|---|---|---|
| 0 | **사전 읽기**(고치지 않음). ① 가지 `tools-art`, `git status` 깨끗. ② 이 트리와 `C:\godot\bravi-096e2`에서 `- 734[5-9]\|- 735[0-6]` · `dock` · `G03-` · `stage-dock` Grep 0(뼈대 트리에 부두 무대가 이미 있으면 멈추고 보고). ③ (sonnet, 출력은 `measure-base.txt`) 세 게임 무대를 1280×720으로 줄여 7350의 도구 표대로(ⓒ · 띠는 임시 스크립트 `edge-band.ps1`을 여기서 쓴다) 7350 ⓑ · ⓒ의 값, K1 선 색, H11, 맨 위 · 아래 세 행의 띠 색 — 옛 값(0.043 · 0.057 · 0.050)과 ±0.005로 같은지. 띠의 창을 숫자로 적는다. ④ `~/.codex/config.toml` SHA-256. ⑤ `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -DryRun` → `check:` 줄의 바탕과 고름 | `%TEMP%\bravi-G03\task0.md` | 다섯 답이 기록에 있다. ③이 옛 값과 다르면 7350의 창을 잰 값으로 적고 이 계획의 그 줄을 고친다 |
| 1 | **스케치 견본과 판 S0**(0장, sonnet). `docs/style/samples/G03-dock.html`(7346 · 7347 · 7348), `bake026.ps1 -Page G03-dock.html -Size 1536,1024 -OutDir G03 -Shots in-stage`(견본의 굽기 id와 같게 — `-Shots`가 없으면 아무것도 굽지 않는다)로 굽고 `%TEMP%\bravi-G03\G03\in-stage.png` → `docs/style/generated/in/G03-in-stage-dock.png` 복사(022의 길), 1280 장. 세 무대의 섞은 SVG 굽기를 곁에(같은 꼴 — `-Page 022-mix.html -OutDir G03 -Shots "in-stage+stage=court"` 등, `?stage=`는 `+key=value`) | 견본 한 파일, 로컬 장 · `board-S0.png` · `measure-S0.txt` | 판 S0의 굳은 확인 · 눈 판정을 넘는다(몫을 쓰기 전에 닫는다 — 0장이라 몇 번이든 고친다) |
| 2 | **명세 · 바이블 · 프롬프트**. 명세 774~786행 절에 부두 구절 · 색 문장(7348), 바이블 6절 215행(7345)과 206행 "무대 셋" → "넷(부두는 계획 G03)". 프롬프트 `docs/style/prompts/G03-S1a-stage-dock.txt` = `024-S1a-stage-court.txt`에서 `Subject:` · 디테일 구절 · 색 문장 · 금지 항목 끝만 바꾼 것 | `docs/style/STYLE_SPEC.md` · `docs/STYLE_BIBLE.md`(Grep으로 자리, 그 범위만), 프롬프트 | 본보기와의 줄 diff가 바꾸는 네 곳뿐. ASCII · 큰따옴표 0(Grep `[^\x00-\x7F]` · `"`). F11 세 구절. `check027.ps1` 못 찾은 수 0. `run-codex.ps1 -Plan G03 -G S1a -Name stage-dock -Images <in> -Try 9 -DryRun`의 명령에 `gpt-6.2-sol` · `high` · `read-only` · `--image` 하나. DryRun 뒤 `%TEMP%\bravi-G03\codex\S1a-stage-dock-9`를 지운다(DryRun도 작업 폴더를 만들고, 있는 폴더는 `work dir exists`로 멈춘다 — 그래서 생성에 쓰는 `-Try 1~4`로는 DryRun하지 않는다) |
| 3 | **C1 커밋**(1 · 2의 파일, 생성 0 · Godot 0) | — | `git status` 깨끗 |
| 4 | **알림 → 생성 2장 → 판 S1**. 첫 호출 전에 사용자에게 "생성 2장(후보 a · b), 상한 4, `gpt-6.2-sol` · `high`, 스케치 1장은 로컬 굽기"를 알리고 판 S0의 줄 한 장을 `start`로 띄운다. a(`-Try 1`) → b(`-Try 2`). 장마다 sonnet: 띠 행을 재어 16:9 상자 → `cutstage.ps1`(견줌 장) · `upstage.ps1 -Amount 1.0`(1920 장) → 1280 장 → 7350 ⓐ~ⓓ → `measure-S1<a\|b>.txt`, 새 sonnet 눈 판정. 걸리면 그 후보만 한 번 다시(`-Try 3 · 4`, 같은 프롬프트) | 로컬 `docs/style/generated/G03-S1a-stage-dock.png`(`-Try 1`) · `…-t2.png` · `-t3` · `-t4`(run-codex 99~100행의 이름 규칙, 한 호출이 여럿을 내면 `-1` · `-2`가 붙는다), 작업 폴더의 상자 · 1920 장 · `measure-S1*.txt` · `gen-log.md` | 판정 줄. 호출마다 `git_same` 참 · 설정 해시 같음 · 쓴 장 ≤ 4 |
| 5a | **시험 파일(구현자)** — 7353의 고침 넷 + `data/stages/dock.tres`(court.tres의 꼴 + `ambience = &"piazza"`, `stage_name = "부두"`). 커밋하지 않는다 | `tests/stage_tests.gd` · `opponent_shots.gd` · `run_opponent_shots.ps1` · `feel_shots.gd` · `data/stages/dock.tres` | `git diff`가 7353의 줄뿐. 탭 들여쓰기, `.ps1` ASCII. `ASSIGNED` 줄 diff 0 |
| 5b | **판 S-P**(7351). TURN → sonnet: 후보 a의 1920 장을 `assets/art/stages/dock.png`에 두고 `run_opponent_shots.ps1 -Stages -Opponent res://data/opponents/opponent_08.tres -Shots %TEMP%\bravi-G03\shots-a` → b로 바꿔 `shots-b` → `-Release`. 새 sonnet이 `board-SP.html`, 메인이 `start`로 띄워 선택창. "다시"면 7349(C1b 프롬프트 덧커밋 → 생성 1 → S1 → S-P2) | `board-SP.html`, `answer-SP.md` | 두 실행이 `RESULT: OK`. 고른 장과 그 SHA-256이 `answer-SP.md`에 있다 |
| 6 | **넣기**. 고른 1920 장 → `assets/art/stages/dock.png`(해시가 `answer-SP.md`와 같다), 원본 → `docs/style/basis/stage-dock.png`, `basis/README.md` 한 줄, MANIFEST 한 줄, GENERATION "### 계획 G03"(7356) | 위 파일 | 해시 대조. 세 무대 · 세 `.tres`의 해시가 작업 0과 같다 |
| 7 | **V-stage 찍기**(TURN → sonnet → `-Release`): `run_opponent_shots.ps1 -Stages -Opponent res://data/opponents/opponent_03.tres -Shots …\v-lorenzo`, 같은 꼴로 `opponent_09`. 새 sonnet 눈 판정(판 V-stage). 멧돼지가 `--stages`에서 서지 않으면 `run_pattern_shots.ps1 -Only opponent_09 -Stage dock` · `-Stage piazza`로 대신 | `v-*` 폴더, 판정 줄 | 두 실행 `RESULT: OK`, 눈 판정이 광장보다 나쁘지 않다. 걸리면 넣기 전 후보로 돌아가 S-P의 다른 장 또는 `Change:` 한 장(몫 안) |
| 8 | **V1 → `.import` 봄 → V2 `-Full` → C2 커밋**("확인" 절) | — | 기대 요약. C2 트리가 V2 OK 트리와 같다 |
| 9 | **문서 → C3 커밋 → 멈춤**. "커밋"의 C3. 번호가 바뀌니 HANDOFF 커밋 뒤 멈추고 `/clear`를 청한다 | 문서 | `check027.ps1` 못 찾은 수 0, 10장 형식 보고, `git status` 깨끗 |

## 확인

명령은 모두 `C:\godot\bravi-arttools`에서, 전경(timeout 600000), 요약만 읽는다. `PARTIAL`이면 같은 명령을 다시.

- **작업 0 ⑤**: `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -DryRun` → Godot 0, `select: nothing to run (docs / ignored paths only)`, 바탕 `8df8755`(또는 그 뒤 믿는 트리)을 적는다. C1 뒤에도 한 번(견본 · 명세 · 바이블 · 프롬프트는 `docs/*` Ignore라 같은 줄).
- **V1**(작업 7 뒤): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Budget 450` → 기대 요약: `import: OK`, 고른 테스트(`stage_tests` · `audio_tests` 등 — `stages` 규칙 · 역색인 · 제 파일이 고른 것, 수는 고름 줄 그대로) ALL PASS, 로그에 `INFO T72 어느 의뢰도 쓰지 않는 무대 dock.tres`가 있고 `INFO T6133 환경음 없는 무대 dock`이 없다, 걸음 `opponent` SAME(기본 57장은 무대를 깔지 않는다), UI `duel-*` SAME(부르는 의뢰가 없다), `tool-diff:` 줄이 있으면 그 까닭, 마지막 줄 `CHECK: OK`. 끝나면 새 `assets/art/stages/dock.png.import`에서 `uid=` · `mipmaps/generate=false` · `compress/mode=0`을 Grep(`court.png.import` 5 · 18 · 26행과 같은 꼴).
- **V2**(C2 직전, `.import`가 든 마지막 트리): `powershell -ExecutionPolicy Bypass -File tests\check.ps1 -Turn arttools -Full -Budget 450`을 OK까지 → 빠른 층 + 통계 층 ALL PASS(수는 바탕의 `-Full` 줄과 같다), 걸음 · 골든 SAME, UI SAME, `CHECK: OK`. 이 트리로 C2. C3는 문서만이라 더 돌리지 않는다.
- 다르면: T72 FAIL(크기)은 1920 장의 크기를 고쳐 작업 6부터. T6133 FAIL은 `ambience` 줄. 골든 · UI DIFF나 다른 테스트 FAIL은 무대 파일 하나가 낼 수 없는 결과다 — 멈추고 `fail:` 줄 · `logs:`를 보고에 적는다(바탕이 다른 세션의 변경을 품었는지부터).
- 돌리지 않는 것: verifier · playtester(사용자가 청할 때만) · 봇 단계 · 의뢰인 찍기.

## 커밋

- C0 — 이 계획(메인).
- C1 — `docs/style/samples/G03-dock.html` · 명세 · 바이블 6절 · `prompts/G03-S1a-stage-dock.txt`(생성 0 · Godot 0).
- C1b — (쓸 때만, 그 호출 전에) `prompts/G03-S1b-stage-dock.txt`.
- C2 — `assets/art/stages/dock.png` · `.import`, `data/stages/dock.tres`, `docs/style/basis/stage-dock.png` · `basis/README.md`, `assets/MANIFEST.md`, `docs/style/GENERATION.md`, `tests/stage_tests.gd` · `opponent_shots.gd` · `run_opponent_shots.ps1` · `feel_shots.gd`. V2(`-Full`) OK 트리.
- C3 — `docs/DECISIONS.md` 7345~7356(+ 실행 줄 — 쓴 장 · 상자 · ⓑ · ⓒ 값 · 되줄여 견준 값 · V1 · V2 요약), 바이블 2절 기준 이미지 표에 `stage-dock.png` 한 줄 · 74행 손질 줄 · 399행 무대 선 색에 부두 값, 명세 250행 같은 줄, 보고서 `docs/reports/G03-dock-stage.md`, `docs/BACKLOG.md` 057-1 줄 끝에 "그림 섰음(G03, `data/stages/dock.tres`) — 남은 것은 뼈대 세션의 항구 판 `stage` 칸 · `ASSIGNED`"(닫는 것은 뼈대 세션) + 새 줄 G03-1(부두 제 환경음 `amb_dock` — 소리 갈래가 열릴 때, 그 전까지 광장을 빌림), `docs/PROGRESS.md` 끝, `docs/HANDOFF.md` G 문단(G03 끝 · 넘길 목록 · 다음 G 번호 또는 "할 것 없음") — 번호가 바뀌니 `/clear`를 청한다.

## 위험

- **R1 가운데에 물결 · 반사 · 배 · 새가 생긴다**: → `Subject:` · 디테일 구절 · 금지 항목에 세 번, H11 · 눈. 걸리면 그 후보 한 번 다시.
- **R2 부두로 안 읽힌다**(광장의 변주로 보임): 표지가 위아래 80화소에 잘리면 사라진다 → 스케치에서 기중기 · 상자 · 계선주를 가운데 띠(1536 기준 y 80~944)에 두고, 판 S0 · S1의 눈 줄 "부두로 읽힌다". 사용자가 S0 알림에서 반대하면 생성 전에 고친다.
- **R3 물 · 하늘이 파랗게 뜬다**(신호 구역 · 밝음): → 7348의 hex, C-ST2의 피할 색, H5 · ⓑ.
- **R4 짙은 상대가 묻힌다**: ⓑ의 창이 무대 쪽을 묶고, V-stage에서 멧돼지를 광장과 나란히 본다. 묻힘의 숫자(058c-2의 자)는 부두에 멧돼지를 세우는 의뢰가 생길 때로 넘긴다(BACKLOG 058c-2에 한 마디).
- **R5 시험 파일이 생성 호출과 겹친다**(작업 5 뒤 "다시"): `run-codex.ps1`은 호출 전후의 `git status --short` · `diff --stat`이 같은지(`git_same`)를 본다 — 시험 파일이 있어도 호출 동안 손대지 않으면 참이다. 호출 중에는 Godot · 찍기를 돌리지 않는다.
- **R6 다른 세션과 겹친다**: 공용 파일(MANIFEST · GENERATION · 명세 · 바이블 · `basis/README.md` · DECISIONS · BACKLOG · PROGRESS · HANDOFF)은 끝에 더하는 줄. `tests/stage_tests.gd`는 뼈대가 `ASSIGNED`(11~51행)를 고칠 파일이라 이 계획은 8~9행과 `t72_stages`의 덧줄만 — 다른 덩이라 합칠 때 줄 순서만 본다. 작업 0 ②가 뼈대 트리의 부두 흔적을 먼저 본다.
- **R7 1920으로 키운 장이 거칠다**: 031b의 R2와 같다 → ⓓ의 되줄여 견줌, 판 S-P의 1280 장. 걸리면 `-Amount 0`("순함")으로 한 번(0장).

## 뼈대 세션에 넘길 것(곁 세션은 고치지 않는다 — 7354)

공용에 합친 뒤 뼈대 세션(`C:\godot\bravi-096e2`)이 한 계획 안에서 한다. 줄 번호는 이 트리의 값이니 그 트리에서 Grep으로 다시 본다.

| 의뢰 | 지금 무대 | 사연의 곳 | 제안 |
|---|---|---|---|
| `variants/swarm_customs.tres`(분봉, 코르넬리아) | 안뜰 | "부두에 쌓인 짐 위에 내려앉았습니다" | **부두로** — 7행 path `court.tres` → `dock.tres`(id `5_stage` 그대로) |
| `variants/spice_armband.tres`(완장, 코르넬리아) | 뒷골목 | "후추가 부두에 쏟아졌습니다" | **부두로** — 7행 `alley.tres` → `dock.tres` |
| `variants/customs_boots.tres`(장화, 로렌초) | 광장 | "굽 높은 장화로 부두를 드나드는데" | **부두로** — 7행 `piazza.tres` → `dock.tres` |
| `chains/lace_1.tres`(로렌초 의뢰, 코르넬리아) | 안뜰 | 세관 게시판 · 장화 밑창의 레이스(곳 말 없음) | 뼈대가 판단(부두가 맞을 수 있음) |
| `chains/lace_3.tres`(코르넬리아 의뢰, 로렌초) | 광장 | 운반인이 이름을 대는 판(곳 말 없음) | 뼈대가 판단 |
| `variants/dance_booth.tres` | 광장 | "광장 한가운데에 … 검사 천막" | 그대로(곳이 광장) |
| `variants/customs_dice.tres` · `count_toll.tres` | 안뜰 · 뒷골목 | 성문(밖) | 그대로 |
| `variants/draper_apron_s1_*.tres` · `veteran_3` · `guild_matteo` · `hearing_anselmo` · `lace_2` · `lace_4` | — | 세관이 나오나 곳은 부두가 아님 | 그대로 |

- 함께 고칠 것: `tests/stage_tests.gd` `ASSIGNED`(19행의 셋 — 바꾼 판마다), 결정 966의 무대 수 문장(광장 11 · 뒷골목 10 · 안뜰 7 → 새 셈)은 새 결정 줄로, BACKLOG 057-1 닫음. 바꾼 뒤 T72의 `INFO … dock.tres`가 사라지는지 본다.
- 바뀌지 않는 것(확인만): 그 셋의 UI 장은 `counter-*`뿐이라 무대가 바뀌어도 SAME(`ui_shots.gd` 117행), 골든은 무대를 적지 않는다 — 뼈대의 check.ps1이 본다.

## 되돌리기

- 쉽다. 부르는 의뢰가 없는 동안은 C2를 되돌리면 끝이다(바이블 6절의 "넷"과 7345도 되돌림). 뼈대가 부른 뒤에는 그 판들의 7행을 옛 무대로 되돌리고 `ASSIGNED`를 맞춘다. 그림만 바꾸려면 같은 이름으로 바꿔 끼운다(031 296의 길).

## 사용자 결정 필요

- **검토 전에 물을 것: 없음.** 부두의 꼴(7347)은 생성 전 판 S0의 스케치 한 장으로 알린다 — 그 자리에서 반대하면 생성 전에 멈추고 이 계획을 고친다.
- **판 S-P — a / b / 다시**(막는 판, 한 번 — 7351): 답에 따라 `dock.png` · `basis/stage-dock.png` 한 벌과 MANIFEST · GENERATION의 해시만 달라진다. "다시"면 남은 몫 안에서 `Change:` 한 장을 그려 S-P2로 한 번 더, 몫이 없으면 몫을 묻는다.
- **알림(묻지 않음)**: 생성 2장(후보 a · b), 상한 4(다시 그리기 2), 스케치 1장은 로컬 굽기, `gpt-6.2-sol` · `high`.
- 메인이 대신 고른 것(보고서 4번에 적는다 · 되돌리기 쉬움): 부두의 꼴(7347), 새 색 없음 · 물을 하늘 색으로(7348), 같은 프롬프트 두 장(7349), 기존 무대의 띠로 묶는 굳은 확인(7350), 환경음 광장 빌리기(7352), T72의 INFO 줄(7353).
- 단계: 9장의 단계를 넘지 않는다.
